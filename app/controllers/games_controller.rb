class GamesController < ApplicationController
  def index
    @game = Game.new
    @guesses = Game.order(:attempt)
  end

  def create
    daily_word = Word.find_by(date: Date.today)&.text
    input = params[:game][:guess]

    feedback = compare_words(input, daily_word)

    Game.create(guess: input, attempt: Game.count + 1)

    flash[:notice] = feedback
    redirect_to root_path
  end

  private

  def compare_words(input, target)
    return "❌ لفظ موجود نہیں ہے" unless target

    feedback = ""
    input.chars.each_with_index do |char, index|
      if char == target[index]
        feedback += "🟩"
      elsif target.include?(char)
        feedback += "🟨"
      else
        feedback += "⬜"
      end
    end
    feedback
  end
end
