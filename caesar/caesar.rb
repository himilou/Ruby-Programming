def caesar_cipher(string, shift)
  # take a string and shift each letter by the number in shift
  # then return the new string
  # if a letter is shifted beyond 'z' it should wrap around to the front of the alphabet
  # for example, if we shift 'z' by 1 it should become 'a'
  # if we shift 'y' by 3 it should become 'b'
  # #A:65
  #Z:90
  #a:97
  #z:122
  words = string.split(" ")
  new_sentence = ""
  words.each do |word|
    word.each_char do |char|
      val = char.ord
      if val >= 65 && val <= 90
        val += shift
        if val > 90
          val -= 26 
        end
      elsif val >= 97 && val <= 122
        val += shift
        if val > 122
          val -= 26
        end  
      end
      new_sentence += val.chr
    end
    new_sentence += " "
  end
  return new_sentence

end



puts caesar_cipher("What a string!", 5)
