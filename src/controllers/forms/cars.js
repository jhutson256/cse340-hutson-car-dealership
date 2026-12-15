import { addCar } from '../../models/home/home.js';

const showAddCarForm = (req, res) => {
    res.render('forms/cars/add', {
        title: 'Add Vehicle'
    });
};

const processAddCar = async (req, res) => {
    const {
        vin,
        stockNumber,
        slug,
        year,
        make,
        model,
        trim,
        condition,
        vehicleType,
        bodyStyle,
        price,
        originalMsrp,
        mileage,
        exteriorColor,
        interiorColor,
        interiorMaterial,
        transmission,
        drivetrain,
        fuelType,
        engine,
        horsepower,
        torqueLbFt,
        mpgCity,
        mpgHighway,
        mpgCombined,
        batteryRangeMiles,
        seatingCapacity,
        doors,
        description,
        highlights,
        features,
        specifications,
        conditionReport,
        warranty,
        availabilityStatus,
        location,
        imageUrls
    } = req.body;

    const parseNumber = (value) => {
        if (value === undefined || value === '') return null;
        return Number(value);
    };

    const parseList = (value) => {
        if (!value) return [];
        return value
            .split(',')
            .map(item => item.trim())
            .filter(Boolean);
    };

    const parseJson = (value) => {
        if (!value || !value.trim()) return {};
        return JSON.parse(value);
    };

    try {
        await addCar({
            vin,
            stockNumber,
            slug,
            year: Number(year),
            make,
            model,
            trim: trim || null,
            condition,
            vehicleType,
            bodyStyle,
            price: Number(price),
            originalMsrp: parseNumber(originalMsrp),
            mileage: Number(mileage),
            exteriorColor: exteriorColor || null,
            interiorColor: interiorColor || null,
            interiorMaterial: interiorMaterial || null,
            transmission: transmission || null,
            drivetrain: drivetrain || null,
            fuelType: fuelType || null,
            engine: engine || null,
            horsepower: parseNumber(horsepower),
            torqueLbFt: parseNumber(torqueLbFt),
            mpgCity: parseNumber(mpgCity),
            mpgHighway: parseNumber(mpgHighway),
            mpgCombined: parseNumber(mpgCombined),
            batteryRangeMiles: parseNumber(batteryRangeMiles),
            seatingCapacity: parseNumber(seatingCapacity),
            doors: parseNumber(doors),
            description,
            highlights: parseList(highlights),
            features: parseJson(features),
            specifications: parseJson(specifications),
            conditionReport: conditionReport || null,
            warranty: warranty || null,
            availabilityStatus: availabilityStatus || 'Available',
            location: location || null,
            imageUrls: parseList(imageUrls)
        });

        req.flash('success', 'Vehicle added successfully.');
        res.redirect('/');
    } catch (error) {
        console.error('Error adding vehicle:', error);
        req.flash('error', 'Unable to add vehicle. Check your information.');
        res.redirect('/cars/add');
    }
};

export {
    showAddCarForm,
    processAddCar
};