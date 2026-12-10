#!/usr/bin/env ruby
# Turns study notes into fill-in-the-blank questions (cloze deletion).
STOP = %w[the and that this with from into using called which their about].freeze

def blank_candidate(sentence)
  words = sentence.scan(/[A-Za-z]+/).reject { |w| STOP.include?(w.downcase) || w.length < 5 }
  words.max_by(&:length)
end

notes = File.readlines(File.join(__dir__, ARGV[0] || "notes.txt"), chomp: true).reject(&:empty?)
questions = notes.filter_map do |line|
  answer = blank_candidate(line)
  next unless answer
  { question: line.sub(answer, "_____"), answer: answer }
end

if ARGV.include?("--show")
  questions.each { |q| puts "#{q[:question]}\n  -> #{q[:answer]}" }
else
  score = 0
  questions.shuffle.each_with_index do |q, i|
    puts "\nQ#{i + 1}: #{q[:question]}"
    print "Your answer: "
    reply = $stdin.gets&.strip.to_s
    if reply.casecmp?(q[:answer])
      puts "Correct!"
      score += 1
    else
      puts "Not quite. Answer: #{q[:answer]}"
    end
  end
  puts "\nScore: #{score}/#{questions.size}"
end
