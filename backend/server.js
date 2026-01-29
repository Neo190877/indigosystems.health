/**
 * IndigoSystems.health Backend Server
 * 
 * Node.js backend with Firebase integration for:
 * - Real-time biometric data streaming
 * - User authentication and authorization
 * - Data persistence and retrieval
 * - WebSocket communication for live updates
 * 
 * @module backend
 */

const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const rateLimit = require('express-rate-limit');
require('dotenv').config();

const { initializeFirebase } = require('./firebase');
const { Sentinel } = require('../core/sentinel');

const app = express();
const PORT = process.env.PORT || 3000;

// Security middleware
app.use(helmet());
app.use(cors({
  origin: process.env.ALLOWED_ORIGINS?.split(',') || ['http://localhost:5000'],
  credentials: true
}));
app.use(express.json({ limit: '10mb' }));

// Rate limiting
const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100 // limit each IP to 100 requests per windowMs
});
app.use('/api/', limiter);

// Initialize Firebase
let db, auth;
try {
  const firebase = initializeFirebase();
  db = firebase.db;
  auth = firebase.auth;
  console.log('[Backend] Firebase initialized successfully');
} catch (error) {
  console.error('[Backend] Firebase initialization failed:', error.message);
  console.warn('[Backend] Running in degraded mode without Firebase');
}

// Store active Sentinel instances
const activeSentinels = new Map();

// ============================================================================
// Health Check
// ============================================================================

app.get('/health', (req, res) => {
  res.json({
    status: 'healthy',
    timestamp: new Date().toISOString(),
    services: {
      firebase: db ? 'connected' : 'disconnected',
      sentinel: 'ready'
    }
  });
});

// ============================================================================
// Authentication Middleware
// ============================================================================

const authenticateUser = async (req, res, next) => {
  const authHeader = req.headers.authorization;
  
  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    return res.status(401).json({ error: 'Unauthorized: No token provided' });
  }

  const token = authHeader.split('Bearer ')[1];

  try {
    if (!auth) {
      throw new Error('Firebase Auth not initialized');
    }
    
    const decodedToken = await auth.verifyIdToken(token);
    req.user = {
      uid: decodedToken.uid,
      email: decodedToken.email
    };
    next();
  } catch (error) {
    console.error('[Auth] Token verification failed:', error.message);
    res.status(401).json({ error: 'Unauthorized: Invalid token' });
  }
};

// ============================================================================
// API Routes
// ============================================================================

/**
 * Start monitoring for a user
 */
app.post('/api/sentinel/start', authenticateUser, async (req, res) => {
  const { userId, config } = req.body;
  
  if (userId !== req.user.uid) {
    return res.status(403).json({ error: 'Forbidden: User ID mismatch' });
  }

  try {
    // Create or retrieve Sentinel instance
    let sentinel = activeSentinels.get(userId);
    
    if (!sentinel) {
      sentinel = new Sentinel({
        userId,
        ...config
      });
      
      await sentinel.initialize();
      activeSentinels.set(userId, sentinel);
      
      // Save events to Firebase
      sentinel.on('taskApneaUpdate', async (data) => {
        if (db) {
          await db.collection('events').add({
            userId,
            type: 'taskApneaUpdate',
            data,
            timestamp: new Date()
          });
        }
      });
    }

    res.json({
      status: 'started',
      userId,
      state: sentinel.getState()
    });
  } catch (error) {
    console.error('[API] Failed to start Sentinel:', error);
    res.status(500).json({ error: 'Failed to start monitoring' });
  }
});

/**
 * Stop monitoring for a user
 */
app.post('/api/sentinel/stop', authenticateUser, async (req, res) => {
  const { userId } = req.body;
  
  if (userId !== req.user.uid) {
    return res.status(403).json({ error: 'Forbidden: User ID mismatch' });
  }

  const sentinel = activeSentinels.get(userId);
  
  if (sentinel) {
    sentinel.stop();
    activeSentinels.delete(userId);
  }

  res.json({
    status: 'stopped',
    userId
  });
});

/**
 * Submit biometric data
 */
app.post('/api/biometric/data', authenticateUser, async (req, res) => {
  const { userId, data } = req.body;
  
  if (userId !== req.user.uid) {
    return res.status(403).json({ error: 'Forbidden: User ID mismatch' });
  }

  const sentinel = activeSentinels.get(userId);
  
  if (!sentinel) {
    return res.status(400).json({ error: 'Monitoring not started' });
  }

  try {
    sentinel.processBiometricData(data);
    
    res.json({
      status: 'processed',
      timestamp: new Date()
    });
  } catch (error) {
    console.error('[API] Failed to process biometric data:', error);
    res.status(500).json({ error: 'Failed to process data' });
  }
});

/**
 * Get current state
 */
app.get('/api/sentinel/state', authenticateUser, async (req, res) => {
  const userId = req.query.userId || req.user.uid;
  
  if (userId !== req.user.uid) {
    return res.status(403).json({ error: 'Forbidden: User ID mismatch' });
  }

  const sentinel = activeSentinels.get(userId);
  
  if (!sentinel) {
    return res.status(404).json({ error: 'Monitoring not active' });
  }

  res.json({
    userId,
    state: sentinel.getState()
  });
});

/**
 * Get historical events
 */
app.get('/api/events/history', authenticateUser, async (req, res) => {
  const userId = req.query.userId || req.user.uid;
  const limit = parseInt(req.query.limit) || 100;
  
  if (userId !== req.user.uid) {
    return res.status(403).json({ error: 'Forbidden: User ID mismatch' });
  }

  try {
    if (!db) {
      throw new Error('Firebase not initialized');
    }

    const snapshot = await db.collection('events')
      .where('userId', '==', userId)
      .orderBy('timestamp', 'desc')
      .limit(limit)
      .get();

    const events = [];
    snapshot.forEach(doc => {
      events.push({ id: doc.id, ...doc.data() });
    });

    res.json({
      userId,
      count: events.length,
      events
    });
  } catch (error) {
    console.error('[API] Failed to fetch events:', error);
    res.status(500).json({ error: 'Failed to fetch events' });
  }
});

// ============================================================================
// Error Handling
// ============================================================================

app.use((req, res) => {
  res.status(404).json({ error: 'Not found' });
});

app.use((err, req, res, next) => {
  console.error('[Server] Unhandled error:', err);
  res.status(500).json({ error: 'Internal server error' });
});

// ============================================================================
// Server Start
// ============================================================================

app.listen(PORT, () => {
  console.log(`[Backend] Server running on port ${PORT}`);
  console.log(`[Backend] Environment: ${process.env.NODE_ENV || 'development'}`);
});

module.exports = app;
