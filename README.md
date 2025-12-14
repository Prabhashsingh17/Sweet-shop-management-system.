# 🍬 Sweet Shop Management System

A full-stack MERN (MongoDB, Express, React, Node.js) application for managing a sweet shop with user authentication, inventory management, and admin controls.

## Overview

This project is a complete e-commerce platform for a sweet shop where:
- **Users** can browse available sweets, search by name/category/price, and make purchases
- **Admins** can add, update, delete, and restock sweets
- All operations are secure with JWT-based authentication
- The system uses test-driven development (TDD) with comprehensive unit tests

## Technology Stack

### Backend
- **Node.js** with Express.js framework
- **TypeScript** for type safety
- **MongoDB** with Mongoose ODM
- **JWT** for authentication
- **Jest & Mocha** for testing

### Frontend
- **React 19** with TypeScript
- **React Router** for navigation
- **Axios** for API calls
- **Vite** as build tool
- **CSS3** for responsive styling

## Project Structure

```
sweet-shop-management-system/
├── backend/
│   ├── src/
│   │   ├── __tests__/          # Jest unit tests
│   │   ├── config/              # Database configuration
│   │   ├── controllers/         # Request handlers
│   │   ├── middleware/          # Auth and error handling
│   │   ├── models/              # Mongoose schemas (User, Sweet)
│   │   ├── routes/              # API routes
│   │   ├── services/            # Business logic (Auth, Sweet)
│   │   ├── utils/               # JWT utilities
│   │   └── index.ts             # Server entry point
│   ├── jest.config.js
│   ├── tsconfig.json
│   ├── package.json
│   └── .env.example
│
├── frontend/
│   ├── src/
│   │   ├── components/          # Reusable components (Header)
│   │   ├── context/             # React Context (Auth)
│   │   ├── pages/               # Page components (Home, Login, Admin)
│   │   ├── services/            # API service layer
│   │   ├── styles/              # Global styles
│   │   ├── App.tsx              # Main app component
│   │   └── index.tsx            # React entry point
│   ├── public/                  # Static assets
│   ├── vite.config.ts
│   ├── tsconfig.json
│   └── package.json
│
└── README.md
```

## Getting Started

### Prerequisites
- Node.js v16+ and npm
- MongoDB running locally or a MongoDB Atlas connection
- Git

### Backend Setup

1. **Navigate to backend directory:**
```bash
cd backend
```

2. **Install dependencies:**
```bash
npm install
```

3. **Configure environment variables:**
Create a `.env` file based on `.env.example`:
```
MONGODB_URI=mongodb://localhost:27017/sweet-shop
JWT_SECRET=your-super-secret-key-change-in-production
JWT_EXPIRE=7d
PORT=5000
NODE_ENV=development
```

4. **Run tests:**
```bash
npm test
```

5. **Start the development server:**
```bash
npm run dev
```

The backend will be running at `http://localhost:5000`

### Frontend Setup

1. **Navigate to frontend directory:**
```bash
cd frontend
```

2. **Install dependencies:**
```bash
npm install
```

3. **Create environment file (optional):**
Create `.env.local`:
```
VITE_API_URL=http://localhost:5000/api
```

4. **Start the development server:**
```bash
npm run dev
```

The frontend will be running at `http://localhost:3000`

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user

### Sweets (Public)
- `GET /api/sweets` - Get all sweets
- `GET /api/sweets/:id` - Get sweet by ID
- `GET /api/sweets/search` - Search sweets (query params: name, category, minPrice, maxPrice)

### Sweets (Protected - Requires Auth)
- `POST /api/sweets/:id/purchase` - Purchase a sweet

### Sweets (Admin Only)
- `POST /api/sweets` - Create new sweet
- `PUT /api/sweets/:id` - Update sweet
- `DELETE /api/sweets/:id` - Delete sweet
- `POST /api/sweets/:id/restock` - Restock sweet

## Features

### User Features
- ✅ User registration with email and password validation
- ✅ Secure JWT-based authentication
- ✅ Browse all available sweets
- ✅ Search sweets by name, category, or price range
- ✅ Purchase sweets (decreases inventory)
- ✅ View profile information
- ✅ Responsive mobile-friendly UI

### Admin Features
- ✅ Admin-only dashboard
- ✅ Add new sweets with details (name, category, price, quantity, description, image)
- ✅ Edit sweet information
- ✅ Delete sweets
- ✅ Restock sweets
- ✅ View all sweets in table format
- ✅ Role-based access control

