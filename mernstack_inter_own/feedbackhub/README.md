# FeedbackHub - MERN Stack Application

A full-stack feedback management system built with MongoDB, Express.js, React, and Node.js.

## Features

- **Frontend**: React with Vite, TailwindCSS, Framer Motion
- **Backend**: Node.js with Express, MongoDB with Mongoose
- **Database**: MongoDB for storing feedback data
- **Real-time**: Contact form submissions stored in database
- **Admin Dashboard**: View and manage all feedback submissions

## Setup Instructions

### Prerequisites
- Node.js (v14 or higher)
- MongoDB (local installation or MongoDB Atlas)
- npm or yarn

### Installation

1. **Clone and navigate to project**
   ```bash
   cd feedbackhub
   ```

2. **Install Backend Dependencies**
   ```bash
   cd server
   npm install
   ```

3. **Install Frontend Dependencies**
   ```bash
   cd ../client
   npm install
   ```

4. **Configure Environment**
   - Backend `.env` is already configured for local MongoDB
   - Make sure MongoDB is running on `mongodb://127.0.0.1:27017/feedbackhub`

### Running the Application

#### Option 1: Use the startup script (Windows)
```bash
# From the feedbackhub root directory
start.bat
```

#### Option 2: Manual startup
```bash
# Terminal 1 - Backend
cd server
npm start

# Terminal 2 - Frontend  
cd client
npm run dev
```

### Access Points

- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:5000
- **Contact Form**: http://localhost:5173/contact
- **Admin Dashboard**: http://localhost:5173/AdminDashBoard

## API Endpoints

- `POST /api/feedback` - Submit new feedback
- `GET /api/feedback` - Get all feedback (admin)

## Database Schema

### Feedback Collection
```javascript
{
  name: String (required),
  phone: String (required), 
  message: String (required),
  createdAt: Date,
  updatedAt: Date
}
```

## Project Structure

```
feedbackhub/
├── client/                 # React frontend
│   ├── src/
│   │   ├── Components/     # Reusable components
│   │   ├── Pages/          # Page components
│   │   ├── DashBoard/      # Dashboard components
│   │   ├── services/       # API service layer
│   │   └── App.jsx         # Main app component
├── server/                 # Node.js backend
│   ├── Controller/         # Route controllers
│   ├── Model/              # MongoDB models
│   ├── Routes/             # API routes
│   ├── Db/                 # Database connection
│   └── index.js            # Server entry point
└── README.md
```

## Usage

1. **Submit Feedback**: Go to Contact page and fill out the form
2. **View Feedback**: Access Admin Dashboard to see all submissions
3. **Database**: All data is stored in MongoDB and persists between sessions

## Technologies Used

- **Frontend**: React, Vite, TailwindCSS, Framer Motion, Axios
- **Backend**: Node.js, Express.js, MongoDB, Mongoose
- **Development**: Nodemon for auto-restart

## Notes

- Make sure MongoDB is running before starting the backend
- The frontend Contact form is fully connected to the backend API
- Admin Dashboard fetches real data from the database
- All feedback submissions are stored permanently in MongoDB