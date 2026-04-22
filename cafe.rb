# frozen_string_literal: true

DRINKS = [
  { name: 'コーヒー', price: 300 },
  { name: 'カフェラテ', price: 400 },
  { name: 'チャイ', price: 460 },
  { name: 'エスプレッソ', price: 340 },
  { name: '緑茶', price: 450 }
].freeze

FOODS = [
  { name: 'チーズケーキ', price: 470 },
  { name: 'アップルパイ', price: 520 },
  { name: 'ホットサンド', price: 410 }
].freeze

def take_order(menus)
  menus.each.with_index(1) do |menu, i|
    puts "(#{i})#{menu[:name]}: #{menu[:price]}円"
  end

  loop do
    print '>'
    order_number = gets.to_i - 1
    if order_number.between?(0, menus.length - 1)
      item = menus[order_number]
      puts "#{item[:name]}(#{item[:price]}円)ですね。"
      return item
    end
    puts 'そんな商品はありません'
  end
end

puts 'bugカフェへようこそ！ご注文は？ 番号でどうぞ'
drink = take_order(DRINKS)

puts 'フードメニューはいかがですか?'
food = take_order(FOODS)

total = drink[:price] + food[:price]
puts "お会計は#{total}円になります。ありがとうございました！"
