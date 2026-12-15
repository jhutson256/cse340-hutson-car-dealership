import {
    homePage,
    showEditCarForm,
    processUpdateCarPrice,
    processDeleteCar
} from './home/home.js';
import { carDetailPage } from './details/details.js';
import contactRoutes from './forms/contact.js';
import registrationRoutes from './forms/registration.js';
import loginRoutes from './forms/login.js';
import { processLogout, showDashboard } from './forms/login.js';
import { requireLogin, requireEmployee } from '../middleware/auth.js';
import { Router } from 'express';
import {
    showAddCarForm,
    processAddCar
} from './forms/cars.js';

const router = Router();

router.use('/cars', (req, res, next) => {
    res.addStyle('<link rel="stylesheet" href="/css/details.css">');
    next();
});

router.use('/dashboard', (req, res, next) => {
    res.addStyle('<link rel="stylesheet" href="/css/dashboard.css">');
    next();
});

router.use(['/contact', '/login', '/register', '/cars'], (req, res, next) => {
    res.addStyle('<link rel="stylesheet" href="/css/forms.css">');
    next();
});

router.get('/', homePage);

router.get('/cars/add', requireEmployee, showAddCarForm);
router.post('/cars/add', requireEmployee, processAddCar);

router.get('/cars/:id/edit', requireEmployee, showEditCarForm);
router.post('/cars/:id/price', requireEmployee, processUpdateCarPrice);
router.post('/cars/:id/delete', requireEmployee, processDeleteCar);

router.get('/cars/:carSlug', carDetailPage);

router.use('/contact', contactRoutes);

router.use('/register', registrationRoutes);

router.use('/login', loginRoutes);

router.get('/logout', processLogout);
router.get('/dashboard', requireLogin, showDashboard);


export default router;