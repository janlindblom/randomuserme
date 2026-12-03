# Randomuserme

Ruby client for randomuser.me

## Installation

Add this line to your application's Gemfile:

    gem 'randomuserme'

And then execute:

    $ bundle

Or install it yourself as:

    $ gem install randomuserme

## Usage

```ruby
require 'random_user_me'

# Fetch a random user
user = RandomUserMe.random_user

user.gender        # => "female"
user.name          # => #<RandomUser::Name title: "Mrs", first: "Alice", last: "Smith">
user.name.first    # => "Alice"
user.email         # => "alice.smith@example.com"
user.location.city # => "Springfield"
user.dob           # => a DateTime

# Fetch a user for a specific seed (the same seed always yields the same user)
user = RandomUserMe.random_user('my-seed')
```

## Supported Ruby versions

This gem supports Ruby 2.7 and newer.

## Development

Run `bundle install` to install dependencies, then `bundle exec rake spec` to
run the tests.

To install this gem onto your local machine, run `bundle exec rake install`.

## Contributing

1. Fork it
2. Create your feature branch (`git checkout -b my-new-feature`)
3. Commit your changes (`git commit -am 'Add some feature'`)
4. Push to the branch (`git push origin my-new-feature`)
5. Create new Pull Request
