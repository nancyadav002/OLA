#1. Retrieve all successful bookings:
CREATE View Successful_Bookings AS
SELECT * FROM bookings
WHERE Booking_status = 'Success';

SELECT * FROM Successful_Bookings;

#2. Find the average ride distance for each vehicle type:
CREATE view ride_distance_for_each_vehicle AS
SELECT vehicle_type, AVG(ride_distance)
AS avg_distance FROM bookings
GROUP BY vehicle_type;
SELECT * FROM ride_distance_for_each_vehicle;




#3. Get the total number of cancelled rides by customers:
CREATE VIEW cancelled_rides_by_customers AS
SELECT COUNT * FROM bookings
WHERE booking_status = 'Canceled by customer';
SELECT * FROM cancelled_rides_by_customers;


#4. List the top 5 customers who booked the highest number of rides:
CREATE view Top_5_customers AS
SELECT Customer_ID, COUNT(Booking_ID) as total_rides
FROM bookings
GROUP BY Customer_ID
ORDER BY total_rides DESC LIMIT 5;
SELECT * FROM Top_5_customers ;

#5. Get the number of rides cancelled by drivers due to personal and car-related issues:
CREATE VIEW Rides_canceled_by_drivers_P_C_Issues AS 
SELECT COUNT * FROM bookings
WHERE Canceled_rides_by_driver = ' Personal & car realted issue';
SELECT * FROM Rides_canceled_by_drivers_P_C_Issues;

#6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
CREATE vIEW Max_min_driver_rating AS
SELECT MAX (Driver_RAtings) as Max_rating,
MIN(Driver_ratings) as min_rating
FROM bookings WHERE Vehicle_type='Prime Sedan';




#7. Retrieve all rides where payment was made using UPI:
CREATE View UPI_Payment as
SELECT * FROM bookings
WHERE payment_method = 'UPI';



#8. Find the average customer rating per vehicle type:
CREATE view AVG_cust_ratings AS
SELECT Vehicle_type, AVG(customer_rating) as AVG_customer_rating
FROM bookings
GROUP BY vehicle_type;

#9. Calculate the total booking value of rides completed successfully:
CREATE view total_successful_ride_value  AS
SELECT SUM(Booking_value) as total_successful_ride_value
FROM bookings
WHERE Booking_status ='Success';

#10. List all incomplete rides along with the reason
CREATE VIEW incomplete_rides_reason as
SELECT booking_id, incomplete_rides_reason
FROM bookings
Where incomplete_rides = 'Yes';