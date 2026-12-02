import { homePage } from './home/home.js';
import { carDetailPage } from './details/details.js';
import contactRoutes from './forms/contact.js';
import registrationRoutes from './forms/registration.js';
import loginRoutes from './forms/login.js';
import { processLogout, showDashboard } from './forms/login.js';
import { requireLogin } from '../middleware/auth.js';
import { Router } from 'express';

const router = Router();

router.use('/cars', (req, res, next) => {
    res.addStyle('<link rel="stylesheet" href="/css/details.css">');
    next();
});

router.get('/', homePage);
router.get('/cars/:carSlug', carDetailPage);

// Contact form routes
router.use('/contact', contactRoutes);

// Registration routes
router.use('/register', registrationRoutes);

// Login routes (form and submission)
router.use('/login', loginRoutes);

// Authentication-related routes at root level
router.get('/logout', processLogout);
router.get('/dashboard', requireLogin, showDashboard);


export default router;