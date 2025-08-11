// // // backend/src/index.js
// // import express from 'express';
// // import dotenv from 'dotenv';
// // import cors from 'cors';
// // import userRoutes from './src/routes/userRoutes.js';
// // import leadRoutes from './src/routes/leadRoutes.js';
// // // ✅ 1. Import the new role routes
// // import roleRoutes from './src/routes/roleRoutes.js';
// // import followUpHistoryRoutes from './src/routes/followUpHistory.routes.js';
// // import authRoutes from './routes/auth.routes.js'; // Import the new auth routes

// // // Load environment variables
// // dotenv.config();

// // const app = express();
// // const PORT = process.env.PORT || 5000;

// // // Middleware
// // app.use(cors()); // Enable Cross-Origin Resource Sharing
// // app.use(express.json()); // Allow the server to accept JSON in the request body
// // app.use(express.urlencoded({ extended: true })); // Allow the server to accept URL-encoded forms

// // // API Routes

// // app.use('/api/auth', authRoutes);
// // app.use('/api/leads', leadRoutes);
// // app.use('/api', userRoutes);
// // app.use('/api', roleRoutes);
// // app.use('/api/leads', followUpHistoryRoutes);


// // // Simple root route
// // app.get('/', (req, res) => {
// //   res.send('Backend server is running!');
// // });

// // // Start the server
// // app.listen(PORT, () => {
// //   console.log(`Server is running on http://localhost:${PORT}`);
// // });

// import express from 'express';
// import dotenv from 'dotenv';
// import cors from 'cors';
// import userRoutes from './src/routes/userRoutes.js';
// import leadRoutes from './src/routes/leadRoutes.js';
// import roleRoutes from './src/routes/roleRoutes.js';
// import followUpHistoryRoutes from './src/routes/followUpHistory.routes.js';

// // ✅ FIX: The path was missing the 'src' directory.
// import authRoutes from './src/routes/auth.routes.js'; 

// // Load environment variables
// dotenv.config();

// const app = express();
// const PORT = process.env.PORT || 5000;

// // Middleware
// app.use(cors()); 
// app.use(express.json()); 
// app.use(express.urlencoded({ extended: true }));

// // API Routes
// app.use('/api/auth', authRoutes); // This will now work
// app.use('/api/leads', leadRoutes);
// app.use('/api', userRoutes);
// app.use('/api', roleRoutes);
// app.use('/api/leads', followUpHistoryRoutes);

// // Simple root route
// app.get('/', (req, res) => {
//   res.send('Backend server is running!');
// });

// // Start the server
// app.listen(PORT, () => {
//   console.log(`Server is running on http://localhost:${PORT}`);
// });
import express from 'express';
import dotenv from 'dotenv';
import cors from 'cors';
import userRoutes from './src/routes/userRoutes.js';
import leadRoutes from './src/routes/leadRoutes.js';
import roleRoutes from './src/routes/roleRoutes.js';
import followUpHistoryRoutes from './src/routes/followUpHistory.routes.js';
import authRoutes from './src/routes/auth.routes.js'; 

// Load environment variables
dotenv.config();

const app = express();
const PORT = process.env.PORT || 5000;

// --- ✅ START: Production CORS Configuration ---
// This is the list of URLs that are allowed to make requests to your API.
const allowedOrigins = [
  'http://leadlistingfrontend.ncspms.in/',       // Your live frontend domain
  'http://www.leadlistingfrontend.ncspms.in/'  // It's good to include the 'www' version too
];

const corsOptions = {
  origin: (origin, callback) => {
    // On production, requests without an origin (like mobile apps or server-to-server calls) 
    // are often blocked. You can allow them by uncommenting the next line if needed.
    // if (!origin) return callback(null, true);

    if (allowedOrigins.indexOf(origin) !== -1) {
      // If the origin is in our whitelist, allow it.
      callback(null, true);
    } else {
      // Otherwise, block it.
      callback(new Error('Not allowed by CORS'));
    }
  }
};

// Use the configured CORS options
app.use(cors(corsOptions));
// --- ✅ END: Production CORS Configuration ---

// Middleware
app.use(express.json()); 
app.use(express.urlencoded({ extended: true }));

// API Routes (These are all correct)
app.use('/api/auth', authRoutes);
app.use('/api/leads', leadRoutes);
app.use('/api', userRoutes);
app.use('/api', roleRoutes);
app.use('/api/leads', followUpHistoryRoutes);

// Simple root route
app.get('/', (req, res) => {
  res.send('Backend server is running!');
});

// Start the server
app.listen(PORT, () => {
  console.log(`Server is running on http://localhost:${PORT}`);
});