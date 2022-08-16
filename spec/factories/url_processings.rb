FactoryBot.define do
  factory :url_processing do
    input_url { 'http://www.example.com/' }
  end

  trait :processed do
    status { 'success' }
    og_image_url { 'http://www.example.com/image.png' }
  end
end
