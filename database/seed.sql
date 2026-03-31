USE transport_mgmt;

-- Vehicles
INSERT INTO vehicles (vehicle_number, type, capacity, model, ac) VALUES
('TN01AB1234', 'bus', 50, 'Volvo 9400', TRUE),
('TN02CD5678', 'bus', 40, 'Ashok Leyland Viking', FALSE),
('MTC-001', 'metro', 300, 'Alstom Metropolis', TRUE),
('MTC-002', 'metro', 300, 'Alstom Metropolis', TRUE),
('CAB-001', 'cab', 4, 'Swift Dzire', TRUE),
('CAB-002', 'cab', 6, 'Innova Crysta', TRUE),
('AUTO-001', 'auto', 3, 'Bajaj RE', FALSE),
('BIKE-001', 'bike', 1, 'Honda Activa', FALSE),
('FERRY-001', 'ferry', 80, 'River Express', FALSE),
('TRAIN-001', 'train', 500, 'Express Train', TRUE);

-- Drivers
INSERT INTO drivers (full_name, license_number, phone, vehicle_id, status, rating) VALUES
('Rajan Kumar', 'TN1234567890', '9876543210', 1, 'available', 4.5),
('Suresh Babu', 'TN0987654321', '9765432109', 5, 'available', 4.8),
('Murugan S', 'TN1122334455', '9654321098', 7, 'available', 4.3),
('Arjun Raj', 'TN5566778899', '9543210987', 6, 'available', 4.9),
('Karthik M', 'TN9900112233', '9432109876', 8, 'available', 4.6);

-- Routes
INSERT INTO routes (route_name, origin, destination, distance_km, transport_type, base_fare, duration_minutes, is_ac) VALUES
('Chennai Central - T.Nagar Express', 'Chennai Central', 'T.Nagar', 8.5, 'metro', 25.00, 22, TRUE),
('Chennai - Bangalore Bus', 'Chennai', 'Bangalore', 350.0, 'bus', 450.00, 360, TRUE),
('Chennai - Bangalore Night Sleeper', 'Chennai', 'Bangalore', 350.0, 'bus', 350.00, 380, FALSE),
('Tambaram - Guindy Metro', 'Tambaram', 'Guindy', 12.0, 'metro', 35.00, 30, TRUE),
('Airport Cab Service', 'City Center', 'Chennai Airport', 22.0, 'cab', 600.00, 45, TRUE),
('Local Auto - Anna Nagar', 'Koyambedu', 'Anna Nagar', 5.0, 'auto', 60.00, 20, FALSE),
('Bike Ride - Short Distance', 'Adyar', 'Velachery', 6.0, 'bike', 45.00, 18, FALSE),
('Chennai - Pondicherry Bus', 'Chennai', 'Pondicherry', 160.0, 'bus', 180.00, 180, FALSE),
('Chennai - Mumbai Train', 'Chennai Central', 'Mumbai CST', 1279.0, 'train', 1200.00, 1200, TRUE),
('Backwater Ferry Ride', 'Marina Beach', 'Ennore Port', 18.0, 'ferry', 80.00, 60, FALSE),
('Premium Cab - Intra City', 'Nungambakkam', 'OMR IT Park', 18.0, 'cab', 400.00, 40, TRUE),
('Economy Auto Ride', 'T.Nagar', 'Adyar', 7.0, 'auto', 80.00, 25, FALSE);

-- Trips (next 7 days)
INSERT INTO trips (route_id, vehicle_id, driver_id, departure_time, arrival_time, available_seats, fare, status) VALUES
(1, 3, NULL, DATE_ADD(NOW(), INTERVAL 2 HOUR),DATE_ADD(DATE_ADD(NOW(), INTERVAL 2 HOUR), INTERVAL 22 MINUTE), 200, 25.00, 'scheduled'),
(2, 1, 1, DATE_ADD(NOW(), INTERVAL 5 HOUR), DATE_ADD(NOW(), INTERVAL 11 HOUR), 35, 450.00, 'scheduled'),
(3, 2, NULL, DATE_ADD(NOW(), INTERVAL 8 HOUR), DATE_ADD(NOW(), INTERVAL 14 HOUR), 30, 350.00, 'scheduled'),
(5, 5, 2, DATE_ADD(NOW(), INTERVAL 1 HOUR), DATE_ADD(NOW(), INTERVAL 2 HOUR), 3, 600.00, 'scheduled'),
(6, 7, 3, DATE_ADD(NOW(), INTERVAL 30 MINUTE), DATE_ADD(NOW(), INTERVAL 50 MINUTE), 2, 60.00, 'scheduled'),
(9, 10, NULL, DATE_ADD(NOW(), INTERVAL 3 HOUR), DATE_ADD(DATE_ADD(NOW(), INTERVAL 3 HOUR), INTERVAL 20 HOUR), 200, 1200.00, 'scheduled'),
(10, 9, NULL, DATE_ADD(NOW(), INTERVAL 4 HOUR), DATE_ADD(NOW(), INTERVAL 5 HOUR), 60, 80.00, 'scheduled'),
(11, 6, 4, DATE_ADD(NOW(), INTERVAL 1 HOUR), DATE_ADD(NOW(), INTERVAL 2 HOUR), 4, 400.00, 'scheduled');
-- Transport Recommendations Reference Data
INSERT INTO transport_recommendations 
(transport_type, suitable_for_distance, cost_level, comfort_level, eco_friendly, suitable_luggage, weather_dependent, description, icon) 
VALUES
('metro', '5-30 km', 'low', 'moderate', TRUE, 'LIGHT', FALSE, 'Best for daily urban commute. Fast, punctual, and immune to traffic. Ideal for office-goers and students.', 'subway'),
('bus', '10-500 km', 'low', 'basic', TRUE, 'HEAVY', FALSE, 'Most economical for both city and intercity travel. Wide route coverage. Best for budget travelers.', 'directions_bus'),
('train', '100-2000 km', 'low', 'moderate', TRUE, 'HEAVY', FALSE, 'Best for long-distance travel. Comfortable overnight journeys, dining options, multiple classes available.', 'train'),
('cab', '1-100 km', 'high', 'premium', FALSE, 'HEAVY', FALSE, 'Door-to-door service, maximum convenience. Ideal for airport trips, elderly passengers, and groups with heavy luggage.', 'local_taxi'),
('auto', '1-15 km', 'medium', 'basic', FALSE, 'LIGHT', TRUE, 'Convenient for short urban hops. Beats traffic in narrow lanes. Affordable but open to weather.', 'electric_rickshaw'),
('bike', '1-20 km', 'low', 'basic', FALSE, 'NONE', TRUE, 'Fastest through traffic for short distances. Perfect for solo quick errands. Weather-dependent.', 'two_wheeler'),
('ferry', '5-50 km', 'medium', 'moderate', TRUE, 'light', TRUE, 'Scenic and relaxing water travel. Avoids road congestion. Great where waterways connect destinations.', 'directions_boat');
-- Sample admin user (password: Admin@123)
INSERT INTO users (full_name, email, password_hash, phone, role) VALUES
('Admin User', 'admin@transport.com', 'pbkdf2:sha256:600000$placeholder_hash', '9000000001', 'admin');