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

1.2 Testing Queries for Procedures
exec sp_AddOwner 'Test Owner', '0300-1111111', 'test.owner@gmail.com', '11111-1111111-1', 'Test Address, Lahore'
exec sp_AddOwner 'Test Owner', '0300-1111111', 'test.owner@gmail.com', '11111-1111111-1', 'Test Address, Lahore'
exec sp_AddTenant 'Test Tenant', '0311-2222222', 'test.tenant@gmail.com', '22222-2222222-2', 'Test Address, Karachi'
exec sp_AddTenant '', '0311-2222222', 'abc@gmail.com', '88888-8888888-8', 'Test Address'
declare @oid int
declare @pid int
declare @tid int
declare @aid int
declare @payid int
select @oid = max(owner_id) from owner
exec sp_AddProperty @oid, 'Test House', 'House', 'Street 5', 'Lahore', 70000
exec sp_AddProperty 9999, 'Test House', 'House', 'Street 5', 'Lahore', 70000
select @pid = max(property_id) from property
select @tid = max(tenant_id) from tenant
exec sp_AddAgreement @pid, @tid, '2027-10-01', '2026-09-30', 70000, 140000
exec sp_AddAgreement @pid, @tid, '2026-10-01', '2027-09-30', 70000, 140000
exec sp_AddAgreement @pid, @tid, '2026-10-01', '2027-09-30', 70000, 140000
select @aid = max(agreement_id) from rental_agreement
exec sp_AddPayment @aid, 3, '2026-10-05', '2026-10-01', 70000, 'Cash', 'October 2026 rent'
exec sp_AddPayment @aid, 3, '2026-10-05', '2026-10-01', 70000, 'Cash', 'October 2026 rent'
exec sp_AddPayment @aid, 3, '2026-10-05', '2026-11-01', 70000, 'Bitcoin', 'Test'
exec sp_UpdateOwnerPhone 1, '0300-9999999'
exec sp_UpdatePropertyRent 1, -100
exec sp_GetTenantPayments 1
exec sp_GetPropertiesByCity 'Paris'
exec sp_GetAgreementDetails 1
exec sp_TerminateAgreement @aid
exec sp_TerminateAgreement @aid
select @payid = max(payment_id) from payment
exec sp_DeletePayment @payid
exec sp_DeletePayment 9999
exec sp_DeleteTenant 1