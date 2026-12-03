# frozen_string_literal: true

require_relative 'lib/random_user_me/version'

Gem::Specification.new do |spec|
  spec.name = 'randomuserme'
  spec.version = RandomUserMe::VERSION
  spec.authors = ['Jan Lindblom']
  spec.email = ['janlindblom@fastmail.fm']

  spec.summary = 'Get random users from randomuser.me'
  spec.description = 'Get random users from randomuser.me'
  spec.homepage = 'https://github.com/janlindblom/randomuserme'
  spec.license = 'MIT'

  spec.metadata['homepage_uri'] = spec.homepage
  spec.metadata['source_code_uri'] = spec.homepage
  spec.metadata['rubygems_mfa_required'] = 'true'

  spec.files = Dir['lib/**/*.rb'] + ['LICENSE.txt', 'README.md']
  spec.require_paths = ['lib']

  spec.required_ruby_version = '>= 2.7.0'

  spec.add_dependency 'httparty', '~> 0.25'
  spec.add_dependency 'multi_json', '~> 1.15'
end
