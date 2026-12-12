Create Database property_rental

CREATE TABLE Owner (
    owner_id INT PRIMARY KEY IDENTITY(1,1),name VARCHAR(100),phone VARCHAR(15),email VARCHAR(100),cnic CHAR(15) UNIQUE,address VARCHAR(255)
)

CREATE TABLE Tenant (tenant_id INT PRIMARY KEY IDENTITY(1,1),name VARCHAR(100),phone VARCHAR(15),email VARCHAR(100),cnic CHAR(15) UNIQUE,address VARCHAR(255)
)

CREATE TABLE Users (
    user_id INT PRIMARY KEY IDENTITY(1,1),username VARCHAR(50) UNIQUE,password_hash VARCHAR(255),role VARCHAR(20)
)

CREATE TABLE Property (
    property_id INT PRIMARY KEY IDENTITY(1,1),owner_id INT,title VARCHAR(100),type VARCHAR(30),address VARCHAR(255),city VARCHAR(50),
    listed_rent DECIMAL(10,2),status VARCHAR(20),FOREIGN KEY (owner_id) REFERENCES Owner(owner_id)
)

CREATE TABLE Rental_Agreement (
    agreement_id INT PRIMARY KEY IDENTITY(1,1),property_id INT,tenant_id INT,start_date DATE,end_date DATE,agreed_rent DECIMAL(10,2),
    deposit DECIMAL(10,2),status VARCHAR(20),FOREIGN KEY (property_id) REFERENCES Property(property_id),FOREIGN KEY (tenant_id) REFERENCES Tenant(tenant_id)
)


CREATE TABLE Payment (
    payment_id INT PRIMARY KEY IDENTITY(1,1),agreement_id INT,user_id INT,pay_date DATE,rent_month DATE,amount DECIMAL(10,2),method VARCHAR(20),remarks VARCHAR(255),
    FOREIGN KEY (agreement_id) REFERENCES Rental_Agreement(agreement_id),FOREIGN KEY (user_id) REFERENCES Users(user_id)
)


INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Ahmed Khan', '0351-2867825', 'ahmed.khan@gmail.com', '61131-4744854-3', 'F-8, Islamabad')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Zubair Ahmed', '0352-2719583', 'zubair.ahmed@gmail.com', '61104-1499914-2', 'E-11, Islamabad')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Sara Malik', '0313-4903402', 'sara.malik@gmail.com', '35271-4335942-9', 'Model Town, Lahore')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Bilal Sheikh', '0334-4698379', 'bilal.sheikh@gmail.com', '42100-3678638-7', 'Gulshan-e-Iqbal, Karachi')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Nadia Farooq', '0325-5661907', 'nadia.farooq@gmail.com', '35297-6647119-2', 'Gulberg III, Lahore')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Rabia Hussain', '0306-7374122', 'rabia.hussain@gmail.com', '35244-5437923-1', 'DHA Phase 4, Lahore')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Adnan Siddiqui', '0357-8707870', 'adnan.siddiqui@gmail.com', '42248-2322047-9', 'Bahadurabad, Karachi')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Imran Qureshi', '0328-7067228', 'imran.qureshi@gmail.com', '61105-4823498-5', 'G-10, Islamabad')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Waqar Younas', '0309-4905582', 'waqar.younas@gmail.com', '61135-8606962-6', 'G-9, Islamabad')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Fatima Zahra', '0310-7210606', 'fatima.zahra@gmail.com', '37485-5479144-2', 'Satellite Town, Rawalpindi')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Tariq Mehmood', '0341-3871230', 'tariq.mehmood@gmail.com', '17320-8755439-7', 'Hayatabad, Peshawar')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Sadia Iqbal', '0322-4684531', 'sadia.iqbal@gmail.com', '33129-1538552-6', 'Peoples Colony, Faisalabad')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Mehwish Anwar', '0333-5491946', 'mehwish.anwar@gmail.com', '13172-6279418-4', 'Jinnahabad, Abbottabad')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Kamran Butt', '0354-9375710', 'kamran.butt@gmail.com', '42118-5443951-3', 'North Nazimabad, Karachi')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Hassan Raza', '0315-5408072', 'hassan.raza@gmail.com', '37446-4679591-3', 'Chaklala Scheme 3, Rawalpindi')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Sana Tahir', '0346-9279821', 'sana.tahir@gmail.com', '35214-3564251-3', 'Johar Town, Lahore')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Naveed Iqbal', '0357-8082668', 'naveed.iqbal@gmail.com', '37448-8852574-9', 'Commercial Market, Rawalpindi')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Junaid Akram', '0328-1192619', 'junaid.akram@gmail.com', '17396-5476583-6', 'Board Bazar, Peshawar')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Amna Bashir', '0309-5924115', 'amna.bashir@gmail.com', '36358-1054447-5', 'Gulgasht Colony, Multan')
INSERT INTO Owner (name, phone, email, cnic, address) VALUES ('Lubna Saeed', '0340-3997281', 'lubna.saeed@gmail.com', '33180-6007072-9', 'Madina Town, Faisalabad')


INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Usman Tariq', '0341-4337174', 'usman.tariq@gmail.com', '61197-3710343-9', 'PWD, Islamabad')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Ayesha Noor', '0342-1009594', 'ayesha.noor@gmail.com', '35202-2876828-6', 'Johar Town, Lahore')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Hamza Riaz', '0323-5017343', 'hamza.riaz@gmail.com', '42172-2321324-2', 'DHA Phase 5, Karachi')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Faisal Javed', '0354-9153566', 'faisal.javed@gmail.com', '61198-3109911-3', 'I-8, Islamabad')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Maryam Shah', '0355-8973915', 'maryam.shah@gmail.com', '35267-8099076-4', 'Wapda Town, Lahore')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Danish Rehman', '0346-4374754', 'danish.rehman@gmail.com', '42285-7264956-8', 'Gulistan-e-Jauhar, Karachi')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Hina Aslam', '0347-8574680', 'hina.aslam@gmail.com', '37428-2074176-6', 'Bahria Town, Rawalpindi')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Saad Mustafa', '0308-4860684', 'saad.mustafa@gmail.com', '17309-1987737-4', 'University Road, Peshawar')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Iqra Yousaf', '0309-1527021', 'iqra.yousaf@gmail.com', '33165-4993055-5', 'Madina Town, Faisalabad')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Owais Karim', '0350-9143903', 'owais.karim@gmail.com', '42116-8930103-4', 'Nazimabad, Karachi')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Zainab Ali', '0331-7829332', 'zainab.ali@gmail.com', '35212-8231838-6', 'Samanabad, Lahore')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Talha Nawaz', '0332-7897151', 'talha.nawaz@gmail.com', '61186-2651177-1', 'F-10, Islamabad')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Komal Rashid', '0333-6692553', 'komal.rashid@gmail.com', '13124-4191175-9', 'Mansehra Road, Abbottabad')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Rehan Malik', '0334-3351868', 'rehan.malik@gmail.com', '37435-8761611-4', 'Saddar, Rawalpindi')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Nimra Khalid', '0305-8434500', 'nimra.khalid@gmail.com', '17383-1247595-2', 'Hayatabad, Peshawar')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Asad Mahmood', '0316-3790237', 'asad.mahmood@gmail.com', '36361-4586084-7', 'Gulgasht Colony, Multan')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Areeba Fatima', '0307-3762152', 'areeba.fatima@gmail.com', '35249-5449368-8', 'Iqbal Town, Lahore')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Shoaib Ahmad', '0328-8096887', 'shoaib.ahmad@gmail.com', '42124-5977931-4', 'Clifton, Karachi')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Sidra Bibi', '0309-2022698', 'sidra.bibi@gmail.com', '33106-8999183-9', 'Susan Road, Faisalabad')
INSERT INTO Tenant (name, phone, email, cnic, address) VALUES ('Fahad Hussain', '0340-3641282', 'fahad.hussain@gmail.com', '61110-4117625-2', 'Sector I-10, Islamabad')


INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (1, 'Sunrise Apartment', 'Apartment', 'F-8 Markaz', 'Islamabad', 45000, 'Rented')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (2, 'Green Villa', 'House', 'Bani Gala', 'Islamabad', 85000, 'Rented')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (3, 'City Heights Flat', 'Apartment', 'Model Town', 'Lahore', 38000, 'Rented')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (4, 'Sea View House', 'House', 'Clifton', 'Karachi', 95000, 'Rented')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (5, 'Pearl Residency', 'Apartment', 'Gulberg III', 'Lahore', 52000, 'Rented')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (6, 'Royal Palm Villa', 'Villa', 'DHA Phase 5', 'Lahore', 150000, 'Rented')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (7, 'Blue Lagoon Flat', 'Apartment', 'Bahadurabad', 'Karachi', 42000, 'Rented')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (8, 'Margalla View House', 'House', 'E-11', 'Islamabad', 120000, 'Rented')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (9, 'Kohsar Business Office', 'Office', 'Blue Area', 'Islamabad', 95000, 'Rented')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (10, 'Mall Road Shop', 'Shop', 'Saddar', 'Rawalpindi', 60000, 'Rented')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (11, 'Hayatabad Home', 'House', 'Phase 3 Hayatabad', 'Peshawar', 48000, 'Rented')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (12, 'Canal View Apartment', 'Apartment', 'Canal Road', 'Faisalabad', 30000, 'Rented')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (13, 'Pine Hills Cottage', 'House', 'Mandian', 'Abbottabad', 35000, 'Rented')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (14, 'Gulshan Trade Office', 'Office', 'Gulshan-e-Iqbal', 'Karachi', 70000, 'Rented')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (15, 'Bahria Heights Flat', 'Apartment', 'Bahria Town Phase 4', 'Rawalpindi', 55000, 'Rented')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (16, 'Garden Town Portion', 'House', 'Garden Town', 'Lahore', 40000, 'Available')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (17, 'Satellite Town Shop', 'Shop', 'Satellite Town', 'Rawalpindi', 45000, 'Available')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (18, 'University Town Flat', 'Apartment', 'University Town', 'Peshawar', 32000, 'Available')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (19, 'Cantt View House', 'House', 'Multan Cantt', 'Multan', 50000, 'Available')
INSERT INTO Property (owner_id, title, type, address, city, listed_rent, status) VALUES (20, 'D Ground Apartment', 'Apartment', 'D Ground', 'Faisalabad', 36000, 'Available')


INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (1, 1, '2025-11-01', '2026-10-31', 45000, 90000, 'Active')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (2, 2, '2026-01-01', '2026-12-31', 85000, 170000, 'Active')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (3, 3, '2025-12-01', '2026-11-30', 38000, 76000, 'Active')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (4, 4, '2026-02-01', '2027-01-31', 90000, 180000, 'Active')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (5, 5, '2026-03-01', '2027-02-28', 50000, 100000, 'Active')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (6, 6, '2026-01-15', '2027-01-14', 145000, 290000, 'Active')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (7, 7, '2025-12-15', '2026-12-14', 40000, 80000, 'Active')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (8, 8, '2026-04-01', '2027-03-31', 115000, 230000, 'Active')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (9, 9, '2026-02-15', '2027-02-14', 90000, 180000, 'Active')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (10, 10, '2026-03-15', '2027-03-14', 58000, 116000, 'Active')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (11, 11, '2026-05-01', '2027-04-30', 45000, 90000, 'Active')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (12, 12, '2025-11-15', '2026-11-14', 28000, 56000, 'Active')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (13, 13, '2026-06-01', '2027-05-31', 35000, 70000, 'Active')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (14, 14, '2026-04-15', '2027-04-14', 68000, 136000, 'Active')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (15, 15, '2026-07-01', '2027-06-30', 55000, 110000, 'Active')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (16, 16, '2024-06-01', '2025-05-31', 38000, 76000, 'Expired')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (17, 17, '2024-09-01', '2025-08-31', 42000, 84000, 'Expired')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (18, 18, '2024-07-01', '2025-06-30', 30000, 60000, 'Expired')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (19, 19, '2024-10-01', '2025-09-30', 48000, 96000, 'Expired')
INSERT INTO Rental_Agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status) VALUES (20, 20, '2025-01-01', '2025-12-31', 35000, 70000, 'Expired')
 

INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (1, 3, '2025-11-03', '2025-11-01', 45000, 'Bank Transfer', 'November 2025 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (2, 4, '2026-01-04', '2026-01-01', 85000, 'Cash', 'January 2026 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (3, 5, '2025-12-02', '2025-12-01', 38000, 'Cheque', 'December 2025 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (4, 6, '2026-02-03', '2026-02-01', 90000, 'Online Transfer', 'February 2026 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (5, 7, '2026-03-04', '2026-03-01', 50000, 'Bank Transfer', 'March 2026 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (6, 8, '2026-01-16', '2026-01-01', 145000, 'Cash', 'January 2026 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (7, 9, '2025-12-16', '2025-12-01', 40000, 'Cheque', 'December 2025 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (8, 10, '2026-04-02', '2026-04-01', 115000, 'Online Transfer', 'April 2026 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (9, 11, '2026-02-16', '2026-02-01', 90000, 'Bank Transfer', 'February 2026 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (10, 12, '2026-03-16', '2026-03-01', 58000, 'Cash', 'March 2026 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (11, 13, '2026-05-03', '2026-05-01', 45000, 'Cheque', 'May 2026 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (12, 14, '2025-11-16', '2025-11-01', 28000, 'Online Transfer', 'November 2025 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (13, 15, '2026-06-02', '2026-06-01', 35000, 'Bank Transfer', 'June 2026 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (14, 16, '2026-04-16', '2026-04-01', 68000, 'Cash', 'April 2026 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (15, 17, '2026-07-03', '2026-07-01', 55000, 'Cheque', 'July 2026 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (16, 18, '2024-06-04', '2024-06-01', 38000, 'Online Transfer', 'June 2024 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (17, 19, '2024-09-03', '2024-09-01', 42000, 'Bank Transfer', 'September 2024 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (18, 20, '2024-07-05', '2024-07-01', 30000, 'Cash', 'July 2024 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (19, 3, '2024-10-02', '2024-10-01', 48000, 'Cheque', 'October 2024 rent')
INSERT INTO Payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks) VALUES (20, 4, '2025-01-06', '2025-01-01', 35000, 'Online Transfer', 'January 2025 rent')



INSERT INTO Users (username, password_hash, role) VALUES ('admin1', '240be518fa', 'Admin')
INSERT INTO Users (username, password_hash, role) VALUES ('admin2', 'becf77f3ec', 'Admin')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk1', 'ca8df17b82', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk2', 'd4824f8d99', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk3', '74dbca9b4c', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk4', '90d47c1f98', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk5', 'be004371d0', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk6', '175d830909', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk7', '9ae77cd160', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk8', 'b1e62c6f39', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk9', '2b1bc89a38', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk10', '9cf166a635', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk11', '4ede4ce428', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk12', '16b6ec4a70', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk13', '3c49ddb699', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk14', '50e786ca0d', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk15', 'cd8abc0b70', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk16', '75dfca9111', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk17', 'c4e9532402', 'Clerk')
INSERT INTO Users (username, password_hash, role) VALUES ('clerk18', 'b43cc8ae5c', 'Clerk')

----------FUNCTIONS-----------
Function 1 : fn_TotalPaid
create or alter function fn_TotalPaid (@agreement_id int)
returns decimal(12,2)
as
begin
 declare @total decimal(12,2)
 select @total = isnull(sum(amount), 0)
 from payment
 where agreement_id = @agreement_id
 return @total
end
Function 2 : fn_YearlyRent
create or alter function fn_YearlyRent (@agreement_id int)
returns decimal(12,2)
as
begin
 declare @rent decimal(12,2)
 select @rent = agreed_rent
 from rental_agreement
 where agreement_id = @agreement_id
 if @rent is null
 return -1
 return @rent * 12
end
Function 3 : fn_DaysRemaining
create or alter function fn_DaysRemaining (@agreement_id int)
returns int
as
begin
 declare @end date
 declare @days int
 select @end = end_date
 from rental_agreement
 where agreement_id = @agreement_id
 if @end is null
 return -1
 set @days = datediff(day, getdate(), @end)
 if @days < 0
 set @days = 0
 return @days
end
Page 2
Function 4 : fn_OwnerPropertyCount
create or alter function fn_OwnerPropertyCount (@owner_id int)
returns int
as
begin
 declare @count int
 if not exists (select * from owner where owner_id = @owner_id)
 return -1
 select @count = count(*)
 from property
 where owner_id = @owner_id
 return @count
end
Function 5 : fn_PropertiesByCity
create or alter function fn_PropertiesByCity (@city varchar(50))
returns table
as
return
(
 select p.property_id,
 p.title,
 p.type,
 p.address,
 p.listed_rent,
 p.status,
 o.name as owner_name,
 o.phone as owner_phone
 from property p
 join owner o on p.owner_id = o.owner_id
 where p.city = @city
)
Function 6 : fn_PaymentsByMethod
create or alter function fn_PaymentsByMethod (@method varchar(30))
returns table
as
return
(
 select pay.payment_id,
 pay.pay_date,
 pay.rent_month,
 pay.amount,
 t.name as tenant_name,
 p.title as property_title
 from payment pay
 join rental_agreement ra on pay.agreement_id = ra.agreement_id
 join tenant t on ra.tenant_id = t.tenant_id
 join property p on ra.property_id = p.property_id
 where pay.method = @method
)
Page 3
Function 7 : fn_AgreementsByStatus
create or alter function fn_AgreementsByStatus (@status varchar(20))
returns table
as
return
(
 select ra.agreement_id,
 t.name as tenant_name,
 p.title as property_title,
 ra.start_date,
 ra.end_date,
 ra.agreed_rent,
 ra.deposit
 from rental_agreement ra
 join tenant t on ra.tenant_id = t.tenant_id
 join property p on ra.property_id = p.property_id
 where ra.status = @status
)
Function 8 : fn_TenantPayments
create or alter function fn_TenantPayments (@tenant_id int)
returns @result table
(
 payment_id int,
 property_title varchar(100),
 rent_month date,
 pay_date date,
 amount decimal(12,2),
 method varchar(30),
 paid_late varchar(3)
)
as
begin
 insert into @result
 select pay.payment_id,
 p.title,
 pay.rent_month,
 pay.pay_date,
 pay.amount,
 pay.method,
 case
 when pay.pay_date > eomonth(pay.rent_month) then 'Yes'
 else 'No'
 end
 from payment pay
 join rental_agreement ra on pay.agreement_id = ra.agreement_id
 join property p on ra.property_id = p.property_id
 where ra.tenant_id = @tenant_id
 return
end
Page 4
Function 9 : fn_OwnerProperties
create or alter function fn_OwnerProperties (@owner_id int)
returns @result table
(
 property_id int,
 title varchar(100),
 city varchar(50),
 listed_rent decimal(12,2),
 status varchar(20),
 rent_level varchar(10)
)
as
begin
 insert into @result
 select property_id,
 title,
 city,
 listed_rent,
 status,
 case
 when listed_rent >= 100000 then 'High'
 when listed_rent >= 50000 then 'Medium'
 else 'Low'
 end
 from property
 where owner_id = @owner_id
 return
end
Function 10 : fn_PaymentSummary
create or alter function fn_PaymentSummary ()
returns @result table
(
 method varchar(30),
 total_payments int,
 total_amount decimal(14,2)
)
as
begin
 insert into @result
 select method,
 count(*),
 sum(amount)
 from payment
 group by method
 insert into @result
 select 'TOTAL',
 sum(total_payments),
 sum(total_amount)
 from @result
 return
end

  
select dbo.fn_TotalPaid(1) as total_paid
select dbo.fn_YearlyRent(1) as yearly_rent
select dbo.fn_YearlyRent(9999) as yearly_rent
select dbo.fn_DaysRemaining(1) as days_left
select dbo.fn_OwnerPropertyCount(1) as total_properties
select * from dbo.fn_PropertiesByCity('Lahore')
select * from dbo.fn_PaymentsByMethod('Cash')
select * from dbo.fn_AgreementsByStatus('Active')
select * from dbo.fn_TenantPayments(1)
select * from dbo.fn_OwnerProperties(1)
select * from dbo.fn_PaymentSum

--------PROCEDURE------------
Procedure 1 : sp_AddOwner
create or alter procedure sp_AddOwner
 @name varchar(100),
 @phone varchar(20),
 @email varchar(100),
 @cnic varchar(20),
 @address varchar(200)
as
begin
 begin try
 if @name is null or @name = ''
 begin
 print 'Owner name is required'
 return
 end
 if exists (select * from owner where cnic = @cnic)
 begin
 print 'Owner with this CNIC already exists'
 return
 end
 insert into owner (name, phone, email, cnic, address)
 values (@name, @phone, @email, @cnic, @address)
 print 'Owner added successfully'
 end try
 begin catch
 print 'Error: ' + error_message()
 end catch
end
Procedure 2 : sp_AddTenant
create or alter procedure sp_AddTenant
 @name varchar(100),
 @phone varchar(20),
 @email varchar(100),
 @cnic varchar(20),
 @address varchar(200)
as
begin
 begin try
 if @name is null or @name = ''
 begin
 print 'Tenant name is required'
 return
 end
 if exists (select * from tenant where cnic = @cnic)
 begin
 print 'Tenant with this CNIC already exists'
 return
 end
 insert into tenant (name, phone, email, cnic, address)
 values (@name, @phone, @email, @cnic, @address)
 print 'Tenant added successfully'
 end try
 begin catch
 print 'Error: ' + error_message()
 end catch
end
Page 2
Procedure 3 : sp_AddProperty
create or alter procedure sp_AddProperty
 @owner_id int,
 @title varchar(100),
 @type varchar(30),
 @address varchar(200),
 @city varchar(50),
 @listed_rent decimal(12,2)
as
begin
 begin try
 if not exists (select * from owner where owner_id = @owner_id)
 begin
 print 'Owner does not exist'
 return
 end
 if @listed_rent <= 0
 begin
 print 'Rent must be greater than 0'
 return
 end
 insert into property (owner_id, title, type, address, city, listed_rent, status)
 values (@owner_id, @title, @type, @address, @city, @listed_rent, 'Available')
 print 'Property added successfully'
 end try
 begin catch
 print 'Error: ' + error_message()
 end catch
end
Page 3
Procedure 4 : sp_AddAgreement
create or alter procedure sp_AddAgreement
 @property_id int,
 @tenant_id int,
 @start_date date,
 @end_date date,
 @agreed_rent decimal(12,2),
 @deposit decimal(12,2)
as
begin
 begin try
 if not exists (select * from property where property_id = @property_id)
 begin
 print 'Property does not exist'
 return
 end
 if not exists (select * from tenant where tenant_id = @tenant_id)
 begin
 print 'Tenant does not exist'
 return
 end
 if exists (select * from property where property_id = @property_id and status <> 'Available')
 begin
 print 'Property is not available'
 return
 end
 if @end_date <= @start_date
 begin
 print 'End date must be after start date'
 return
 end
 if @agreed_rent <= 0
 begin
 print 'Rent must be greater than 0'
 return
 end
 begin transaction
 insert into rental_agreement (property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status)
 values (@property_id, @tenant_id, @start_date, @end_date, @agreed_rent, @deposit, 'Active')
 update property
 set status = 'Rented'
 where property_id = @property_id
 commit transaction
 print 'Agreement added successfully'
 end try
 begin catch
 if @@trancount > 0
 rollback transaction
 print 'Error: ' + error_message()
 end catch
end
Page 4
Procedure 5 : sp_AddPayment
create or alter procedure sp_AddPayment
 @agreement_id int,
 @user_id int,
 @pay_date date,
 @rent_month date,
 @amount decimal(12,2),
 @method varchar(30),
 @remarks varchar(200)
as
begin
 begin try
 if not exists (select * from rental_agreement where agreement_id = @agreement_id)
 begin
 print 'Agreement does not exist'
 return
 end
 if not exists (select * from users where user_id = @user_id)
 begin
 print 'User does not exist'
 return
 end
 if not exists (select * from rental_agreement where agreement_id = @agreement_id and status = 'Active')
 begin
 print 'Agreement is not active'
 return
 end
 if @amount <= 0
 begin
 print 'Amount must be greater than 0'
 return
 end
 if @method not in ('Cash', 'Cheque', 'Bank Transfer', 'Online Transfer')
 begin
 print 'Invalid payment method'
 return
 end
 if exists (select * from payment where agreement_id = @agreement_id and rent_month = @rent_month)
 begin
 print 'Rent for this month is already paid'
 return
 end
 insert into payment (agreement_id, user_id, pay_date, rent_month, amount, method, remarks)
 values (@agreement_id, @user_id, @pay_date, @rent_month, @amount, @method, @remarks)
 print 'Payment added successfully'
 end try
 begin catch
 print 'Error: ' + error_message()
 end catch
end
Page 5
Procedure 6 : sp_UpdateOwnerPhone
create or alter procedure sp_UpdateOwnerPhone
 @owner_id int,
 @phone varchar(20)
as
begin
 begin try
 if not exists (select * from owner where owner_id = @owner_id)
 begin
 print 'Owner does not exist'
 return
 end
 update owner
 set phone = @phone
 where owner_id = @owner_id
 print 'Phone number updated'
 end try
 begin catch
 print 'Error: ' + error_message()
 end catch
end
Procedure 7 : sp_UpdatePropertyRent
create or alter procedure sp_UpdatePropertyRent
 @property_id int,
 @new_rent decimal(12,2)
as
begin
 begin try
 if not exists (select * from property where property_id = @property_id)
 begin
 print 'Property does not exist'
 return
 end
 if @new_rent <= 0
 begin
 print 'Rent must be greater than 0'
 return
 end
 update property
 set listed_rent = @new_rent
 where property_id = @property_id
 print 'Rent updated'
 end try
 begin catch
 print 'Error: ' + error_message()
 end catch
end
Page 6
Procedure 8 : sp_TerminateAgreement
create or alter procedure sp_TerminateAgreement
 @agreement_id int
as
begin
 begin try
 declare @property_id int
 if not exists (select * from rental_agreement where agreement_id = @agreement_id)
 begin
 print 'Agreement does not exist'
 return
 end
 if not exists (select * from rental_agreement where agreement_id = @agreement_id and status = 'Active')
 begin
 print 'Agreement is not active'
 return
 end
 select @property_id = property_id
 from rental_agreement
 where agreement_id = @agreement_id
 begin transaction
 update rental_agreement
 set status = 'Terminated'
 where agreement_id = @agreement_id
 update property
 set status = 'Available'
 where property_id = @property_id
 commit transaction
 print 'Agreement terminated'
 end try
 begin catch
 if @@trancount > 0
 rollback transaction
 print 'Error: ' + error_message()
 end catch
end
Procedure 9 : sp_DeletePayment
create or alter procedure sp_DeletePayment
 @payment_id int
as
begin
 begin try
 if not exists (select * from payment where payment_id = @payment_id)
 begin
 print 'Payment does not exist'
 return
 end
 delete from payment
 where payment_id = @payment_id
 print 'Payment deleted'
 end try
 begin catch
 print 'Error: ' + error_message()
 end catch
end
Page 7
Procedure 10 : sp_DeleteTenant
create or alter procedure sp_DeleteTenant
 @tenant_id int
as
begin
 begin try
 if not exists (select * from tenant where tenant_id = @tenant_id)
 begin
 print 'Tenant does not exist'
 return
 end
 if exists (select * from rental_agreement where tenant_id = @tenant_id)
 begin
 print 'Tenant has agreements, cannot delete'
 return
 end
 delete from tenant
 where tenant_id = @tenant_id
 print 'Tenant deleted'
 end try
 begin catch
 print 'Error: ' + error_message()
 end catch
end
Procedure 11 : sp_GetTenantPayments
create or alter procedure sp_GetTenantPayments
 @tenant_id int
as
begin
 if not exists (select * from tenant where tenant_id = @tenant_id)
 begin
 print 'Tenant does not exist'
 return
 end
 select pay.payment_id,
 p.title,
 pay.rent_month,
 pay.pay_date,
 pay.amount,
 pay.method
 from payment pay
 join rental_agreement ra on pay.agreement_id = ra.agreement_id
 join property p on ra.property_id = p.property_id
 where ra.tenant_id = @tenant_id
end
Page 8
Procedure 12 : sp_GetPropertiesByCity
create or alter procedure sp_GetPropertiesByCity
 @city varchar(50)
as
begin
 if not exists (select * from property where city = @city)
 begin
 print 'No property found in this city'
 return
 end
 select p.property_id,
 p.title,
 p.type,
 p.address,
 p.listed_rent,
 p.status,
 o.name as owner_name
 from property p
 join owner o on p.owner_id = o.owner_id
 where p.city = @city
end
Procedure 13 : sp_GetAgreementDetails
create or alter procedure sp_GetAgreementDetails
 @agreement_id int
as
begin
 if not exists (select * from rental_agreement where agreement_id = @agreement_id)
 begin
 print 'Agreement does not exist'
 return
 end
 select ra.agreement_id,
 t.name as tenant_name,
 p.title as property_title,
 o.name as owner_name,
 ra.start_date,
 ra.end_date,
 ra.agreed_rent,
 ra.deposit,
 ra.status
 from rental_agreement ra
 join tenant t on ra.tenant_id = t.tenant_id
 join property p on ra.property_id = p.property_id
 join owner o on p.owner_id = o.owner_id
 where ra.agreement_id = @agreement_id
end

-------TRIGGERS---------

CREATE OR ALTER TRIGGER PropertyValidate
ON dbo.Property
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
 
    IF EXISTS
    (
        SELECT 1
        FROM inserted
        WHERE listed_rent IS NULL OR listed_rent <= 0
    )
    BEGIN
        RAISERROR('Listed rent must be greater than zero.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

INSERT INTO dbo.Property
(owner_id, title, type, address, city, listed_rent, status)
VALUES
(1, 'Trigger Test House', 'House', 'Street 10', 'Rawalpindi', 50000, 'Available');
 

INSERT INTO dbo.Property
(owner_id, title, type, address, city, listed_rent, status)
VALUES
(1, 'Invalid Rent House', 'House', 'Street 11', 'Rawalpindi', 0, 'Available');

CREATE OR ALTER TRIGGER trg_Agreement
ON dbo.Rental_Agreement
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
 
    
    IF EXISTS
    (
        SELECT 1
        FROM inserted i
        INNER JOIN dbo.Property p
            ON p.property_id = i.property_id
        WHERE p.status <> 'Available'
           OR p.status IS NULL
    )
    BEGIN
        RAISERROR('Property is not available for rent.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;
 
   
    IF EXISTS
    (
        SELECT i.property_id
        FROM inserted i
        INNER JOIN dbo.Rental_Agreement ra
            ON ra.property_id = i.property_id
           AND ra.status = 'Active'
        GROUP BY i.property_id
        HAVING COUNT(*) > 1
    )
    BEGIN
        RAISERROR('This property already has an active rental agreement.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;
 
    
    UPDATE p
    SET p.status = 'Rented'
    FROM dbo.Property p
    INNER JOIN inserted i
        ON i.property_id = p.property_id
    WHERE i.status = 'Active';
END;
GO

SELECT property_id, title, status
FROM dbo.Property
WHERE status = 'Available';
 

INSERT INTO dbo.Rental_Agreement
(property_id, tenant_id, start_date, end_date, agreed_rent, deposit, status)
VALUES
(16, 16, '2027-01-01', '2027-12-31', 40000, 80000, 'Active');
 

SELECT property_id, title, status
FROM dbo.Property
WHERE property_id = 16;

CREATE OR ALTER TRIGGER trg_Agreement_AfterUpdate
ON dbo.Rental_Agreement
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
 
    UPDATE p
    SET p.status = 'Available'
    FROM dbo.Property p
    INNER JOIN
    (
        SELECT DISTINCT i.property_id
        FROM inserted i
        INNER JOIN deleted d
            ON d.agreement_id = i.agreement_id
        WHERE d.status = 'Active'
          AND i.status IN ('Terminated', 'Expired')
    ) changed
        ON changed.property_id = p.property_id
    WHERE NOT EXISTS
    (
        SELECT 1
        FROM dbo.Rental_Agreement ra
        WHERE ra.property_id = p.property_id
          AND ra.status = 'Active'
    );
END;
GO

SELECT agreement_id, property_id, status
FROM dbo.Rental_Agreement
WHERE status = 'Active';
 

UPDATE dbo.Rental_Agreement
SET status = 'Terminated'
WHERE agreement_id = 1;
 

SELECT p.property_id, p.title, p.status
FROM dbo.Property p
INNER JOIN dbo.Rental_Agreement ra
    ON ra.property_id = p.property_id
WHERE ra.agreement_id = 1;

CREATE OR ALTER TRIGGER trg_Payment_ValidateInsert
ON dbo.Payment
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
 
    IF EXISTS
    (
        SELECT 1
        FROM inserted
        WHERE amount IS NULL OR amount <= 0
    )
    BEGIN
        RAISERROR('Payment amount must be greater than zero.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;
 
    IF EXISTS
    (
        SELECT 1
        FROM inserted
        WHERE method IS NULL
           OR method NOT IN ('Cash', 'Cheque', 'Bank Transfer', 'Online Transfer')
    )
    BEGIN
        RAISERROR('Invalid payment method.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;
 
    IF EXISTS
    (
        SELECT 1
        FROM inserted i
        INNER JOIN dbo.Rental_Agreement ra
            ON ra.agreement_id = i.agreement_id
        WHERE ra.status <> 'Active'
           OR ra.status IS NULL
    )
    BEGIN
        RAISERROR('Payment can only be added for an active agreement.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;
 
    -- Detect duplicate agreement/rent_month pairs in the inserted rows.
    IF EXISTS
    (
        SELECT agreement_id, rent_month
        FROM inserted
        GROUP BY agreement_id, rent_month
        HAVING COUNT(*) > 1
    )
    BEGIN
        RAISERROR('Rent for this month is already included in this insert.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;
 
   
    IF EXISTS
    (
        SELECT 1
        FROM inserted i
        INNER JOIN dbo.Payment p
            ON p.agreement_id = i.agreement_id
           AND p.rent_month = i.rent_month
           AND p.payment_id <> i.payment_id
    )
    BEGIN
        RAISERROR('Rent for this month has already been paid.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;
END;
GO


IF OBJECT_ID('dbo.Payment_Delete_Audit', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Payment_Delete_Audit
    (
        audit_id INT IDENTITY(1,1) PRIMARY KEY,
        payment_id INT,
        agreement_id INT,
        user_id INT,
        pay_date DATE,
        rent_month DATE,
        amount DECIMAL(10,2),
        method VARCHAR(20),
        remarks VARCHAR(255),
        deleted_at DATETIME2 NOT NULL DEFAULT SYSDATETIME()
    );
END;
GO


INSERT INTO dbo.Payment
(agreement_id, user_id, pay_date, rent_month, amount, method, remarks)
VALUES
(1, 3, GETDATE(), '2026-08-01', 45000, 'Cash', 'Trigger test payment');
 

INSERT INTO dbo.Payment
(agreement_id, user_id, pay_date, rent_month, amount, method, remarks)
VALUES
(1, 3, GETDATE(), '2026-09-01', -1000, 'Cash', 'Invalid amount');
 

INSERT INTO dbo.Payment
(agreement_id, user_id, pay_date, rent_month, amount, method, remarks)
VALUES
(1, 3, GETDATE(), '2026-10-01', 45000, 'Bitcoin', 'Invalid method');
 
CREATE OR ALTER TRIGGER trg_Payment_AfterDelete
ON dbo.Payment
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;
 
    INSERT INTO dbo.Payment_Delete_Audit
    (payment_id, agreement_id, user_id, pay_date,
     rent_month, amount, method, remarks)
    SELECT payment_id, agreement_id, user_id, pay_date,
           rent_month, amount, method, remarks
    FROM deleted;
END;
GO

SELECT TOP (1) *
FROM dbo.Payment
ORDER BY payment_id DESC;
 

DELETE FROM dbo.Payment
WHERE payment_id = 1;
 

SELECT *
FROM dbo.Payment_Delete_Audit
ORDER BY audit_id DESC;

CREATE OR ALTER TRIGGER trg_Agreement_PreventRentChange
ON dbo.Rental_Agreement
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
 
    IF EXISTS
    (
        SELECT 1
        FROM inserted i
        INNER JOIN deleted d
            ON d.agreement_id = i.agreement_id
        INNER JOIN dbo.Payment pay
            ON pay.agreement_id = i.agreement_id
        WHERE i.agreed_rent <> d.agreed_rent
           OR (i.agreed_rent IS NULL AND d.agreed_rent IS NOT NULL)
           OR (i.agreed_rent IS NOT NULL AND d.agreed_rent IS NULL)
    )
    BEGIN
        RAISERROR('Agreed rent cannot be changed after payments have been recorded.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;
END;
GO

SELECT ra.agreement_id, ra.agreed_rent
FROM dbo.Rental_Agreement ra
WHERE EXISTS
(
    SELECT 1
    FROM dbo.Payment pay
    WHERE pay.agreement_id = ra.agreement_id
);
 

UPDATE dbo.Rental_Agreement
SET agreed_rent = agreed_rent + 1000
WHERE agreement_id = 1;

CREATE OR ALTER TRIGGER trg_Tenant_PreventDelete
ON dbo.Tenant
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;
 
    IF EXISTS
    (
        SELECT 1
        FROM deleted d
        INNER JOIN dbo.Rental_Agreement ra
            ON ra.tenant_id = d.tenant_id
    )
    BEGIN
        RAISERROR('Tenant has rental agreements and cannot be deleted.', 16, 1);
        RETURN;
    END;
 
    DELETE t
    FROM dbo.Tenant t
    INNER JOIN deleted d
        ON d.tenant_id = t.tenant_id;
END;
GO

DELETE FROM dbo.Tenant
WHERE tenant_id = 1;
 

SELECT t.tenant_id, t.name
FROM dbo.Tenant t
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.Rental_Agreement ra
    WHERE ra.tenant_id = t.tenant_id
);