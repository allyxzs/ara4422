# Command-line demo for ARA 4422 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4422"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4422.summary(lang)
puts Ara4422.privacy_note(lang)
puts
puts "== Ideas =="
Ara4422::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4422.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4422.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4422.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4422::Task.new("venue", true), Ara4422::Task.new("cake")]
guests = [Ara4422::Guest.new("Ana", 1, true), Ara4422::Guest.new("Bob", 1)]
moments = [Ara4422::Moment.new("19:00", "arrival"), Ara4422::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4422.tasks_done(tasks)}/#{tasks.size} (#{Ara4422.progress(Ara4422.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4422.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4422.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4422.budget_share(195.5, guests.size)}"
puts Ara4422.retrospective(moments, lang)
puts Ara4422.welcome("Allyson", lang)
