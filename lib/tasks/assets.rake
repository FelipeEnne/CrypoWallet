if Gem.win_platform?
  Rake::Task["css:build"].clear
  Rake::Task["css:install"].clear

  namespace :css do
    task :install

    task :build do
      system("npm install") || raise("npm install failed")
      system("npm run build:css") || raise("npm run build:css failed")
    end
  end

  Rake::Task["javascript:build"].clear
  Rake::Task["javascript:install"].clear

  namespace :javascript do
    task :install

    task :build do
      system("npm install") || raise("npm install failed")
      system("npm run build") || raise("npm run build failed")
    end
  end
end
