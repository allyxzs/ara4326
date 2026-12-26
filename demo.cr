# Command-line demo for ARA 4326 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4326"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4326.summary(lang)
puts Ara4326.privacy_note(lang)
puts
puts "== Ideas =="
Ara4326::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4326.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4326.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4326.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4326::Task.new("venue", true), Ara4326::Task.new("cake")]
guests = [Ara4326::Guest.new("Ana", 1, true), Ara4326::Guest.new("Bob", 1)]
moments = [Ara4326::Moment.new("19:00", "arrival"), Ara4326::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4326.tasks_done(tasks)}/#{tasks.size} (#{Ara4326.progress(Ara4326.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4326.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4326.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4326.budget_share(195.5, guests.size)}"
puts Ara4326.retrospective(moments, lang)
puts Ara4326.welcome("Allyson", lang)