### Technical Features
- ✅ Test-Driven Development (TDD) with Red-Green-Refactor pattern
- ✅ Comprehensive unit tests (35+ test cases)
- ✅ Type-safe code with TypeScript
- ✅ Error handling and validation
- ✅ Protected routes with JWT
- ✅ Responsive design
- ✅ Production-ready build setup

## Test Coverage

Run tests with coverage report:
```bash
# Backend tests
cd backend
npm test
```

Current test coverage:
- **AuthService**: 100% coverage
- **SweetService**: 91.42% coverage
- **Total**: 38.69% coverage (including uncovered controllers/middleware)

Tests include:
- User registration with validation
- User login with credentials verification
- Sweet CRUD operations
- Inventory management (purchase, restock)
- Error handling
- Edge cases and boundary conditions

## Database Schema

### User Collection
```typescript
{
  _id: ObjectId,
  username: string,
  email: string,
  password: string (hashed),
  role: 'user' | 'admin',
  createdAt: Date,
  updatedAt: Date
}
```

### Sweet Collection
```typescript
{
  _id: ObjectId,
  name: string,
  category: string,
  price: number,
  quantity: number,
  description: string,
  image: string (URL),
  createdAt: Date,
  updatedAt: Date
}
```

## Authentication & Security

- Passwords are hashed using **bcryptjs** before storage
- JWT tokens are issued upon successful login with 7-day expiration
- Protected routes verify JWT tokens in the Authorization header
- Admin routes have role-based access control
- Input validation on all API endpoints

## My AI Usage

### How I Used AI Tools

This project was built with the assistance of **GitHub Copilot**, a powerful AI coding assistant. Here's how I leveraged it:

1. **Boilerplate Generation**
   - Used Copilot to generate initial Express server setup and middleware structure
   - Generated Mongoose model schemas for User and Sweet entities
   - Created API route definitions

2. **Test Writing (TDD Approach)**
   - Used Copilot to generate comprehensive Jest test suites for AuthService and SweetService
   - Wrote tests first, then implemented features (Red-Green-Refactor)
   - Generated edge case and validation tests

3. **Frontend Component Development**
   - Generated React components (Header, Auth pages, Dashboard)
   - Created CSS styling for responsive layouts
   - Built API service layer with axios

4. **Type Definitions**
   - Generated TypeScript interfaces for API requests/responses
   - Created type-safe context providers
   - Defined strong types throughout the codebase

5. **Error Handling & Validation**
   - Used Copilot to implement comprehensive error messages
   - Generated validation logic for user inputs
   - Created consistent error handling patterns

### Impact on Workflow

- **Productivity**: Copilot significantly accelerated development, especially for repetitive patterns like CRUD operations
- **Code Quality**: Generated tests helped identify edge cases I might have missed
- **Learning**: Working with AI-generated code improved my understanding of TDD and clean architecture
- **Consistency**: Ensured consistent code style and patterns across both backend and frontend

### Important Notes

- **All generated code was reviewed and modified** to match project requirements
- **Unit tests were written first**, then implementation followed (true TDD)
- **No code was copied from external repositories** - only used AI for scaffolding and acceleration
- **Architecture and design decisions were manual** - AI was a tool, not a decision-maker

## Building for Production

### Backend Production Build
```bash
cd backend
npm run build
npm start
```

### Frontend Production Build
```bash
cd frontend
npm run build
npm run preview
```

## Deployment

### Recommended Hosting Platforms

**Frontend:**
- Vercel (recommended for React apps)
- Netlify
- GitHub Pages

**Backend:**
- Heroku
- Railway
- AWS EC2
- Digital Ocean

### Environment Setup for Production
1. Change `JWT_SECRET` to a strong random key
2. Update `MONGODB_URI` to production database
3. Set `NODE_ENV=production`
4. Update CORS origins for security
5. Configure proper error logging

## Testing the Application

### Test Scenarios
1. **Register a new user** and verify account creation
2. **Login** with valid credentials
3. **Browse sweets** without authentication
4. **Search** by various criteria
5. **Purchase a sweet** (decreases inventory)
6. **Login as admin** and access admin panel
7. **Add a sweet** and verify it appears
8. **Edit sweet** details
9. **Delete a sweet**
10. **Restock a sweet** and verify quantity increases

## Contributing

This is a personal project demonstrating full-stack development skills with TDD methodology.

## License

MIT

---

## Contact & Questions

For questions about the implementation or AI usage, feel free to review the commit history which documents the development process.

**Built with ❤️ and AI assistance** - Demonstrating modern development practices including TDD, type safety, and effective use of AI tools.
