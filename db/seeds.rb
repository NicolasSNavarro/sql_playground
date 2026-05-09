puts "🌱 Seeding educational database..."

Person.delete_all
[
  { name: "Paul",      surname: "Mochkovitch", birth_date: "1990-08-13", number_of_children: 0, time_for_each_child: nil   },
  { name: "Charlotte", surname: "Dupuis",      birth_date: "1986-11-05", number_of_children: 2, time_for_each_child: 50.0  },
  { name: "Clara",     surname: "Milaux",      birth_date: "1993-03-22", number_of_children: 3, time_for_each_child: 33.3  },
  { name: "Louis",     surname: "Le Beau",     birth_date: "1978-07-14", number_of_children: 1, time_for_each_child: 100.0 },
  { name: "Thomas",    surname: "Dubiel",      birth_date: "1995-12-01", number_of_children: 5, time_for_each_child: 20.0  },
  { name: "David",     surname: "Martin",      birth_date: "2001-05-30", number_of_children: 0, time_for_each_child: nil   },
].each { |attrs| Person.create!(attrs) }

Customer.delete_all
[
  { customer_id: "cdupuis", name: "Charlotte", surname: "Dupuis",  country: "France"  },
  { customer_id: "cmilaux", name: "Clara",     surname: "Milaux",  country: "Italy"   },
  { customer_id: "chamous", name: "Corine",    surname: "Hamous",  country: "Belgium" },
  { customer_id: "llebeau", name: "Louis",     surname: "Le Beau", country: "France"  },
  { customer_id: "tdubiel", name: "Thomas",    surname: "Dubiel",  country: "Germany" },
].each { |attrs| Customer.create!(attrs) }

Product.delete_all
[
  { name: "apple",      price: 0.50 },
  { name: "pear",       price: 1.50 },
  { name: "banana",     price: 1.00 },
  { name: "tomato",     price: 0.50 },
  { name: "strawberry", price: 0.10 },
].each { |attrs| Product.create!(attrs) }

Order.delete_all
[
  { customer_id: "cmilaux", product_id: 1, quantity: 2, spend: 1.00,  buyer: "Clara",     order_date: "2020-06-03" },
  { customer_id: "tdubiel", product_id: 3, quantity: 3, spend: 3.00,  buyer: "Thomas",    order_date: "2020-06-03" },
  { customer_id: "cdupuis", product_id: 4, quantity: 1, spend: 0.50,  buyer: "Charlotte", order_date: "2020-06-15" },
  { customer_id: "llebeau", product_id: 2, quantity: 1, spend: 1.50,  buyer: "Louis",     order_date: "2020-06-18" },
  { customer_id: "cmilaux", product_id: 1, quantity: 5, spend: 2.50,  buyer: "Clara",     order_date: "2020-06-20" },
  { customer_id: "cdupuis", product_id: 3, quantity: 3, spend: 3.00,  buyer: "Charlotte", order_date: "2020-06-20" },
  { customer_id: "tdubiel", product_id: 4, quantity: 1, spend: 0.50,  buyer: "Thomas",    order_date: "2020-06-22" },
  { customer_id: "cmilaux", product_id: 3, quantity: 4, spend: 4.00,  buyer: "Clara",     order_date: "2020-06-24" },
  { customer_id: "llebeau", product_id: 1, quantity: 2, spend: 1.00,  buyer: "Louis",     order_date: "2020-06-25" },
  { customer_id: nil,       product_id: nil, quantity: 1, spend: nil, buyer: nil,         order_date: nil          },
].each { |attrs| Order.create!(attrs) }

CircleStock.delete_all
[
  { model: "Model A1", model_type: "Electric", stock_value: 1200.0 },
  { model: "Model A2", model_type: "Electric", stock_value: 850.0  },
  { model: "Model B1", model_type: "Hybrid",   stock_value: 950.0  },
  { model: "Model B2", model_type: "Hybrid",   stock_value: 760.0  },
  { model: "Model C1", model_type: "Gasoline", stock_value: 430.0  },
  { model: "Model C2", model_type: "Gasoline", stock_value: 310.0  },
  { model: "Model D1", model_type: "Electric", stock_value: 670.0  },
].each { |attrs| CircleStock.create!(attrs) }

puts "✅ Seeding complete!"
