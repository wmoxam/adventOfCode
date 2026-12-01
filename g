#!/usr/bin/ruby

require 'fileutils'

path = "./" + ARGV[0]

unless Dir.exist?(path)
  puts "Creating #{path}"
  Dir.mkdir(path)
end

sm = "#{path}/small.input"

unless File.exist?(sm)
  puts "Creating #{sm}"
  File.write(sm, "")
end

ex = "#{path}/example.input"

unless File.exist?(ex)
  puts "Creating #{ex}"
  File.write(ex, "")
end

p1 = "#{path}/problem1.rb"

unless File.exist?(p1)
  puts "Creating #{p1}"
  FileUtils.cp('./problem1.rb.example', p1)
end
