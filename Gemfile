source "https://rubygems.org"

ruby "3.4.9"

gem "rails", "~> 8.0.4"
gem "propshaft"
gem "puma", ">= 6.0"
gem "jbuilder"
gem "bootsnap", require: false
gem "tty-spinner"
gem "rails-i18n"
gem "turbo-rails"
gem "stimulus-rails"
gem "cssbundling-rails"
gem "jsbundling-rails"

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "sqlite3", ">= 2.1"
  gem "brakeman", require: false
  gem "bundler-audit", require: false
end

group :development do
  gem "web-console"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver", ">= 4.11"
  gem "ffi", platforms: %i[ windows ]
end

group :production do
  gem "pg"
end

gem "tzinfo-data", platforms: %i[ windows jruby ]
