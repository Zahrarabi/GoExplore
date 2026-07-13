SELECT ds.Retailer_code, Date, Retailer_name, Type AS Retailer_Type, Country, Product_type, Unit_cost, (Quantity * Unit_sale_price) AS total_revenue, (Quantity * Unit_sale_price) - (Quantity * Unit_cost) As Profit
FROM `GoExplore.daily-sales` ds
LEFT JOIN `GoExplore.Retailer` r
  ON ds.Retailer_code = r.Retailer_code
LEFT JOIN `GoExplore.Products` p
  ON ds.Product_number = p.Product_number;
