# Command-line demo for ARA 5596 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5596"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5596.summary(lang)
puts Ara5596.privacy_note(lang)
puts
puts "== Ideas =="
Ara5596::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5596.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5596.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5596.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5596::Task.new("venue", true), Ara5596::Task.new("cake")]
guests = [Ara5596::Guest.new("Ana", 1, true), Ara5596::Guest.new("Bob", 1)]
moments = [Ara5596::Moment.new("19:00", "arrival"), Ara5596::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5596.tasks_done(tasks)}/#{tasks.size} (#{Ara5596.progress(Ara5596.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5596.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5596.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5596.budget_share(195.5, guests.size)}"
puts Ara5596.retrospective(moments, lang)
puts Ara5596.welcome("Allyson", lang)
