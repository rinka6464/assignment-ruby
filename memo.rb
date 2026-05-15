require "csv"

puts "1(新規でメモを作成) 2(既存のメモを編集する)"
memo_type = gets.chomp.to_i
if memo_type == 1
    #新規メモ作成
    puts "拡張子を除いたファイル名を入力してください"
    file_name = gets.chomp

    puts "メモの内容を入力してください"
    content = gets.chomp
    CSV.open("#{file_name}.csv", "w") do |csv|
        csv << ["#{content}"]
    end

elsif memo_type == 2
    #既存メモ編集
    puts "編集するメモの拡張子を除いたファイル名を入力してください"
    file_name = gets.chomp

    #指定したメモの内容を表示
    rows = CSV.read("#{file_name}.csv")
    rows.each_with_index do |row, index|
        puts "#{index + 1}: #{row[0]}"
    end

    puts "1(追記) 2(書き換え)"
    edit_type = gets.chomp.to_i
    if edit_type == 1
        # 追記
        puts"新しい内容を入力してください"
        CSV.open("#{file_name}.csv", "a") do |csv|
            csv << [gets.chomp]
        end
    elsif edit_type == 2
        # 書き換え
        puts "書き換える行の数字を入力してください"
        edit_no = gets.chomp.to_i
        puts"新しい内容を入力してください"
        new_content= gets.chomp
        edit_no -= 1
        rows[edit_no] = [new_content]
        CSV.open("#{file_name}.csv", "w") do |csv|
        rows.each do |row|
            csv << row
        end
end
    else
        puts "不正な値です"
    end



else
    puts "不正な値です"
end