## Required Installations:
1. [Ruby](https://www.ruby-lang.org/documentation/installation/)
	
2. [Ruby on Rails](https://guides.rubyonrails.org/install_ruby_on_rails.html#installing-rails)

3. [PostgreSQL](https://www.postgresql.org/download/)



## Project Configurations:
1. Clone 'rails-crud' project to 'your destination'
```
cd 'your destination'
git clone https://github.com/sfarrukh/rails-crud.git
```

2. Install bundle
```
cd 'rails-crud'
bundle install
```

4. Copy the .env.example file and fill in with your credentials
```
rails db:migrate
```

3. Change username/password in 'rails-crud/config/database.yml' to match your mysql database username/password:
```ruby
username: 'your username'
password: 'your password'
```

4. Run migrations for the project to build its tables on sakila database:
```
rails db:migrate
```

6. Run Server:
```
rails start
```

7. Open your browser, navigate to:
* 'localhost:3000' 
