CREATE STREAMING TABLE Customer_DTL AS
SELECT customer_id AS custid FROM STREAM(telco_billing_silver.core.customer)