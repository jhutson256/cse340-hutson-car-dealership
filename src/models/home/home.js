import db from '../db.js';

const getCar = async (identifier, identifierType = 'id') => {
    const whereClause = identifierType === 'slug' ? 'c.slug = $1' : 'c.id = $1';

    const query = `
        SELECT
            *
        FROM cars c
        WHERE ${whereClause}
    `;

    const result = await db.query(query, [identifier]);

    if (result.rows.length === 0) return {};

    const car = result.rows[0];

    return {
        id: car.id,
        vin: car.vin,
        stockNumber: car.stock_number,
        slug: car.slug,

        // Basic vehicle information
        year: car.year,
        make: car.make,
        model: car.model,
        trim: car.trim,
        name: `${car.year} ${car.make} ${car.model} ${car.trim}`,
        condition: car.condition,
        vehicleType: car.vehicle_type,
        bodyStyle: car.body_style,

        // Pricing and mileage
        price: Number(car.price),
        originalMsrp: car.original_msrp
            ? Number(car.original_msrp)
            : null,
        mileage: car.mileage,

        // Appearance
        exteriorColor: car.exterior_color,
        interiorColor: car.interior_color,
        interiorMaterial: car.interior_material,

        // Performance
        transmission: car.transmission,
        drivetrain: car.drivetrain,
        fuelType: car.fuel_type,
        engine: car.engine,
        horsepower: car.horsepower,
        torque: car.torque_lb_ft,

        // Fuel efficiency
        mpgCity: car.mpg_city,
        mpgHighway: car.mpg_highway,
        mpgCombined: car.mpg_combined,
        batteryRange: car.battery_range_miles,

        // Capacity
        seatingCapacity: car.seating_capacity,
        doors: car.doors,

        // Detailed information
        description: car.description,
        highlights: car.highlights,
        features: car.features,
        specifications: car.specifications,
        conditionReport: car.condition_report,
        warranty: car.warranty,

        // Inventory
        availabilityStatus: car.availability_status,
        location: car.location,

        // Images
        images: car.image_urls,

        // Timestamps
        createdAt: car.created_at,
        updatedAt: car.updated_at
    };
};

const getSortedCars = async (sortBy = 'newest') => {

    const orderByOptions = {
        newest: 'c.created_at DESC',
        oldest: 'c.created_at ASC',
        priceLow: 'c.price ASC',
        priceHigh: 'c.price DESC',
        mileageLow: 'c.mileage ASC',
        mileageHigh: 'c.mileage DESC',
        year: 'c.year DESC',
        make: 'c.make ASC, c.model ASC'
    };

    const orderByClause =
        orderByOptions[sortBy] || orderByOptions.newest;

    const query = `
        SELECT
            c.id,
            c.slug,
            c.year,
            c.make,
            c.model,
            c.trim,
            c.condition,
            c.price,
            c.mileage,
            c.transmission,
            c.fuel_type,
            c.image_urls,
            c.availability_status
        FROM cars c
        WHERE c.availability_status = 'Available'
        ORDER BY ${orderByClause}
    `;

    const result = await db.query(query);

    return result.rows.map(car => ({
        id: car.id,
        slug: car.slug,
        year: car.year,
        make: car.make,
        model: car.model,
        trim: car.trim,
        condition: car.condition,
        price: Number(car.price),
        mileage: car.mileage,
        transmission: car.transmission,
        fuelType: car.fuel_type,
        imageUrl: car.image_urls?.[0] || '/images/default-car.jpg'
    }));
};

const getCarsByCondition = async (condition, sortBy = 'newest') => {

    const orderByOptions = {
        newest: 'c.year DESC',
        priceLow: 'c.price ASC',
        priceHigh: 'c.price DESC',
        mileageLow: 'c.mileage ASC',
        mileageHigh: 'c.mileage DESC'
    };

    const orderByClause =
        orderByOptions[sortBy] || orderByOptions.newest;

    const query = `
        SELECT *
        FROM cars c
        WHERE c.condition = $1
        AND c.availability_status = 'Available'
        ORDER BY ${orderByClause}
    `;

    const result = await db.query(query, [condition]);

    return result.rows.map(car => ({
        id: car.id,
        slug: car.slug,
        name: `${car.year} ${car.make} ${car.model} ${car.trim}`,
        year: car.year,
        make: car.make,
        model: car.model,
        trim: car.trim,
        price: Number(car.price),
        mileage: car.mileage,
        bodyStyle: car.body_style,
        image: car.image_urls?.[0] || '/images/default-car.jpg'
    }));
};

const getCarById = (carId) => getCar(carId, 'id');

const getCarBySlug = (carSlug) => getCar(carSlug, 'slug');

const addCar = async (car) => {
    const query = `
        INSERT INTO cars (
            vin,
            stock_number,
            slug,
            year,
            make,
            model,
            trim,
            condition,
            vehicle_type,
            body_style,
            price,
            original_msrp,
            mileage,
            exterior_color,
            interior_color,
            interior_material,
            transmission,
            drivetrain,
            fuel_type,
            engine,
            horsepower,
            torque_lb_ft,
            mpg_city,
            mpg_highway,
            mpg_combined,
            battery_range_miles,
            seating_capacity,
            doors,
            description,
            highlights,
            features,
            specifications,
            condition_report,
            warranty,
            availability_status,
            location,
            image_urls
        )
        VALUES (
            $1, $2, $3, $4, $5, $6, $7, $8, $9, $10,
            $11, $12, $13, $14, $15, $16, $17, $18, $19, $20,
            $21, $22, $23, $24, $25, $26, $27, $28, $29, $30,
            $31, $32, $33, $34, $35, $36, $37
        )
        RETURNING *
    `;

    const values = [
        car.vin,
        car.stockNumber,
        car.slug,
        car.year,
        car.make,
        car.model,
        car.trim,
        car.condition,
        car.vehicleType,
        car.bodyStyle,
        car.price,
        car.originalMsrp,
        car.mileage,
        car.exteriorColor,
        car.interiorColor,
        car.interiorMaterial,
        car.transmission,
        car.drivetrain,
        car.fuelType,
        car.engine,
        car.horsepower,
        car.torqueLbFt,
        car.mpgCity,
        car.mpgHighway,
        car.mpgCombined,
        car.batteryRangeMiles,
        car.seatingCapacity,
        car.doors,
        car.description,
        car.highlights,
        car.features,
        car.specifications,
        car.conditionReport,
        car.warranty,
        car.availabilityStatus,
        car.location,
        car.imageUrls
    ];

    const result = await db.query(query, values);
    return result.rows[0];
};

const updateCarPrice = async (carId, price) => {
    const query = `
        UPDATE cars
        SET price = $1,
            updated_at = CURRENT_TIMESTAMP
        WHERE id = $2
        RETURNING *
    `;

    const result = await db.query(query, [price, carId]);
    return result.rows[0] || null;
};

const deleteCar = async (carId) => {
    const query = `
        DELETE FROM cars
        WHERE id = $1
        RETURNING id
    `;

    const result = await db.query(query, [carId]);
    return result.rows[0] || null;
};

export {
    getCarById,
    getCarBySlug,
    getSortedCars,
    getCarsByCondition,
    addCar,
    updateCarPrice,
    deleteCar
};