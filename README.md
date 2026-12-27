# TechStore Database

A small MySQL database for an electronics shop: customers, products, orders and the items in each order.

```mermaid
erDiagram
    Customers ||--o{ Orders : places
    Orders ||--o{ OrderDetails : contains
    Products ||--o{ OrderDetails : "appears in"
```

## Design notes

- `OrderDetails` links orders and products, so one order can hold many products.
- Each order line stores the price paid, so later price changes do not rewrite old orders.
- Deleting an order removes its lines automatically through `ON DELETE CASCADE`.

## Known limitations

- Placing an order does not reduce `StockQuantity`.
- Deleting a product also deletes its past order lines. A real shop would mark it as discontinued instead.

## Run it

```bash
mysql -u root -p < schema.sql
mysql -u root -p < sample_data.sql
mysql -u root -p --table < operations.sql
```
