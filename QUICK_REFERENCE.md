# Quick Reference Guide

## 🚀 Getting Started (30 seconds)

### Windows
```bash
setup.bat
```

### macOS/Linux
```bash
bash setup.sh
```

## 📁 Project Layout

```
backend/               # Express API server
frontend/              # React web app
docker-compose.yml     # Docker orchestration
README.md              # Full documentation
TESTING_GUIDE.md       # Testing instructions
PROJECT_SUMMARY.md     # Project overview
```

## 🔧 Common Commands

### Backend
```bash
cd backend

# Install deps
npm install

# Start dev server (http://localhost:5000)
npm run dev

# Run tests
npm test

# Build for production
npm run build

# Start production server
npm start
```

### Frontend
```bash
cd frontend

# Install deps
npm install

# Start dev server (http://localhost:3000)
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview
```

## 🗄️ Database

### Local MongoDB
```bash
# Start MongoDB
mongod

# Connect via shell
mongosh
```

### MongoDB Atlas (Cloud)
Update `MONGODB_URI` in `backend/.env`:
```
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/sweet-shop
```

## 🐳 Docker

```bash
# Build and start all services
docker-compose up --build

# Stop services
docker-compose down

# View logs
docker-compose logs -f

# Run backend shell
docker-compose exec backend sh
```

## 🧪 Testing

```bash
cd backend
npm test                    # Run all tests
npm test -- --watch       # Watch mode
npm test -- --coverage    # With coverage report
```

## 📝 API Quick Reference

### Create Sweet (Admin)
```bash
curl -X POST http://localhost:5000/api/sweets \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer TOKEN" \
  -d '{"name":"Cake","category":"Cakes","price":9.99,"quantity":10}'
```

### Get All Sweets
```bash
curl http://localhost:5000/api/sweets
```

### Search Sweets
```bash
curl "http://localhost:5000/api/sweets/search?name=cake&maxPrice=15"
```

### Purchase Sweet
```bash
curl -X POST http://localhost:5000/api/sweets/ID/purchase \
  -H "Authorization: Bearer TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"quantity":1}'
```

## 🔑 Test Credentials

After registration, use:
```
Email: test@example.com
Password: password123
Username: testuser
```

To make admin:
```javascript
// In MongoDB shell
db.users.updateOne(
  { email: "test@example.com" },
  { $set: { role: "admin" } }
)
```

## 🐛 Troubleshooting

| Issue | Solution |
|-------|----------|
| Port 5000 in use | `lsof -ti:5000 \| xargs kill -9` or change PORT in .env |
| MongoDB connection fails | Ensure MongoDB is running or update MONGODB_URI |
| Frontend shows errors | Check console (F12), verify backend is running |
| Token expired | Login again (expires in 7 days) |

## 📚 Documentation

- **README.md** - Complete project overview
- **TESTING_GUIDE.md** - Manual testing scenarios
- **PROJECT_SUMMARY.md** - Completion status and achievements

## 🎯 Key Features

- ✅ JWT authentication
- ✅ User registration & login
- ✅ Browse & search sweets
- ✅ Purchase sweets
- ✅ Admin dashboard
- ✅ CRUD operations
- ✅ Inventory management
- ✅ Responsive design
- ✅ 35+ unit tests
- ✅ TypeScript throughout

## 💻 Tech Stack

**Backend**: Node.js, Express, MongoDB, TypeScript
**Frontend**: React, Vite, TypeScript, Axios
**Testing**: Jest, Mocha
**DevOps**: Docker, Docker Compose

## 🚢 Deployment

See **README.md** "Production Deployment" section for details on:
- Vercel (frontend)
- Heroku (backend)
- AWS, Digital Ocean options

## 📞 Support

Check the comprehensive documentation:
1. Start with README.md for overview
2. See TESTING_GUIDE.md for detailed testing
3. Review PROJECT_SUMMARY.md for architecture

---

**Ready to run?** → Execute `setup.bat` (Windows) or `bash setup.sh` (Mac/Linux)
