
select Products.ProductNumber, Products.ProductName, InvoiceDetails.LineTotal, InvoiceDetails.OrderQty, InvoiceDetails.UnitPrice
from InvoiceDetails
inner join Products on InvoiceDetails.ProductNumber = Products.ProductNumber
where InvoiceDetails.InvoiceID = 3;