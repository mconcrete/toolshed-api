## Required Installations:
1. [Ruby](https://www.ruby-lang.org/documentation/installation/)
	
2. [Ruby on Rails](https://guides.rubyonrails.org/install_ruby_on_rails.html#installing-rails)

3. [PostgreSQL](https://www.postgresql.org/download/)



## Project Configurations:
1. Clone 'toolshed-api' project to 'your destination'

2. Install bundle
```
cd 'toolshed-api'
bundle install
```

3. Copy the .env.example file and fill in with your credentials

4. Run migrations for the project to build its tables on sakila database:
```
rails db:migrate
```

5. Run Server:
```
rails start
```

6. Open your browser, navigate to:
* 'localhost:3000' 
