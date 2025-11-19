-- 1.1: Overview of Products

SELECT product.ProductID, 
	product.Name, 
	product.ProductNumber, 
	product.Size, 
	product.Color, 
	product.ProductSubcategoryID, 
	product_subcategory.Name AS SubCategory	

FROM `adwentureworks_db.product` AS product	

JOIN `adwentureworks_db.productsubcategory` AS product_subcategory		
ON product.ProductSubcategoryID = product_subcategory.ProductSubcategoryID

WHERE product_subcategory.Name IS NOT NULL

ORDER BY product_subcategory.Name;					

-- 1.2: Products ordered by their category 

SELECT product.ProductID, 
	product.Name, 
	product.ProductNumber, 
	product.Size, 
	product.Color, 
	product.ProductSubcategoryID, 
	product_subcategory.Name AS SubCategory, 
	product_category.Name AS Category

FROM `adwentureworks_db.product` AS product	

JOIN `adwentureworks_db.productsubcategory` AS product_subcategory		
ON product.ProductSubcategoryID = product_subcategory.ProductSubcategoryID

JOIN `adwentureworks_db.productcategory` AS product_category			
ON product_subcategory.ProductCategoryID = product_category.ProductCategoryID

WHERE product_subcategory.Name IS NOT NULL

ORDER BY product_category.Name;							

-- 1.3: Products whose category is Bikes and are currently selling but have prices above 2000 ordered from the most expensive to the least expensive

SELECT product.ProductID, 
	product.Name, 
	product.ProductNumber, 
	product.Size, product.Color, 
	product.ProductSubcategoryID, 
	product_subcategory.Name AS SubCategory, 
	product_category.Name AS Category

FROM `adwentureworks_db.product` AS product		

JOIN `adwentureworks_db.productsubcategory` AS product_subcategory		
ON product.ProductSubcategoryID = product_subcategory.ProductSubcategoryID

JOIN `adwentureworks_db.productcategory` AS product_category	
ON product_subcategory.ProductCategoryID = product_category.ProductCategoryID	

WHERE product_subcategory.Name IS NOT NULL AND product_category.Name = "Bikes" AND product.ListPrice > 2000 AND product.SellEndDate IS NULL

ORDER BY product.ListPrice DESC;
								
-- 2.1: Aggregating the location id, unique work orders, unique product id and sum of actual cost from the workorderouting table

SELECT LocationID, 
	COUNT(DISTINCT WorkOrderID) AS No_of_WorkOrders, 
	COUNT(DISTINCT ProductID) AS No_of_Unique_Product, 
	SUM(ActualCost) AS ActualCost

FROM `adwentureworks_db.workorderrouting`

WHERE ActualStartDate BETWEEN '2004-01-01' AND '2004-01-31'	

GROUP BY LocationID

ORDER BY ActualCost DESC;
									
-- 2.2: Aggregating the location with the unique number of orders and product with the average days between the start date and end date

SELECT work_order_routing.LocationID, 
	location.Name AS Location, 
	COUNT(DISTINCT work_order_routing.WorkOrderID) AS No_of_WorkOrders, 
	COUNT(DISTINCT work_order_routing.ProductID) AS No_of_Unique_Product, 
	SUM(work_order_routing.ActualCost) AS ActualCost, 
	AVG(date_diff(work_order_routing.ActualEndDate, work_order_routing.ActualStartDate, DAY)) AS Avg_date_diff

FROM `adwentureworks_db.workorderrouting` AS work_order_routing

JOIN `adwentureworks_db.location` AS location															
ON work_order_routing.LocationID = location.LocationID		

WHERE ActualStartDate BETWEEN '2004-01-01' AND '2004-01-31'	

GROUP BY work_order_routing.LocationID, Location

ORDER BY ActualCost DESC;
																

-- 2.3: Selecting the work order ID with actual cost of more than 300 that happened in January 2004.
						
SELECT WorkOrderID, 
	SUM(ActualCost) AS Actual_Cost		

FROM `adwentureworks_db.workorderrouting`		

WHERE ActualStartDate BETWEEN '2004-01-01' AND '2004-01-31'

GROUP BY WorkOrderID	

HAVING SUM(ActualCost) > 300;					

-- 3.1: Query Validation

SELECT 
  sales_detail.SalesOrderId,
  sales_detail.OrderQty,
  sales_detail.UnitPrice,
  sales_detail.LineTotal,
  sales_detail.ProductId,
  sales_detail.SpecialOfferID,
  spec_offer_product.ModifiedDate,
  spec_offer.Category,
  spec_offer.Description

FROM `tc-da-1.adwentureworks_db.salesorderdetail` AS sales_detail

LEFT JOIN `tc-da-1.adwentureworks_db.specialofferproduct` AS spec_offer_product
  ON sales_detail.productId = spec_offer_product.ProductID AND sales_detail.SpecialOfferID = spec_offer_product.SpecialOfferID

LEFT JOIN `tc-da-1.adwentureworks_db.specialoffer` AS spec_offer
  ON sales_detail.SpecialOfferID = spec_offer.SpecialOfferID

GROUP BY ALL

ORDER BY LineTotal DESC;

-- 3.2: Query Validation

SELECT vendor.VendorId AS Id,
  vendor_contact.ContactId,
  vendor_contact.ContactTypeId,
  vendor.Name,
  vendor.CreditRating,
  vendor.ActiveFlag,
  vendor_address.AddressId,
  address.City

FROM tc-da-1.adwentureworks_db.vendor AS vendor

LEFT JOIN tc-da-1.adwentureworks_db.vendorcontact AS vendor_contact
  ON vendor.VendorId = vendor_contact.VendorId

LEFT JOIN tc-da-1.adwentureworks_db.vendoraddress AS vendor_address
  ON vendor.VendorId = vendor_address.VendorId
	
LEFT JOIN tc-da-1.adwentureworks_db.address AS address
  ON vendor_address.AddressId = address.AddressId;