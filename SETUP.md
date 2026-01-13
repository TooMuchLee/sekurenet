# Purple Pages - Full Stack Setup Guide

This project includes both a React frontend and a secure Express.js backend.

## Quick Start

### 1. Install Frontend Dependencies
```bash
npm install
```

### 2. Install Backend Dependencies
```bash
cd server
npm install
cd ..
```

### 3. Set Up Backend Environment
```bash
cd server
# Create .env file (copy from .env.example if it exists, or create manually)
# Make sure to set strong secrets for JWT_SECRET, JWT_REFRESH_SECRET, and SESSION_SECRET
cd ..
```

**Required environment variables for `server/.env`:**
```env
PORT=3001
NODE_ENV=development
JWT_SECRET=your-super-secret-jwt-key-min-32-characters-long
JWT_EXPIRES_IN=7d
JWT_REFRESH_SECRET=your-super-secret-refresh-key-min-32-characters
JWT_REFRESH_EXPIRES_IN=30d
DATABASE_URL="file:./dev.db"
FRONTEND_URL=http://localhost:8080
RATE_LIMIT_WINDOW_MS=900000
RATE_LIMIT_MAX_REQUESTS=100
BCRYPT_ROUNDS=12
SESSION_SECRET=your-super-secret-session-key-min-32-characters
```

### 4. Set Up Database
```bash
cd server
npm run db:generate
npm run db:push
cd ..
```

### 5. Run Both Servers

**Option A: Run both together (recommended)**
```bash
npm run dev:all
```

**Option B: Run separately**
```bash
# Terminal 1 - Frontend
npm run dev

# Terminal 2 - Backend
npm run dev:backend
```

## Access Points

- **Frontend**: http://localhost:8080
- **Backend API**: http://localhost:3001/api
- **API Health Check**: http://localhost:3001/api/health
- **Prisma Studio** (Database GUI): `npm run db:studio`

## Backend API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `POST /api/auth/refresh` - Refresh access token
- `POST /api/auth/logout` - Logout user

### Users
- `GET /api/users/me` - Get current user (authenticated)
- `PATCH /api/users/me` - Update current user (authenticated)
- `PATCH /api/users/me/password` - Change password (authenticated)

### Posts
- `GET /api/posts` - Get all posts (public, paginated)
- `GET /api/posts/:id` - Get post by ID
- `GET /api/posts/slug/:slug` - Get post by slug
- `POST /api/posts` - Create post (authenticated)
- `PATCH /api/posts/:id` - Update post (author or admin)
- `DELETE /api/posts/:id` - Delete post (author or admin)

### Comments
- `GET /api/comments/post/:postId` - Get comments for a post
- `POST /api/comments` - Create comment (authenticated)
- `PATCH /api/comments/:id` - Update comment (author or admin)
- `DELETE /api/comments/:id` - Delete comment (author or admin)

## Security Features

✅ **Authentication & Authorization**
- JWT-based authentication with refresh tokens
- Role-based access control (USER, ADMIN, MODERATOR)
- Secure password hashing (bcrypt, 12 rounds)

✅ **Security Middleware**
- Helmet.js for security headers
- CORS configuration
- Rate limiting (100 req/15min general, 5 req/15min auth)
- Input validation and sanitization
- SQL injection prevention (Prisma ORM)
- XSS protection

✅ **Password Requirements**
- Minimum 8 characters
- At least one uppercase letter
- At least one lowercase letter
- At least one number

## Using the API Client

The frontend includes an API client at `src/lib/api.ts`:

```typescript
import apiClient from "@/lib/api";

// Register
await apiClient.register({
  email: "user@example.com",
  username: "username",
  password: "SecurePass123",
});

// Login
await apiClient.login("user@example.com", "SecurePass123");

// Get current user
const user = await apiClient.getCurrentUser();

// Create a post
await apiClient.createPost({
  title: "My Post",
  content: "Post content here",
  published: true,
});

// Get posts
const posts = await apiClient.getPosts(1, 10);
```

## Database Management

- **Generate Prisma Client**: `npm run db:generate`
- **Push schema changes**: `npm run db:push`
- **Create migration**: `npm run db:migrate`
- **Open Prisma Studio**: `npm run db:studio`

## Production Deployment

1. Set `NODE_ENV=production` in `server/.env`
2. Use strong, unique secrets (min 32 characters)
3. Use PostgreSQL or MySQL instead of SQLite
4. Set up HTTPS
5. Configure proper CORS origins
6. Set up monitoring and logging
7. Use environment-specific rate limits

## Troubleshooting

**Backend won't start:**
- Check that all environment variables are set in `server/.env`
- Ensure JWT secrets are at least 32 characters
- Run `npm run db:generate` and `npm run db:push`

**Database errors:**
- Make sure Prisma schema is synced: `npm run db:push`
- Check `DATABASE_URL` in `server/.env`

**CORS errors:**
- Verify `FRONTEND_URL` in `server/.env` matches your frontend URL
- Check that the frontend is making requests to `/api` (which proxies to backend)
