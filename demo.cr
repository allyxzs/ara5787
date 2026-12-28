# Command-line demo for ARA 5787 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5787"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5787.summary(lang)
puts Ara5787.privacy_note(lang)
puts
puts "== Ideas =="
Ara5787::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5787.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5787.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5787.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5787::Task.new("venue", true), Ara5787::Task.new("cake")]
guests = [Ara5787::Guest.new("Ana", 1, true), Ara5787::Guest.new("Bob", 1)]
moments = [Ara5787::Moment.new("19:00", "arrival"), Ara5787::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5787.tasks_done(tasks)}/#{tasks.size} (#{Ara5787.progress(Ara5787.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5787.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5787.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5787.budget_share(195.5, guests.size)}"
puts Ara5787.retrospective(moments, lang)
puts Ara5787.welcome("Allyson", lang)
