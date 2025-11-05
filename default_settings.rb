# frozen_string_literal: true

# 共通で使うGemをrequireします。
def load_default_gems
  require 'pry'
  require 'debug'
  require 'faraday'
  require 'json'
  require 'active_support/all'
end

# libディレクトリ配下の全てのRubyファイルをrequireします。
def load_lib_files
  lib_dir = File.expand_path("#{__dir__}/lib")
  return unless Dir.exist?(lib_dir)

  Dir.glob("#{lib_dir}/**/*.rb").sort.each do |file|
    require file
  end
end

load_default_gems
load_lib_files
