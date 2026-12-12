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

1.2 Testing Queries for Functions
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