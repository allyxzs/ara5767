# Command-line demo for ARA 5767 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5767"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5767.summary(lang)
puts Ara5767.privacy_note(lang)
puts
puts "== Ideas =="
Ara5767::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5767.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5767.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5767.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5767::Task.new("venue", true), Ara5767::Task.new("cake")]
guests = [Ara5767::Guest.new("Ana", 1, true), Ara5767::Guest.new("Bob", 1)]
moments = [Ara5767::Moment.new("19:00", "arrival"), Ara5767::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5767.tasks_done(tasks)}/#{tasks.size} (#{Ara5767.progress(Ara5767.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5767.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5767.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5767.budget_share(195.5, guests.size)}"
puts Ara5767.retrospective(moments, lang)
puts Ara5767.welcome("Allyson", lang)
