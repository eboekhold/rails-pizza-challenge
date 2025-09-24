# README

Basic single page static web app.

### Ruby version

`3.4.6`

### System dependencies

- Ruby
- Postgresql

### Setup

```
bundle install
```

### Configuration

- Modify `data/config.yml` to add/modify pricing of pizzas & toppings, or add/adjust size modifiers.
- Modify `data/orders.json` to add/modify the orders in the application.

### Database creation and initialization

```
bin/rails db:setup
```

Or, if a previous version of the database already exists:

```
bin/rails db:migrate
```

If things go wrong and you don't care to preserve the data, feel free to:

```
bin/rails db:drop
bin/rails db:setup
```

to reset to default.

### How to run the test suite

All tests:
```
bin/rails test:all
```

Just model & controller tests:
```
bin/rails test
```

Just system tests:
```
bin/rail test:system
```

### How to run the server

```
bin/rails s
```
