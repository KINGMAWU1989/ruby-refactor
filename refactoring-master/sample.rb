def enter_evalution_data()
    puts " please enter an evaluation from 1 to 5"
    point = gets.to_i
    while true
      if point <= 0 || point > 5
        puts " please enter a value from 1-5"
        point = gets.to_i
      else
        puts "please enter your comment"
        comment = gets
        post = "evaluation ：#{point}　comment ：#{comment}"
        File.open("data.txt", "a") do |file|
          file.puts(post)
        end
        break
      end
    end
end
def display_evaluation_data
    puts "previous result"
    File.open("data.txt", "r") do |file|
      file.each_line do |line|
        puts line
      end
    end
end
def exit_data
    puts "existing"
end



while true
    puts " please select the process you wish to perform"
    puts "1: enter evaluation point and comment"
    puts "2: check the result so far"
    puts "3: stop"
    num = gets.to_i
  
    case num
    when 1
        enter_evalution_data()
 
    when 2
        display_evaluation_data()

    when 3
        exit_data
        break
    else
      puts "put a value from 1-3"
    end
end