SELECT
    MAX(TotalAmount) AS Highest_OrderAmount,
    MIN(TotalAmount) AS Lowest_OrderAmount,
    AVG(TotalAmount) AS Average_OrderAmount
FROM Orders;