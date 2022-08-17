source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '3.0.2'

gem 'bootstrap', '~> 5.2.0' # Frontend toolkit
gem 'nokogiri', '~> 1.13.8' # HTML/XML parser
gem 'rubocop', '~> 1.35', require: false # Linter & formatter
gem 'rubocop-rails', '~> 2.15.2', require: false # Rails specific Rubocop
gem 'sidekiq', '~> 6.5.4' # Background job processing

gem 'bootsnap', require: false # Reduces boot times through caching; required in config/boot.rb
gem 'importmap-rails' # Use JavaScript with ESM import maps [https://github.com/rails/importmap-rails]
gem 'jbuilder' # Build JSON APIs with ease [https://github.com/rails/jbuilder]
gem 'pg', '~> 1.1' # Use postgresql as the database for Active Record
gem 'puma', '~> 5.0' # Use the Puma web server [https://github.com/puma/puma]
gem 'rails', '~> 7.0.3', '>= 7.0.3.1' # Latest Rails
gem 'redis', '~> 4.0' # Use Redis adapter to run Action Cable in production
gem 'sprockets-rails' # The original asset pipeline for Rails [https://github.com/rails/sprockets-rails]
gem 'stimulus-rails' # Hotwire's modest JavaScript framework [https://stimulus.hotwired.dev]
gem 'turbo-rails' # Hotwire's SPA-like page accelerator [https://turbo.hotwired.dev]
gem 'tzinfo-data', platforms: %i[mingw mswin x64_mingw jruby] # Windows does not include zoneinfo files, so bundle the tzinfo-data gem

group :development, :test do
  gem 'debug', platforms: %i[mri mingw x64_mingw] # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem 'factory_bot_rails', '~> 6.2.0' # Testing fixtures
  gem 'rspec-rails', '~> 5.1.2' # Testing framework
end

group :development do
  gem 'annotate' # Comment models with schema summary
  gem 'web-console' # Use console on exceptions pages [https://github.com/rails/web-console]
end

group :test do
  gem 'rails-controller-testing', '~> 1.0.5' # Help with ontroller tests
  gem 'shoulda-matchers', '~> 5.1.0' # Test common functionality

  gem 'vcr', '~> 6.1.0' # Record HTTP interactions
  gem 'webmock', '~> 3.17.1' # Stub HTTP requests
end
