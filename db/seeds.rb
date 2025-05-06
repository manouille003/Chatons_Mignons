# db/seeds.rb
require "open-uri"

3.times do |i|
  photo = Photo.create!(
    title: "Photo #{i + 1}",
    description: "Chaton mignon #{i + 1}",
    price: (i + 1) * 5
  )
  file = URI.open("https://picsum.photos/400/300?random=#{i}")
  photo.image.attach(io: file, filename: "photo#{i + 1}.jpg")
end
