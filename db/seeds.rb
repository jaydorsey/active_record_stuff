# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

supplier1 = Supplier.create!(name: 'Acme')
supplier1.create_account!(account_number: '123ABC')
supplier1.products.create(name: 'Widget')
supplier1.products.create(name: 'Foo')
supplier1.products.create(name: 'Bar')

supplier2 = Supplier.create!(name: 'Smith')
supplier2.create_account!(account_number: 'ABC123')
supplier2.products.create(name: 'Widget')
supplier2.products.create(name: 'Foo')
supplier2.products.create(name: 'Bar')

supplier3 = Supplier.create!(name: 'Jones')
supplier3.create_account!(account_number: 'JONES123')
supplier3.products.create(name: 'Blargh')
supplier3.products.create(name: 'Arf')
supplier3.products.create(name: 'Meow')

# This is a "hanging" account, not linked to any supplier.
Account.create!(account_number: 'DELETED123', supplier_id: nil)
