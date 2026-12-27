# Command-line demo for ARA 5254 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5254"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5254.summary(lang)
puts Ara5254.privacy_note(lang)
puts
puts "== Ideas =="
Ara5254::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5254.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5254.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5254.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5254::Task.new("venue", true), Ara5254::Task.new("cake")]
guests = [Ara5254::Guest.new("Ana", 1, true), Ara5254::Guest.new("Bob", 1)]
moments = [Ara5254::Moment.new("19:00", "arrival"), Ara5254::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5254.tasks_done(tasks)}/#{tasks.size} (#{Ara5254.progress(Ara5254.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5254.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5254.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5254.budget_share(195.5, guests.size)}"
puts Ara5254.retrospective(moments, lang)
puts Ara5254.welcome("Allyson", lang)
