import {
    getSortedCars,
    getCarById,
    updateCarPrice,
    deleteCar
} from '../../models/home/home.js';

const homePage = async (req, res) => {
    const validSortOptions = [
        'newest',
        'oldest',
        'priceLow',
        'priceHigh',
        'mileageLow',
        'mileageHigh',
        'year',
        'make'
    ];

    const sortBy = validSortOptions.includes(req.query.sort)
        ? req.query.sort
        : 'newest';

    const carList = await getSortedCars(sortBy);

    res.render('home', {
        title: 'Vehicle Inventory',
        cars: carList,
        currentSort: sortBy
    });
};

const showEditCarForm = async (req, res) => {
    const car = await getCarById(Number(req.params.id));

    if (!car.id) {
        req.flash('error', 'Vehicle not found.');
        return res.redirect('/');
    }

    res.render('forms/cars/edit', {
        title: 'Edit Vehicle Price',
        car
    });
};

const processUpdateCarPrice = async (req, res) => {
    const carId = Number(req.params.id);
    const price = Number(req.body.price);

    if (!Number.isFinite(price) || price < 0) {
        req.flash('error', 'Enter a valid price.');
        return res.redirect(`/cars/${carId}/edit`);
    }

    try {
        await updateCarPrice(carId, price);
        req.flash('success', 'Vehicle price updated.');
    } catch (error) {
        console.error('Error updating vehicle price:', error);
        req.flash('error', 'Unable to update vehicle price.');
    }

    res.redirect('/');
};

const processDeleteCar = async (req, res) => {
    try {
        await deleteCar(Number(req.params.id));
        req.flash('success', 'Vehicle deleted.');
    } catch (error) {
        console.error('Error deleting vehicle:', error);
        req.flash('error', 'Unable to delete vehicle.');
    }

    res.redirect('/');
};

export {
    homePage,
    showEditCarForm,
    processUpdateCarPrice,
    processDeleteCar
};