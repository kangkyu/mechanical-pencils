# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Brands (using Maker model)
feastables = Maker.find_or_create_by(title: "Feastables", origin: "USA", homepage: "https://feastables.com")
teddy_fresh = Maker.find_or_create_by(title: "Teddy Fresh", origin: "USA", homepage: "https://teddyfresh.com")
prime = Maker.find_or_create_by(title: "Prime Hydration", origin: "USA", homepage: "https://drinkprime.com")
chamberlain_coffee = Maker.find_or_create_by(title: "Chamberlain Coffee", origin: "USA", homepage: "https://chamberlaincoffee.com")
tsuki = Maker.find_or_create_by(title: "Tsuki", origin: "USA", homepage: "https://tsuki-co.com")
cloak = Maker.find_or_create_by(title: "Cloak", origin: "USA", homepage: "https://cloakbrand.com")
maverick = Maker.find_or_create_by(title: "Maverick", origin: "USA", homepage: "https://maverickclothing.com")
apres = Maker.find_or_create_by(title: "Apres Bev", origin: "USA", homepage: "https://apresbev.com")
og_merch = Maker.find_or_create_by(title: "Official Merch Co", origin: "USA")
youngla = Maker.find_or_create_by(title: "YoungLA", origin: "USA", homepage: "https://youngla.com")

items = Item.create!([
  { title: "Feastables Chocolate Bar", maker_id: feastables.id,
    data: { category: "Food & Drink", size: "One Size", limited_edition: "No", amazon_url: "https://feastables.com/products/chocolate-bar" } },
  { title: "Feastables Gummy Bears", maker_id: feastables.id,
    data: { category: "Food & Drink", limited_edition: "No", amazon_url: "https://feastables.com/products/gummy-bears" } },
  { title: "MrBeast Logo Hoodie", maker_id: og_merch.id,
    data: { category: "Apparel", size: "M", color: "Black", limited_edition: "No", amazon_url: "https://shopmrbeast.com" } },
  { title: "MrBeast Logo Tee", maker_id: og_merch.id,
    data: { category: "Apparel", size: "L", color: "White", limited_edition: "No" } },
  { title: "MrBeast 100M Sub Jacket", maker_id: og_merch.id,
    data: { category: "Apparel", size: "L", color: "Purple", limited_edition: "Yes" } },
  { title: "Prime Hydration Bottle - Ice Pop", maker_id: prime.id,
    data: { category: "Food & Drink", limited_edition: "No", amazon_url: "https://drinkprime.com" } },
  { title: "Prime Hydration Bottle - Meta Moon", maker_id: prime.id,
    data: { category: "Food & Drink", limited_edition: "No" } },
  { title: "Prime Energy Can", maker_id: prime.id,
    data: { category: "Food & Drink", limited_edition: "No" } },
  { title: "Maverick Logo Hoodie", maker_id: maverick.id,
    data: { category: "Apparel", size: "XL", color: "Red", limited_edition: "No" } },
  { title: "Chamberlain Coffee Early Bird Blend", maker_id: chamberlain_coffee.id,
    data: { category: "Food & Drink", limited_edition: "No", amazon_url: "https://chamberlaincoffee.com" } },
  { title: "Chamberlain Coffee Matcha Kit", maker_id: chamberlain_coffee.id,
    data: { category: "Food & Drink", limited_edition: "Yes" } },
  { title: "Chamberlain Coffee Mug", maker_id: chamberlain_coffee.id,
    data: { category: "Home & Living", color: "Cream", limited_edition: "No" } },
  { title: "Teddy Fresh Color Block Hoodie", maker_id: teddy_fresh.id,
    data: { category: "Apparel", size: "L", color: "Multi", limited_edition: "No", amazon_url: "https://teddyfresh.com" } },
  { title: "Teddy Fresh Patchwork Pants", maker_id: teddy_fresh.id,
    data: { category: "Apparel", size: "M", limited_edition: "No" } },
  { title: "Teddy Fresh Care Bear Collab Tee", maker_id: teddy_fresh.id,
    data: { category: "Apparel", size: "S", limited_edition: "Yes" } },
  { title: "Cloak Midnight Hoodie", maker_id: cloak.id,
    data: { category: "Apparel", size: "L", color: "Black", limited_edition: "No", amazon_url: "https://cloakbrand.com" } },
  { title: "Cloak Stealth Joggers", maker_id: cloak.id,
    data: { category: "Apparel", size: "M", color: "Gray", limited_edition: "No" } },
  { title: "Tsuki Dreamy Planner", maker_id: tsuki.id,
    data: { category: "Accessories", limited_edition: "Yes" } },
  { title: "YoungLA Raw Gear Tee", maker_id: youngla.id,
    data: { category: "Apparel", size: "M", color: "White", limited_edition: "No", amazon_url: "https://youngla.com" } },
  { title: "Apres Bev Sparkling Water Pack", maker_id: apres.id,
    data: { category: "Food & Drink", limited_edition: "No" } }
])

user = User.create!(email: "kangkyu@example.com", password: "1234")
o = Ownership.find_or_create_by(user: user, item: Item.first)

User.create!(email: "admin@lininglink.com", password: "1234abcd")

u = User.create!(email: "jimmy@example.com", password: "1234abcd")
u.items.push items.first(10)

ig = ItemGroup.create(title: "MrBeast Empire")
ig.items.push Item.where(maker_id: [feastables.id, og_merch.id])

ItemGroup.create(title: "Best Food & Drink Merch")
