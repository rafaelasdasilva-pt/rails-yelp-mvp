# Limpar o banco de dados para evitar duplicados
puts "Cleaning database..."
Restaurant.destroy_all

# Definir as categorias (iguais às do modelo Restaurant)
categories = ["chinese", "italian", "japanese", "french", "belgian"]

# Criar as instâncias de restaurant
puts "Creating restaurants..."
5.times do |i|
  restaurant = Restaurant.create!(
    name: "Restaurante #{i + 1}",
    address: "#{rand(1..100)} Rua de Lisboa, Portugal",
    phone_number: "210 000 00#{i}",
    category: categories.sample # Escolhe uma categoria aleatória da lista
  )
  puts "Finished! Created #{Restaurant.count} restaurants."
end
