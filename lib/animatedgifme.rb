# frozen_string_literal: true

require_relative "animatedgifme/version"
require "httparty"

module Animatedgifme
  class Error < StandardError; end

  include HTTParty
  API_KEY = 'HdJOj79ype6MZzM6ItMUREXEsRKRWjMn'
  base_uri "api.giphy.com/v1"

  def self.find(id)
    retrieve_url get("/gifs/#{id}?api_key=#{API_KEY}")
  end

  def self.search(term)
    retrieve_urls get("/gifs/search?q=#{term}&api_key=#{API_KEY}")
  end

  def self.random(tag)
    retrieve_url get("/gifs/random?tag=#{tag}&api_key=#{API_KEY}")
  end

  private

  def self.retrieve_url(response)
    response.parsed_response['data']['url']
  end

  def self.retrieve_urls(response)
    response.parsed_response['data'].map { |g| g['url'] }
  end
end
