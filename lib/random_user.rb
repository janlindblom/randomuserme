# frozen_string_literal: true

require 'random_user/name'
require 'random_user/location'
require 'random_user/picture'
require 'random_user/login'
require 'date'

# A random user object
class RandomUser
  attr_accessor :gender, :name, :location, :email, :login, :phone, :cell, :picture, :dob, :registered, :id, :nat

  def initialize
    self.name = RandomUser::Name.new
    self.location = RandomUser::Location.new
  end

  # Compare this RandomUser to another RandomUser object.
  #
  # @param other [RandomUser] the other object
  # @return true or false
  def ==(other)
    return false unless other.is_a?(self.class)

    simple_attributes_match?(other) && nested_attributes_match?(other)
  end

  def eql?(other)
    (self == other)
  end

  # Create a RandomUser object from JSON data returned from the randomuser.me
  #   API.
  #
  # @param json_data [Hash] parsed JSON data
  # @return [RandomUser] a RandomUser object
  def self.from_json(json_data)
    u = RandomUser.new
    u.update_from_json(json_data)
    u
  end

  # Populate this object from JSON data returned from the randomuser.me API.
  #
  # @param json_data [Hash] parsed JSON data
  # @return [RandomUser] this object
  def update_from_json(json_data)
    self.name = RandomUser::Name.from_json(json_data['name'])
    self.location = RandomUser::Location.from_json(json_data['location'])
    self.login = RandomUser::Login.from_json(json_data['login'])
    self.picture = RandomUser::Picture.from_json(json_data['picture'])
    assign_simple_attributes(json_data)
  end

  private

  def simple_attributes_match?(other)
    %w[gender email phone cell nat].all? do |key|
      send(key) == other.send(key)
    end
  end

  def nested_attributes_match?(other)
    pairs = [[name, other.name], [location, other.location], [login, other.login], [picture, other.picture]]
    pairs.all? { |a, b| a == b }
  end

  def assign_simple_attributes(json_data)
    %w[gender email phone cell id nat].each do |key|
      send("#{key}=", json_data[key])
    end
    self.dob = DateTime.parse(json_data['dob']['date'])
    self.registered = DateTime.parse(json_data['registered']['date'])
  end
end
