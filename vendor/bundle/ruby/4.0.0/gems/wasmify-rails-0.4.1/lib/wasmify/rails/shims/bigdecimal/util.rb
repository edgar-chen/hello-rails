# Stub for WASM
require "bigdecimal"

class Integer
  def to_d = BigDecimal(self)
end

class Float
  def to_d = BigDecimal(self)
end

class String
  def to_d = BigDecimal(self)
end

class Rational
  def to_d(prec = nil) = BigDecimal(to_f)
end

class BigDecimal
  def to_d = self
end

def BigDecimal(val, prec = nil)
  BigDecimal.new(val.to_s)
end
