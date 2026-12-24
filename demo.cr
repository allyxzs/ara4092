# Command-line demo for ARA 4092 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4092"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4092.summary(lang)
puts Ara4092.privacy_note(lang)
puts
puts "== Ideas =="
Ara4092::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4092.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4092.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4092.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4092::Task.new("venue", true), Ara4092::Task.new("cake")]
guests = [Ara4092::Guest.new("Ana", 1, true), Ara4092::Guest.new("Bob", 1)]
moments = [Ara4092::Moment.new("19:00", "arrival"), Ara4092::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4092.tasks_done(tasks)}/#{tasks.size} (#{Ara4092.progress(Ara4092.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4092.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4092.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4092.budget_share(195.5, guests.size)}"
puts Ara4092.retrospective(moments, lang)
puts Ara4092.welcome("Allyson", lang)
