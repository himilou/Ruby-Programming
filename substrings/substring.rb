


dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]



def substrings(string, dictionary)
  results = {}
  dictionary.each do |word|
    if string.include?(word)
      results[word] = results[word].nil? ? 1 : results[word]+1  #string.scan(word).length
    end
  end
  return results
end



puts substrings("Howdy partner, sit down! How's it going?", dictionary)
puts substrings("going down below", dictionary)