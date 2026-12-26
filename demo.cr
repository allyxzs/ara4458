# Command-line demo for ARA 4458 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4458"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4458.summary(lang)
puts Ara4458.privacy_note(lang)
puts
puts "== Ideas =="
Ara4458::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4458.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4458.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4458.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4458::Task.new("venue", true), Ara4458::Task.new("cake")]
guests = [Ara4458::Guest.new("Ana", 1, true), Ara4458::Guest.new("Bob", 1)]
moments = [Ara4458::Moment.new("19:00", "arrival"), Ara4458::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4458.tasks_done(tasks)}/#{tasks.size} (#{Ara4458.progress(Ara4458.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4458.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4458.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4458.budget_share(195.5, guests.size)}"
puts Ara4458.retrospective(moments, lang)
puts Ara4458.welcome("Allyson", lang)
