# Command-line demo for ARA 5366 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5366"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5366.summary(lang)
puts Ara5366.privacy_note(lang)
puts
puts "== Ideas =="
Ara5366::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5366.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5366.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5366.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5366::Task.new("venue", true), Ara5366::Task.new("cake")]
guests = [Ara5366::Guest.new("Ana", 1, true), Ara5366::Guest.new("Bob", 1)]
moments = [Ara5366::Moment.new("19:00", "arrival"), Ara5366::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5366.tasks_done(tasks)}/#{tasks.size} (#{Ara5366.progress(Ara5366.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5366.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5366.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5366.budget_share(195.5, guests.size)}"
puts Ara5366.retrospective(moments, lang)
puts Ara5366.welcome("Allyson", lang)
