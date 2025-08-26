# Vanguard Logistics - Complete Website

A modern, responsive logistics company website built with Angular, featuring a professional design, comprehensive services, and full authentication system.

## 🚀 Features

- **Modern UI/UX**: Professional design with Vanguard's blue and orange theme
- **Responsive Design**: Fully responsive across all devices
- **Angular Framework**: Built with Angular 16 and TypeScript
- **Authentication System**: Complete login/registration with JWT tokens
- **Database Integration**: MySQL backend with Express.js server
- **Multiple Pages**: Home, Services, About, Contact, Careers, Team Calendar, Login
- **Interactive Components**: Forms, animations, and dynamic content
- **Production Ready**: Optimized for deployment

## 🛠 Tech Stack

### Frontend
- **Angular 16**: Modern frontend framework
- **TypeScript**: Type-safe JavaScript
- **CSS3**: Modern styling with CSS Grid and Flexbox
- **Font Awesome**: Icons
- **Google Fonts**: Inter font family

### Backend
- **Node.js**: JavaScript runtime
- **Express.js**: Web application framework
- **MySQL**: Relational database
- **JWT**: Authentication tokens
- **bcryptjs**: Password hashing
- **CORS**: Cross-origin resource sharing

## 📁 Project Structure

```
vanguard-logistics/
├── src/                          # Angular source code
│   ├── app/
│   │   ├── components/           # Reusable components
│   │   │   ├── navbar/
│   │   │   ├── footer/
│   │   │   ├── hero-section/
│   │   │   ├── services-section/
│   │   │   └── about-section/
│   │   ├── pages/                # Page components
│   │   │   ├── home/
│   │   │   ├── services/
│   │   │   ├── contact/
│   │   │   ├── about/
│   │   │   ├── careers/
│   │   │   ├── team-calendar/
│   │   │   └── login/
│   │   ├── app.component.*
│   │   ├── app.module.ts
│   │   └── app-routing.module.ts
│   ├── styles.css                # Global styles
│   ├── main.ts
│   └── index.html
├── server/                       # Backend server
│   ├── server.js                 # Express server
│   ├── database.sql              # MySQL schema
│   ├── package.json
│   └── env.example
├── package.json                  # Frontend dependencies
├── angular.json                  # Angular configuration
└── README.md
```

## 🚀 Quick Start

### Prerequisites
- Node.js (v16 or higher)
- MySQL (v8.0 or higher)
- Angular CLI (`npm install -g @angular/cli`)

### 1. Clone the Repository
```bash
git clone <repository-url>
cd vanguard-logistics
```

### 2. Install Frontend Dependencies
```bash
npm install
```

### 3. Install Backend Dependencies
```bash
cd server
npm install
```

### 4. Database Setup
1. Create a MySQL database
2. Import the schema:
```bash
mysql -u root -p < server/database.sql
```

### 5. Configure Environment Variables
```bash
cd server
cp env.example .env
```
Edit `.env` with your database credentials:
```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_password
DB_NAME=vanguard_logistics
JWT_SECRET=your-secret-key
```

### 6. Start the Backend Server
```bash
cd server
npm start
# or for development
npm run dev
```

### 7. Start the Frontend Application
```bash
# In a new terminal, from the root directory
ng serve
```

### 8. Access the Application
- Frontend: http://localhost:4200
- Backend API: http://localhost:3000

## 🔐 Authentication

### Demo Credentials
- **Email**: admin@vanguardlogistics.com
- **Password**: password123

### API Endpoints
- `POST /api/login` - User login
- `POST /api/register` - User registration
- `GET /api/profile` - Get user profile (protected)
- `POST /api/contact` - Submit contact form

## 📱 Pages & Features

### Home Page
- Hero section with call-to-action buttons
- Services overview
- Company statistics
- About section

### Services Page
- Detailed service descriptions
- Service features and benefits
- Call-to-action buttons

### Contact Page
- Contact form with validation
- Company information
- Business hours and location

### About Page
- Company story and mission
- Core values
- Leadership team

### Careers Page
- Job listings
- Company benefits
- Application process

### Team Calendar Page
- Interactive calendar
- Event management
- Event types and legend

### Login Page
- User authentication
- Form validation
- Password visibility toggle

## 🎨 Design System

### Color Palette
- **Primary Blue**: #1e3a8a
- **Secondary Blue**: #3b82f6
- **Accent Orange**: #f97316
- **Dark Blue**: #1e40af
- **Light Blue**: #dbeafe
- **Light Orange**: #fed7aa

### Typography
- **Font Family**: Inter (Google Fonts)
- **Weights**: 300, 400, 500, 600, 700

### Components
- Responsive navigation
- Card-based layouts
- Modern buttons with hover effects
- Form components with validation
- Loading spinners
- Success/error messages

## 🔧 Development

### Running in Development Mode
```bash
# Frontend
ng serve

# Backend
cd server
npm run dev
```

### Building for Production
```bash
# Frontend
ng build --prod

# Backend
cd server
npm start
```

### Code Structure
- **Components**: Reusable UI components
- **Pages**: Full page components
- **Services**: Business logic and API calls
- **Models**: TypeScript interfaces
- **Styles**: CSS with CSS custom properties

## 📊 Database Schema

### Tables
- **users**: User authentication and profiles
- **contact_submissions**: Contact form submissions
- **services**: Available services
- **job_postings**: Career opportunities
- **calendar_events**: Team calendar events

### Views
- **active_jobs**: Active job postings
- **upcoming_events**: Future calendar events
- **recent_contacts**: Recent contact submissions

## 🚀 Deployment

### Frontend Deployment
1. Build the application: `ng build --prod`
2. Deploy the `dist/` folder to your web server

### Backend Deployment
1. Set up environment variables
2. Install dependencies: `npm install --production`
3. Start the server: `npm start`

### Database Deployment
1. Set up MySQL server
2. Import schema: `mysql -u user -p database < database.sql`
3. Configure connection in `.env`

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License.

## 📞 Support

For support and questions:
- Email: info@vanguardlogistics.com
- Phone: +1 (555) 123-4567

---

**Vanguard Logistics** - Leading the Future of Logistics
