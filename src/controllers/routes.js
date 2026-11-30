import { homePage } from './home/home.js';
import { carDetailPage } from './details/details.js';
import { Router } from 'express';

const router = Router();

router.use('/cars', (req, res, next) => {
    res.addStyle('<link rel="stylesheet" href="/css/details.css">');
    next();
});

router.get('/', homePage);
router.get('/cars/:carSlug', carDetailPage);

export default router;