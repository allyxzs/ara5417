# Command-line demo for ARA 5417 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5417"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5417.summary(lang)
puts Ara5417.privacy_note(lang)
puts
puts "== Ideas =="
Ara5417::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5417.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5417.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5417.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5417::Task.new("venue", true), Ara5417::Task.new("cake")]
guests = [Ara5417::Guest.new("Ana", 1, true), Ara5417::Guest.new("Bob", 1)]
moments = [Ara5417::Moment.new("19:00", "arrival"), Ara5417::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5417.tasks_done(tasks)}/#{tasks.size} (#{Ara5417.progress(Ara5417.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5417.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5417.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5417.budget_share(195.5, guests.size)}"
puts Ara5417.retrospective(moments, lang)
puts Ara5417.welcome("Allyson", lang)
