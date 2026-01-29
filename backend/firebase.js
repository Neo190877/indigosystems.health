/**
 * Firebase Admin SDK Initialization
 * 
 * Initializes Firebase Admin for backend services:
 * - Firestore database
 * - Authentication verification
 * - Cloud Storage (if needed)
 * 
 * @module backend/firebase
 */

const admin = require('firebase-admin');

let initialized = false;

/**
 * Initialize Firebase Admin SDK
 * @returns {Object} Firebase services (db, auth, storage)
 */
function initializeFirebase() {
  if (initialized) {
    return {
      db: admin.firestore(),
      auth: admin.auth(),
      storage: admin.storage()
    };
  }

  try {
    // Check for service account credentials
    const serviceAccount = process.env.FIREBASE_SERVICE_ACCOUNT;
    
    if (serviceAccount) {
      // Initialize with service account JSON
      admin.initializeApp({
        credential: admin.credential.cert(JSON.parse(serviceAccount)),
        databaseURL: process.env.FIREBASE_DATABASE_URL,
        storageBucket: process.env.FIREBASE_STORAGE_BUCKET
      });
    } else if (process.env.GOOGLE_APPLICATION_CREDENTIALS) {
      // Initialize with service account file path
      admin.initializeApp({
        credential: admin.credential.applicationDefault(),
        databaseURL: process.env.FIREBASE_DATABASE_URL,
        storageBucket: process.env.FIREBASE_STORAGE_BUCKET
      });
    } else {
      console.warn('[Firebase] No credentials found - running in mock mode');
      console.warn('[Firebase] Set FIREBASE_SERVICE_ACCOUNT or GOOGLE_APPLICATION_CREDENTIALS');
      throw new Error('Firebase credentials not configured');
    }

    initialized = true;
    console.log('[Firebase] Initialized successfully');

    return {
      db: admin.firestore(),
      auth: admin.auth(),
      storage: admin.storage()
    };
  } catch (error) {
    console.error('[Firebase] Initialization failed:', error.message);
    throw error;
  }
}

/**
 * Get Firestore database instance
 * @returns {FirebaseFirestore.Firestore}
 */
function getDb() {
  if (!initialized) {
    throw new Error('Firebase not initialized');
  }
  return admin.firestore();
}

/**
 * Get Firebase Auth instance
 * @returns {admin.auth.Auth}
 */
function getAuth() {
  if (!initialized) {
    throw new Error('Firebase not initialized');
  }
  return admin.auth();
}

/**
 * Get Firebase Storage instance
 * @returns {admin.storage.Storage}
 */
function getStorage() {
  if (!initialized) {
    throw new Error('Firebase not initialized');
  }
  return admin.storage();
}

module.exports = {
  initializeFirebase,
  getDb,
  getAuth,
  getStorage
};
