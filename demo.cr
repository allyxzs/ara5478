# Command-line demo for ARA 5478 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5478"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5478.summary(lang)
puts Ara5478.privacy_note(lang)
puts
puts "== Ideas =="
Ara5478::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5478.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5478.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5478.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5478::Task.new("venue", true), Ara5478::Task.new("cake")]
guests = [Ara5478::Guest.new("Ana", 1, true), Ara5478::Guest.new("Bob", 1)]
moments = [Ara5478::Moment.new("19:00", "arrival"), Ara5478::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5478.tasks_done(tasks)}/#{tasks.size} (#{Ara5478.progress(Ara5478.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5478.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5478.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5478.budget_share(195.5, guests.size)}"
puts Ara5478.retrospective(moments, lang)
puts Ara5478.welcome("Allyson", lang)
