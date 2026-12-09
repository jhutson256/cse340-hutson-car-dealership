-- Car dealership database seed
-- PostgreSQL
-- Creates one cars table and inserts 20 fictional sample vehicles.
-- All prices, mileage, VINs, descriptions, and inventory details are demo data.

BEGIN;

DROP TABLE IF EXISTS cars CASCADE;

CREATE TABLE cars (
    id                  SERIAL PRIMARY KEY,
    vin                 VARCHAR(17) UNIQUE NOT NULL,
    stock_number        VARCHAR(30) UNIQUE NOT NULL,
    slug                VARCHAR(250) UNIQUE NOT NULL,

    year                SMALLINT NOT NULL CHECK (year BETWEEN 1900 AND 2100),
    make                VARCHAR(80) NOT NULL,
    model               VARCHAR(100) NOT NULL,
    trim                VARCHAR(100),
    condition           VARCHAR(20) NOT NULL CHECK (condition IN ('New', 'Used', 'Certified Pre-Owned')),
    vehicle_type        VARCHAR(40) NOT NULL,
    body_style          VARCHAR(40) NOT NULL,

    price               NUMERIC(12, 2) NOT NULL CHECK (price >= 0),
    original_msrp       NUMERIC(12, 2),
    mileage             INTEGER NOT NULL DEFAULT 0 CHECK (mileage >= 0),
    exterior_color      VARCHAR(60),
    interior_color      VARCHAR(60),
    interior_material   VARCHAR(60),

    transmission        VARCHAR(60),
    drivetrain          VARCHAR(20),
    fuel_type           VARCHAR(40),
    engine              VARCHAR(150),
    horsepower          INTEGER,
    torque_lb_ft        INTEGER,
    mpg_city            NUMERIC(5, 1),
    mpg_highway         NUMERIC(5, 1),
    mpg_combined        NUMERIC(5, 1),
    battery_range_miles INTEGER,
    seating_capacity    SMALLINT,
    doors               SMALLINT,

    description         TEXT NOT NULL,
    highlights          TEXT[] NOT NULL DEFAULT ARRAY[]::TEXT[],
    features            JSONB NOT NULL DEFAULT '{}'::JSONB,
    specifications      JSONB NOT NULL DEFAULT '{}'::JSONB,
    condition_report    TEXT,
    warranty            TEXT,
    availability_status VARCHAR(30) NOT NULL DEFAULT 'Available'
                        CHECK (availability_status IN ('Available', 'Pending', 'Sold')),
    location            VARCHAR(120),
    image_urls          TEXT[] NOT NULL DEFAULT ARRAY[]::TEXT[],

    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_cars_make_model ON cars (make, model);
CREATE INDEX idx_cars_year ON cars (year);
CREATE INDEX idx_cars_price ON cars (price);
CREATE INDEX idx_cars_mileage ON cars (mileage);
CREATE INDEX idx_cars_condition ON cars (condition);
CREATE INDEX idx_cars_body_style ON cars (body_style);
CREATE INDEX idx_cars_availability ON cars (availability_status);

INSERT INTO cars (
    vin, stock_number, slug, year, make, model, trim, condition, vehicle_type,
    body_style, price, original_msrp, mileage, exterior_color, interior_color,
    interior_material, transmission, drivetrain, fuel_type, engine, horsepower,
    torque_lb_ft, mpg_city, mpg_highway, mpg_combined, battery_range_miles,
    seating_capacity, doors, description, highlights, features, specifications,
    condition_report, warranty, location, image_urls
) VALUES

('1HGCM82633A100001','STK-1001','2022-toyota-camry-se',2022,'Toyota','Camry','SE','Used','Car','Sedan',
 23995,28945,28410,'Celestial Silver Metallic','Black','Sport SofTex','8-speed automatic','FWD','Gasoline','2.5L 4-cylinder',203,184,28,39,32,NULL,5,4,
 'A comfortable midsize sedan with a sporty appearance, responsive handling, and excellent everyday practicality. This Camry SE includes modern driver assistance, smartphone connectivity, and a spacious cabin suited to commuting or family travel.',
 ARRAY['One-owner history reported','Toyota Safety Sense','Apple CarPlay and Android Auto'],
 '{"comfort":["Dual-zone automatic climate control","Power driver seat","Leather-wrapped steering wheel"],"technology":["8-inch touchscreen","Apple CarPlay","Android Auto","Bluetooth","USB ports"],"safety":["Pre-collision system","Lane departure alert","Adaptive cruise control","Blind-spot monitor"],"exterior":["18-inch alloy wheels","LED headlights","Sport mesh grille"]}'::jsonb,
 '{"dimensions":{"length_in":192.1,"width_in":72.4,"height_in":56.9,"wheelbase_in":111.2},"cargo_capacity_cu_ft":15.1,"fuel_tank_gal":15.8,"cylinders":4}'::jsonb,
 'Light cosmetic wear consistent with mileage. No major interior damage reported in this sample listing.',
 'Dealer limited powertrain coverage may be available; confirm terms with the dealership.',
 'Rexburg, ID',
 ARRAY['/images/cars/2022-toyota-camry-se-1.jpg','/images/cars/2022-toyota-camry-se-2.jpg']),

('2T3W1RFV8MW100002','STK-1002','2021-toyota-rav4-xle',2021,'Toyota','RAV4','XLE','Used','SUV','Compact SUV',
 26950,29650,35620,'Magnetic Gray Metallic','Ash','Fabric','8-speed automatic','AWD','Gasoline','2.5L 4-cylinder',203,184,27,33,29,NULL,5,4,
 'A versatile compact SUV offering useful cargo room, confident all-weather traction, and comfortable seating for five. The XLE trim adds convenience features that make it a strong option for daily driving and weekend trips.',
 ARRAY['All-wheel drive','Power moonroof','Toyota Safety Sense'],
 '{"comfort":["Dual-zone climate control","Power driver seat","Heated side mirrors"],"technology":["7-inch touchscreen","Apple CarPlay","Android Auto","Bluetooth"],"safety":["Blind-spot monitor","Rear cross-traffic alert","Lane tracing assist","Backup camera"],"exterior":["17-inch alloy wheels","Roof rails","Fog light accents"]}'::jsonb,
 '{"cargo_capacity_cu_ft":37.6,"max_cargo_capacity_cu_ft":69.8,"ground_clearance_in":8.4,"towing_capacity_lb":1500,"cylinders":4}'::jsonb,
 'Normal wear for a used SUV. Tires and brakes should be inspected during an in-person evaluation.',
 'Remaining factory coverage, if any, depends on original in-service date and mileage.',
 'Rexburg, ID',
 ARRAY['/images/cars/2021-toyota-rav4-xle-1.jpg','/images/cars/2021-toyota-rav4-xle-2.jpg']),

('3FA6P0H73KR100003','STK-1003','2019-ford-fusion-se',2019,'Ford','Fusion','SE','Used','Car','Sedan',
 15900,24120,61200,'Oxford White','Ebony','Cloth','6-speed automatic','FWD','Gasoline','1.5L EcoBoost turbo 4-cylinder',181,185,23,34,27,NULL,5,4,
 'A value-focused midsize sedan with a quiet ride, supportive seats, and a turbocharged engine. The Fusion SE provides practical passenger space and useful connectivity for a budget-conscious driver.',
 ARRAY['Turbocharged engine','Rearview camera','SYNC infotainment'],
 '{"comfort":["Power driver seat","Air conditioning","Cruise control"],"technology":["SYNC touchscreen","Bluetooth","USB connectivity","Steering-wheel audio controls"],"safety":["Rearview camera","AdvanceTrac stability control","Multiple airbags"],"exterior":["17-inch alloy wheels","Automatic headlights"]}'::jsonb,
 '{"cargo_capacity_cu_ft":16.0,"fuel_tank_gal":16.5,"cylinders":4,"engine_displacement_l":1.5}'::jsonb,
 'Used vehicle with higher mileage. Listing recommends a complete mechanical inspection and review of available service records.',
 'Sold as used inventory; any dealer or third-party coverage must be confirmed before purchase.',
 'Idaho Falls, ID',
 ARRAY['/images/cars/2019-ford-fusion-se-1.jpg','/images/cars/2019-ford-fusion-se-2.jpg']),

('4T1B11HK5JU100004','STK-1004','2018-toyota-camry-xle',2018,'Toyota','Camry','XLE','Used','Car','Sedan',
 18950,29950,74800,'Ruby Flare Pearl','Macadamia','Leather','8-speed automatic','FWD','Gasoline','2.5L 4-cylinder',203,184,28,39,32,NULL,5,4,
 'The Camry XLE pairs a smooth, efficient powertrain with an upscale cabin and a generous list of comfort features. A roomy rear seat and large trunk make it a practical choice for longer drives.',
 ARRAY['Leather-trimmed seating','Heated front seats','Adaptive cruise control'],
 '{"comfort":["Leather-trimmed seats","Heated front seats","Power passenger seat","Dual-zone climate control"],"technology":["8-inch touchscreen","Navigation capability","Apple CarPlay","Bluetooth"],"safety":["Toyota Safety Sense","Blind-spot monitor","Rear cross-traffic alert"],"exterior":["18-inch alloy wheels","LED lighting","Power moonroof"]}'::jsonb,
 '{"cargo_capacity_cu_ft":15.1,"wheelbase_in":111.2,"fuel_tank_gal":15.8,"cylinders":4}'::jsonb,
 'Visible wear may be present on high-contact interior surfaces. Ask for the current inspection report.',
 'Coverage options may be available through the dealership.',
 'Rexburg, ID',
 ARRAY['/images/cars/2018-toyota-camry-xle-1.jpg','/images/cars/2018-toyota-camry-xle-2.jpg']),

('5NPE24AF4FH100005','STK-1005','2015-hyundai-sonata-sport',2015,'Hyundai','Sonata','Sport','Used','Car','Sedan',
 10950,25100,92300,'Phantom Black','Gray','Leatherette and cloth','6-speed automatic','FWD','Gasoline','2.4L 4-cylinder',185,178,24,35,28,NULL,5,4,
 'A spacious sedan with sporty styling, a comfortable ride, and straightforward controls. The Sport trim adds distinctive exterior details while retaining the Sonata’s practical cabin and trunk space.',
 ARRAY['Sport appearance package','Bluetooth connectivity','Backup camera'],
 '{"comfort":["Power driver seat","Air conditioning","Cruise control"],"technology":["Touchscreen audio","Bluetooth","USB and auxiliary inputs"],"safety":["Backup camera","Electronic stability control","Multiple airbags"],"exterior":["Sport grille","Alloy wheels","Fog lights"]}'::jsonb,
 '{"cargo_capacity_cu_ft":16.3,"fuel_tank_gal":18.5,"cylinders":4,"engine_displacement_l":2.4}'::jsonb,
 'Higher-mileage vehicle. Cosmetic blemishes and age-related wear should be expected; inspect prior to purchase.',
 'No factory warranty is represented as remaining; ask about optional service contracts.',
 'Idaho Falls, ID',
 ARRAY['/images/cars/2015-hyundai-sonata-sport-1.jpg']),

('1C4RJFBG7FC100006','STK-1006','2015-jeep-grand-cherokee-limited',2015,'Jeep','Grand Cherokee','Limited','Used','SUV','Midsize SUV',
 16900,38995,88750,'Brilliant Black Crystal','Black','Leather','8-speed automatic','4WD','Gasoline','3.6L V6',295,260,17,24,20,NULL,5,4,
 'A capable midsize SUV with a comfortable interior and four-wheel-drive confidence. The Limited trim adds leather seating and convenience equipment, making it suitable for road trips and changing weather.',
 ARRAY['Four-wheel drive','Leather interior','V6 power'],
 '{"comfort":["Heated front seats","Heated steering wheel","Power liftgate","Dual-zone climate control"],"technology":["Uconnect touchscreen","Bluetooth","USB ports","Satellite radio capability"],"safety":["Rearview camera","Rear parking sensors","Stability control"],"exterior":["18-inch alloy wheels","Roof rails","Fog lamps"]}'::jsonb,
 '{"cargo_capacity_cu_ft":36.3,"max_cargo_capacity_cu_ft":68.3,"towing_capacity_lb":6200,"cylinders":6,"transfer_case":"4WD system"}'::jsonb,
 'Used SUV with elevated mileage. Four-wheel-drive operation and maintenance history should be verified.',
 'Optional dealer service contract may be available.',
 'Rexburg, ID',
 ARRAY['/images/cars/2015-jeep-grand-cherokee-limited-1.jpg','/images/cars/2015-jeep-grand-cherokee-limited-2.jpg']),

('2HKRW2H58JH100007','STK-1007','2018-honda-cr-v-ex',2018,'Honda','CR-V','EX','Used','SUV','Compact SUV',
 22900,27550,52600,'Modern Steel Metallic','Black','Cloth','CVT','AWD','Gasoline','1.5L turbocharged 4-cylinder',190,179,27,33,29,NULL,5,4,
 'A popular compact crossover with a flexible cargo area, efficient turbo engine, and easy-to-use interior. The EX trim brings additional driver assistance and convenience features.',
 ARRAY['All-wheel drive','Honda Sensing','Power moonroof'],
 '{"comfort":["Heated front seats","Dual-zone climate control","Power driver seat"],"technology":["7-inch touchscreen","Apple CarPlay","Android Auto","Bluetooth"],"safety":["Honda Sensing","Lane keeping assist","Adaptive cruise control","Blind-spot information"],"exterior":["17-inch alloy wheels","LED daytime running lights","Moonroof"]}'::jsonb,
 '{"cargo_capacity_cu_ft":39.2,"max_cargo_capacity_cu_ft":75.8,"ground_clearance_in":7.8,"cylinders":4,"engine_displacement_l":1.5}'::jsonb,
 'Appears consistent with an average-use family crossover. Verify tire condition and service history.',
 'Any remaining factory coverage is subject to manufacturer terms and in-service date.',
 'Rexburg, ID',
 ARRAY['/images/cars/2018-honda-cr-v-ex-1.jpg','/images/cars/2018-honda-cr-v-ex-2.jpg']),

('3GNAXSEV5JL100008','STK-1008','2018-chevrolet-equinox-lt',2018,'Chevrolet','Equinox','LT','Used','SUV','Compact SUV',
 17450,27600,68100,'Summit White','Jet Black','Premium cloth','6-speed automatic','AWD','Gasoline','1.5L turbocharged 4-cylinder',170,203,24,30,26,NULL,5,4,
 'A practical compact SUV with a comfortable ride, fold-flat rear seating, and useful infotainment features. Its all-wheel-drive setup adds confidence for winter driving.',
 ARRAY['AWD traction','Chevrolet MyLink','Rear vision camera'],
 '{"comfort":["Power driver seat","Air conditioning","60/40 split-folding rear seat"],"technology":["Chevrolet MyLink touchscreen","Apple CarPlay","Android Auto","Bluetooth"],"safety":["Rear vision camera","Stability control","Teen Driver technology"],"exterior":["17-inch alloy wheels","Roof rails"]}'::jsonb,
 '{"cargo_capacity_cu_ft":29.9,"max_cargo_capacity_cu_ft":63.9,"towing_capacity_lb":1500,"cylinders":4}'::jsonb,
 'Normal used-vehicle wear. Confirm AWD service history and inspect underbody condition.',
 'Ask dealer for current warranty and service-contract options.',
 'Idaho Falls, ID',
 ARRAY['/images/cars/2018-chevrolet-equinox-lt-1.jpg']),

('1N4AL3AP9JC100009','STK-1009','2018-nissan-altima-25-sv',2018,'Nissan','Altima','2.5 SV','Used','Car','Sedan',
 14900,25430,70500,'Gun Metallic','Charcoal','Cloth','CVT','FWD','Gasoline','2.5L 4-cylinder',179,177,27,38,31,NULL,5,4,
 'An efficient midsize sedan designed for comfortable commuting. The SV trim adds convenience and driver-assistance features while maintaining a roomy cabin and easy highway manners.',
 ARRAY['Blind-spot warning','Rearview monitor','Remote engine start'],
 '{"comfort":["Power driver seat","Dual-zone climate control","Remote start"],"technology":["NissanConnect display","Bluetooth","USB input","Steering-wheel controls"],"safety":["Blind-spot warning","Rear cross-traffic alert","Rearview monitor"],"exterior":["17-inch alloy wheels","Automatic headlights"]}'::jsonb,
 '{"cargo_capacity_cu_ft":15.4,"fuel_tank_gal":18.0,"cylinders":4,"engine_displacement_l":2.5}'::jsonb,
 'Used sedan with moderate-to-high mileage. Review maintenance records and CVT service history.',
 'Optional coverage subject to dealer availability.',
 'Rexburg, ID',
 ARRAY['/images/cars/2018-nissan-altima-sv-1.jpg']),

('1FMCU9GD5HUA10010','STK-1010','2017-ford-escape-se',2017,'Ford','Escape','SE','Used','SUV','Compact SUV',
 15400,26900,79200,'Ingot Silver','Charcoal Black','Cloth','6-speed automatic','4WD','Gasoline','1.5L EcoBoost turbo 4-cylinder',179,177,22,28,24,NULL,5,4,
 'A compact SUV with nimble handling, a useful cargo area, and a turbocharged engine. The SE trim balances everyday comfort with practical utility for errands and road trips.',
 ARRAY['Four-wheel drive','SYNC infotainment','Rearview camera'],
 '{"comfort":["Power driver seat","Air conditioning","Cruise control"],"technology":["SYNC system","Bluetooth","USB connectivity"],"safety":["Rearview camera","AdvanceTrac","Tire pressure monitoring"],"exterior":["17-inch alloy wheels","Fog lamps","Roof rails"]}'::jsonb,
 '{"cargo_capacity_cu_ft":34.0,"max_cargo_capacity_cu_ft":68.0,"towing_capacity_lb":2000,"cylinders":4}'::jsonb,
 'Higher-mileage used SUV. Inspect turbocharger service history, tires, brakes, and four-wheel-drive operation.',
 'Ask about optional extended service coverage.',
 'Idaho Falls, ID',
 ARRAY['/images/cars/2017-ford-escape-se-1.jpg']),

('5YJ3E1EA7KF100011','STK-1011','2019-tesla-model-3-standard-range-plus',2019,'Tesla','Model 3','Standard Range Plus','Used','Electric','Sedan',
 23900,39990,58400,'Pearl White Multi-Coat','Black','Premium synthetic','Single-speed direct drive','RWD','Electric','Single-motor electric',283,NULL,NULL,NULL,NULL,240,5,4,
 'An all-electric sedan with quick acceleration, a minimalist cabin, and access to Tesla’s charging ecosystem. The large central display controls navigation, media, vehicle settings, and driver-assistance functions.',
 ARRAY['All-electric driving','Glass roof','Over-the-air software updates'],
 '{"comfort":["Power-adjustable front seats","Heated front seats","Dual-zone climate control"],"technology":["15-inch center touchscreen","Navigation","Bluetooth","Mobile app connectivity"],"safety":["Automatic emergency braking","Lane departure avoidance","Rearview camera"],"exterior":["Glass roof","LED lighting","Aero-style wheels"]}'::jsonb,
 '{"estimated_range_miles":240,"charging_port":"Tesla connector (market dependent)","cargo_capacity_cu_ft":15.0,"drive_motor":"Single motor"}'::jsonb,
 'Battery health, charging equipment, software features, and remaining battery warranty must be independently verified.',
 'Battery and drive-unit warranty status depends on original delivery date and vehicle configuration.',
 'Rexburg, ID',
 ARRAY['/images/cars/2019-tesla-model-3-1.jpg','/images/cars/2019-tesla-model-3-2.jpg']),

('1G1ZD5ST6LF100012','STK-1012','2020-chevrolet-malibu-lt',2020,'Chevrolet','Malibu','LT','Used','Car','Sedan',
 18450,27220,43900,'Mosaic Black Metallic','Jet Black','Premium cloth','CVT','FWD','Gasoline','1.5L turbocharged 4-cylinder',160,184,29,36,32,NULL,5,4,
 'A comfortable sedan with a roomy rear seat, efficient turbocharged engine, and modern infotainment. The LT trim offers a good mix of technology and everyday convenience.',
 ARRAY['Low-mileage example','Apple CarPlay and Android Auto','Remote start'],
 '{"comfort":["Power driver seat","Dual-zone climate control","Remote start"],"technology":["8-inch touchscreen","Apple CarPlay","Android Auto","Bluetooth"],"safety":["Rear vision camera","Teen Driver","Stability control"],"exterior":["17-inch alloy wheels","LED daytime running lamps"]}'::jsonb,
 '{"cargo_capacity_cu_ft":15.7,"fuel_tank_gal":15.8,"cylinders":4,"engine_displacement_l":1.5}'::jsonb,
 'Mileage is relatively low for the model year. Verify maintenance records and inspect for prior body repairs.',
 'Remaining factory coverage, if applicable, is determined by in-service date and mileage.',
 'Rexburg, ID',
 ARRAY['/images/cars/2020-chevrolet-malibu-lt-1.jpg']),

('JM1BPACL5K1100013','STK-1013','2019-mazda-mazda3-select',2019,'Mazda','Mazda3','Select','Used','Car','Sedan',
 18900,23100,47200,'Machine Gray Metallic','Black','Leatherette','6-speed automatic','FWD','Gasoline','2.5L 4-cylinder',186,186,27,36,30,NULL,5,4,
 'A refined compact sedan with engaging steering, a quiet cabin, and upscale design. The Select trim adds useful comfort and connectivity features without sacrificing driving enjoyment.',
 ARRAY['Apple CarPlay and Android Auto','Blind-spot monitoring','Premium interior design'],
 '{"comfort":["Leatherette-trimmed seats","Dual-zone climate control","Leather-wrapped steering wheel"],"technology":["8.8-inch display","Apple CarPlay","Android Auto","Bluetooth"],"safety":["Blind-spot monitoring","Rear cross-traffic alert","Smart brake support"],"exterior":["16-inch alloy wheels","LED headlights"]}'::jsonb,
 '{"cargo_capacity_cu_ft":13.2,"fuel_tank_gal":13.2,"cylinders":4,"engine_displacement_l":2.5}'::jsonb,
 'Good candidate for a commuter vehicle. Check wheel condition and request a complete vehicle history report.',
 'Coverage subject to remaining manufacturer terms or optional dealer plans.',
 'Idaho Falls, ID',
 ARRAY['/images/cars/2019-mazda3-select-1.jpg']),

('2T1BURHE5JC100014','STK-1014','2018-toyota-corolla-le',2018,'Toyota','Corolla','LE','Used','Car','Sedan',
 16950,18950,63800,'Barcelona Red Metallic','Black','Fabric','CVT','FWD','Gasoline','1.8L 4-cylinder',132,128,28,36,32,NULL,5,4,
 'An economical compact sedan known for simple operation and low running costs. The Corolla LE is an approachable daily driver with a comfortable cabin and practical trunk.',
 ARRAY['Excellent commuter profile','Backup camera','Toyota Safety Sense'],
 '{"comfort":["Automatic climate control","Power windows and locks","Cruise control"],"technology":["Entune audio","Bluetooth","USB connectivity"],"safety":["Toyota Safety Sense","Pre-collision system","Lane departure alert","Backup camera"],"exterior":["16-inch steel wheels with covers","Automatic headlights"]}'::jsonb,
 '{"cargo_capacity_cu_ft":13.0,"fuel_tank_gal":13.2,"cylinders":4,"engine_displacement_l":1.8}'::jsonb,
 'Used vehicle with typical age-related wear. Inspect tires, brakes, and service records.',
 'Ask dealer about available limited powertrain coverage.',
 'Rexburg, ID',
 ARRAY['/images/cars/2018-toyota-corolla-le-1.jpg']),

('1FM5K8D84HGA10015','STK-1015','2017-ford-explorer-xlt',2017,'Ford','Explorer','XLT','Used','SUV','Midsize SUV',
 19400,36100,86400,'Shadow Black','Ebony','Cloth','6-speed automatic','4WD','Gasoline','3.5L V6',290,255,16,23,19,NULL,7,4,
 'A three-row SUV with flexible seating and substantial passenger room. The Explorer XLT is suited to larger households and drivers who need extra space for passengers or cargo.',
 ARRAY['Three-row seating','Four-wheel drive','SYNC connectivity'],
 '{"comfort":["Power driver seat","Tri-zone climate control","Power-adjustable pedals"],"technology":["SYNC touchscreen","Bluetooth","USB ports","Rear parking sensors"],"safety":["Rearview camera","Stability control","Multiple airbags"],"exterior":["18-inch alloy wheels","Roof rails","Fog lamps"]}'::jsonb,
 '{"seating_capacity":7,"cargo_capacity_cu_ft":21.0,"max_cargo_capacity_cu_ft":81.7,"towing_capacity_lb":5000,"cylinders":6}'::jsonb,
 'Higher-mileage three-row SUV. A pre-purchase inspection is recommended, including drivetrain and suspension checks.',
 'Optional dealer service contract may be available.',
 'Idaho Falls, ID',
 ARRAY['/images/cars/2017-ford-explorer-xlt-1.jpg']),

('WBA8E9G59GNU10016','STK-1016','2016-bmw-328i-xdrive',2016,'BMW','3 Series','328i xDrive','Used','Car','Luxury Sedan',
 17900,42150,81200,'Alpine White','Black','Dakota leather','8-speed automatic','AWD','Gasoline','2.0L TwinPower Turbo 4-cylinder',240,255,22,34,26,NULL,5,4,
 'A sport-oriented luxury sedan combining all-wheel-drive traction, a turbocharged engine, and a driver-focused cabin. The 328i xDrive offers a more engaging feel while remaining comfortable for everyday use.',
 ARRAY['xDrive all-wheel drive','Leather seating','Turbocharged performance'],
 '{"comfort":["Power front seats","Dual-zone climate control","Leather upholstery"],"technology":["iDrive display","Bluetooth","USB audio","Navigation capability"],"safety":["Dynamic stability control","Parking sensors","Multiple airbags"],"exterior":["Alloy wheels","Xenon or LED lighting by configuration","Sunroof"]}'::jsonb,
 '{"cargo_capacity_cu_ft":13.0,"fuel_tank_gal":15.8,"cylinders":4,"engine_displacement_l":2.0}'::jsonb,
 'Luxury vehicle with higher mileage. Review oil service history, cooling-system maintenance, and xDrive operation.',
 'Ask dealer about available used-vehicle coverage.',
 'Rexburg, ID',
 ARRAY['/images/cars/2016-bmw-328i-xdrive-1.jpg']),

('1C6RR7LT7KS100017','STK-1017','2019-ram-1500-big-horn',2019,'Ram','1500','Big Horn','Used','Truck','Full-Size Pickup',
 28900,41295,69700,'Granite Crystal Metallic','Diesel Gray','Cloth','8-speed automatic','4WD','Gasoline','5.7L HEMI V8',395,410,15,21,17,NULL,6,4,
 'A full-size pickup with a powerful V8, spacious crew cab, and useful towing capability. The Big Horn trim balances work-ready utility with comfort and convenience for everyday driving.',
 ARRAY['HEMI V8 engine','Crew cab','Four-wheel drive'],
 '{"comfort":["Power driver seat","Rear seat storage","Air conditioning"],"technology":["Uconnect touchscreen","Bluetooth","USB ports","Steering-wheel controls"],"safety":["ParkView rear camera","Electronic stability control","Trailer sway control"],"exterior":["Alloy wheels","Tow hooks","Bed lighting"]}'::jsonb,
 '{"cab":"Crew Cab","bed_length_ft":5.7,"towing_capacity_lb":11200,"payload_capacity_lb":1800,"cylinders":8,"engine_displacement_l":5.7}'::jsonb,
 'Used pickup with moderate-to-high mileage. Verify towing history, frame condition, and maintenance records.',
 'Ask about optional powertrain coverage and towing-related inspection.',
 'Idaho Falls, ID',
 ARRAY['/images/cars/2019-ram-1500-big-horn-1.jpg','/images/cars/2019-ram-1500-big-horn-2.jpg']),

('1GNSKCKC0JR100018','STK-1018','2018-chevrolet-tahoe-lt',2018,'Chevrolet','Tahoe','LT','Used','SUV','Full-Size SUV',
 32900,55200,93200,'Satin Steel Metallic','Jet Black','Leather','6-speed automatic','4WD','Gasoline','5.3L V8',355,383,16,22,18,NULL,8,4,
 'A full-size SUV with three rows, generous cargo capacity, and strong V8 performance. The Tahoe LT is designed for families who need room for passengers, luggage, and occasional towing.',
 ARRAY['Seating for up to eight','V8 engine','Four-wheel drive'],
 '{"comfort":["Leather-appointed seating","Power front seats","Tri-zone climate control","Power liftgate"],"technology":["Chevrolet MyLink","Apple CarPlay","Android Auto","Bluetooth"],"safety":["Rear vision camera","Rear park assist","Stability control"],"exterior":["Alloy wheels","Roof rails","Running boards"]}'::jsonb,
 '{"seating_capacity":8,"cargo_capacity_cu_ft":15.3,"max_cargo_capacity_cu_ft":94.7,"towing_capacity_lb":8400,"cylinders":8}'::jsonb,
 'High-mileage full-size SUV. Inspect suspension, brakes, transmission service, and four-wheel-drive components.',
 'Optional dealer coverage may be available; confirm exclusions for high mileage.',
 'Rexburg, ID',
 ARRAY['/images/cars/2018-chevrolet-tahoe-lt-1.jpg']),

('3VW2B7AJ5HM100019','STK-1019','2017-volkswagen-jetta-se',2017,'Volkswagen','Jetta','SE','Used','Car','Sedan',
 13950,22100,65400,'Pure White','Titan Black','V-Tex leatherette','6-speed automatic','FWD','Gasoline','1.4L turbocharged 4-cylinder',150,184,28,38,32,NULL,5,4,
 'A compact sedan with a turbocharged engine, clean styling, and a straightforward cabin. The Jetta SE is an efficient choice for commuting with a little extra low-end torque.',
 ARRAY['Turbocharged engine','Heated front seats','Bluetooth connectivity'],
 '{"comfort":["Heated front seats","Power driver seat","Leatherette seating"],"technology":["Touchscreen infotainment","Bluetooth","USB connectivity"],"safety":["Rearview camera","Electronic stability control","Tire pressure monitoring"],"exterior":["Alloy wheels","Power sunroof"]}'::jsonb,
 '{"cargo_capacity_cu_ft":15.7,"fuel_tank_gal":13.2,"cylinders":4,"engine_displacement_l":1.4}'::jsonb,
 'Used compact sedan. Review maintenance records and inspect turbocharger and transmission operation.',
 'Ask about available dealer service plans.',
 'Idaho Falls, ID',
 ARRAY['/images/cars/2017-volkswagen-jetta-se-1.jpg']),

('4S4BSANC5J3300020','STK-1020','2018-subaru-outback-premium',2018,'Subaru','Outback','2.5i Premium','Used','Wagon','Crossover Wagon',
 21900,27995,57200,'Crystal White Pearl','Slate Black','Cloth','CVT','AWD','Gasoline','2.5L BOXER 4-cylinder',175,174,25,32,28,NULL,5,4,
 'An all-weather wagon with standard symmetrical all-wheel drive, generous cargo room, and a comfortable elevated driving position. The Outback Premium is well suited to outdoor recreation and year-round commuting.',
 ARRAY['Symmetrical AWD','EyeSight driver assist','Roof rails'],
 '{"comfort":["Heated front seats","Power driver seat","Dual-zone climate control"],"technology":["Starlink touchscreen","Apple CarPlay","Android Auto","Bluetooth"],"safety":["EyeSight driver assist","Adaptive cruise control","Pre-collision braking","Lane departure warning"],"exterior":["Roof rails","Alloy wheels","Fog lights"]}'::jsonb,
 '{"cargo_capacity_cu_ft":35.5,"max_cargo_capacity_cu_ft":73.3,"ground_clearance_in":8.7,"towing_capacity_lb":2700,"cylinders":4}'::jsonb,
 'Good all-weather utility vehicle. Check CVT service history, underbody condition, and tire matching across all four wheels.',
 'Remaining factory coverage depends on original in-service date; dealer plans may be available.',
 'Rexburg, ID',
 ARRAY['/images/cars/2018-subaru-outback-premium-1.jpg','/images/cars/2018-subaru-outback-premium-2.jpg']),

('1FTFW1E58JFA10021','STK-1021','2018-ford-f150-xlt',2018,'Ford','F-150','XLT','Used','Truck','Full-Size Pickup',
 27900,39800,82400,'Race Red','Medium Earth Gray','Cloth','10-speed automatic','4WD','Gasoline','5.0L V8',395,400,16,22,18,NULL,6,4,
 'A versatile half-ton pickup with a V8 engine, four-wheel drive, and a roomy SuperCrew cabin. The XLT trim delivers practical equipment for job sites, hauling, and everyday use.',
 ARRAY['5.0L V8','SuperCrew cab','Trailer sway control'],
 '{"comfort":["Power driver seat","Rear under-seat storage","Cruise control"],"technology":["SYNC infotainment","Bluetooth","USB ports","Voice controls"],"safety":["Rearview camera","AdvanceTrac","Trailer sway control"],"exterior":["Alloy wheels","Tow package","Bed liner"]}'::jsonb,
 '{"cab":"SuperCrew","bed_length_ft":5.5,"towing_capacity_lb":9000,"payload_capacity_lb":2000,"cylinders":8,"engine_displacement_l":5.0}'::jsonb,
 'Work-use pickup with higher mileage. Inspect frame, bed, hitch, suspension, and evidence of heavy towing.',
 'Optional service contract availability should be confirmed with dealership.',
 'Idaho Falls, ID',
 ARRAY['/images/cars/2018-ford-f150-xlt-1.jpg']),

('KM8J3CA46JU100022','STK-1022','2018-hyundai-tucson-sel',2018,'Hyundai','Tucson','SEL','Used','SUV','Compact SUV',
 17950,24700,49300,'Dazzling White','Beige','Cloth','6-speed automatic','AWD','Gasoline','2.0L 4-cylinder',164,151,21,26,23,NULL,5,4,
 'A compact crossover with easy maneuverability, a comfortable seating position, and useful standard technology. The SEL trim adds convenience features for daily errands and weekend travel.',
 ARRAY['All-wheel drive','Heated front seats','Rearview camera'],
 '{"comfort":["Heated front seats","Power driver seat","Air conditioning"],"technology":["7-inch touchscreen","Apple CarPlay","Android Auto","Bluetooth"],"safety":["Blind-spot detection","Rear cross-traffic alert","Backup camera"],"exterior":["17-inch alloy wheels","Roof rails","Automatic headlights"]}'::jsonb,
 '{"cargo_capacity_cu_ft":30.1,"max_cargo_capacity_cu_ft":61.9,"ground_clearance_in":6.7,"cylinders":4}'::jsonb,
 'Moderate mileage for the model year. Inspect AWD operation, brakes, tires, and maintenance records.',
 'Ask about optional dealer-backed coverage.',
 'Rexburg, ID',
 ARRAY['/images/cars/2018-hyundai-tucson-sel-1.jpg']),

('1N4BZ1CP7KC100023','STK-1023','2019-nissan-leaf-sv-plus',2019,'Nissan','LEAF','SV Plus','Used','Electric','Hatchback',
 16900,36200,42100,'Brilliant Silver','Black','Cloth','Single-speed direct drive','FWD','Electric','110 kW electric motor',214,250,NULL,NULL,NULL,226,5,4,
 'A fully electric hatchback designed for efficient local and regional driving. The SV Plus battery configuration offers a longer estimated driving range than the standard LEAF, along with practical hatchback cargo access.',
 ARRAY['All-electric powertrain','ProPILOT Assist capability','Quick-charge capability'],
 '{"comfort":["Heated front seats","Heated steering wheel","Automatic climate control"],"technology":["NissanConnect touchscreen","Apple CarPlay","Android Auto","EV route planning"],"safety":["Automatic emergency braking","Blind-spot warning","Rear cross-traffic alert"],"exterior":["LED headlights","Alloy wheels","Quick-charge port"]}'::jsonb,
 '{"estimated_range_miles":226,"battery_capacity_kwh":62,"charging":["Level 1","Level 2","CHAdeMO DC fast charging"],"cargo_capacity_cu_ft":23.6}'::jsonb,
 'Battery state of health and fast-charging history are important evaluation points. Request a battery capacity report before purchase.',
 'Battery warranty status depends on original delivery date, mileage, and manufacturer terms.',
 'Idaho Falls, ID',
 ARRAY['/images/cars/2019-nissan-leaf-sv-plus-1.jpg']),

('2C3CDXBG4KH100024','STK-1024','2019-dodge-charger-sxt',2019,'Dodge','Charger','SXT','Used','Car','Full-Size Sedan',
 20900,29800,55200,'Octane Red Pearl','Black','Cloth','8-speed automatic','RWD','Gasoline','3.6L Pentastar V6',292,260,19,30,23,NULL,5,4,
 'A bold full-size sedan with rear-wheel-drive character, strong V6 performance, and generous passenger space. The Charger SXT combines muscle-car styling with four-door practicality.',
 ARRAY['Pentastar V6','Rear-wheel drive','Uconnect touchscreen'],
 '{"comfort":["Power driver seat","Dual-zone climate control","Cruise control"],"technology":["Uconnect touchscreen","Apple CarPlay","Android Auto","Bluetooth"],"safety":["ParkView rear camera","Electronic stability control","Multiple airbags"],"exterior":["Alloy wheels","LED daytime running lights","Sport-inspired body styling"]}'::jsonb,
 '{"cargo_capacity_cu_ft":16.5,"fuel_tank_gal":18.5,"cylinders":6,"engine_displacement_l":3.6}'::jsonb,
 'Used performance-oriented sedan. Inspect tires, brakes, suspension, and evidence of aggressive use.',
 'Ask dealership about available used-vehicle protection plans.',
 'Rexburg, ID',
 ARRAY['/images/cars/2019-dodge-charger-sxt-1.jpg']);

COMMIT;

-- Example query for a future vehicle details page:
-- SELECT * FROM cars WHERE slug = '2022-toyota-camry-se';
--
-- Example inventory query:
-- SELECT id, year, make, model, trim, price, mileage, exterior_color
-- FROM cars
-- WHERE availability_status = 'Available'
-- ORDER BY created_at DESC;

-- Practice database tables for assignments
-- This file accumulates changes from multiple assignments
-- Add new tables and modifications here as you work through the course

-- Contact Form Table
-- =========================================

CREATE TABLE IF NOT EXISTS contact_form (
    id SERIAL PRIMARY KEY,
    subject VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    submitted TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- =========================================
-- Roles Table
-- =========================================

CREATE TABLE IF NOT EXISTS roles (
    id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) UNIQUE NOT NULL,
    role_description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- =========================================
-- Users Table
-- =========================================

CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- =========================================
-- Add Role Relationship to Users
-- =========================================

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM information_schema.columns
        WHERE table_schema = current_schema()
        AND table_name = 'users'
        AND column_name = 'role_id'
    ) THEN
        ALTER TABLE users
        ADD COLUMN role_id INTEGER REFERENCES roles(id);
    END IF;
END $$;


-- =========================================
-- Seed Roles
-- =========================================

INSERT INTO roles (role_name, role_description)
VALUES
    ('user', 'Standard customer account with basic access'),
    ('employee', 'Dealership employee with access to employee features'),
    ('admin', 'Administrator with full system access')
ON CONFLICT (role_name) DO NOTHING;


-- =========================================
-- Set Default Role for New Users
-- =========================================

DO $$
DECLARE
    user_role_id INTEGER;
BEGIN
    SELECT id INTO user_role_id
    FROM roles
    WHERE role_name = 'user';

    IF user_role_id IS NOT NULL THEN
        EXECUTE format(
            'ALTER TABLE users ALTER COLUMN role_id SET DEFAULT %s',
            user_role_id
        );
    END IF;
END $$;


-- =========================================
-- Assign Existing Users a Default Role
-- =========================================

UPDATE users
SET role_id = (
    SELECT id
    FROM roles
    WHERE role_name = 'user'
)
WHERE role_id IS NULL;


-- =========================================
-- Ensure Admin Account Exists
-- =========================================
-- IMPORTANT:
-- Replace the placeholder email and password hash
-- with your own values before running this section.
--
-- The password must be a bcrypt hash, NOT plaintext.
--
-- This creates an administrator only if one does
-- not already exist.

INSERT INTO users (
    name,
    email,
    password,
    role_id
)
SELECT
    'Dealership Administrator',
    'admin@cardealership.com',
    '$2b$12$bi4q.QgBjaFLpBrhl9JUSeLXQxBmaVvpL6fu8.lsP9Bc4v7c9ldaK',
    r.id
FROM roles r
WHERE r.role_name = 'admin'
AND NOT EXISTS (
    SELECT 1
    FROM users u
    JOIN roles existing_role ON u.role_id = existing_role.id
    WHERE existing_role.role_name = 'admin'
);