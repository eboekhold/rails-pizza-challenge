# README

Simple pizza order tracker. Allows you to view a list of pizza orders and remove individual orders from view by clicking their "Complete" button.

## System dependencies

- Ruby
- Postgresql

## Setup

```
bundle install
```

## Configuration

- Modify `data/config.yml` to add/modify pricing of pizzas & toppings, or add/adjust size modifiers.
  - This is also where you can add discounts and promotion codes.
- Modify `data/orders.json` to add/modify the orders in the application.

You will have to re-seed the database to see your changes in the application with `bin/rails db:reset`

## Database creation and initialization

```
bin/rails db:setup
```

Or, if a previous version of the database already exists and the seeds haven't changed:

```
bin/rails db:migrate
```

---

If things go wrong and you don't care to preserve the data, feel free to:

```
bin/rails db:drop
bin/rails db:setup

# or

bin/rails db:reset
```

to reset to default.

## How to run the test suite

```
rspec
```

## How to run the server

```
bin/rails s
```
