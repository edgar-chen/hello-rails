# Stub for WASM - bigdecimal C extension not available
class BigDecimal < Numeric
  SIGN_POSITIVE_ZERO = 1
  SIGN_NEGATIVE_ZERO = -1
  SIGN_POSITIVE_FINITE = 2
  SIGN_NEGATIVE_FINITE = -2
  SIGN_POSITIVE_INFINITE = 3
  SIGN_NEGATIVE_INFINITE = -3
  SIGN_NaN = 0

  def initialize(val = "0", prec = 0)
    @val = case val
    when BigDecimal then val.to_f
    when Float then val
    else Float(val.to_s.gsub(/[^0-9.\-+eE]/, "")) rescue 0.0
    end
  end

  def to_f = @val
  def to_i = @val.to_i
  def to_r = @val.to_r
  def to_s(_ = "F") = @val.to_s
  def inspect = "BigDecimal(\"#{@val}\")"
  def hash = @val.hash
  def finite? = @val.finite? != nil && @val.finite? != 0
  def infinite? = @val.infinite?
  def nan? = @val.nan?
  def zero? = @val == 0.0
  def nonzero? = @val != 0.0 ? self : nil
  def abs = self.class.new(@val.abs)
  def sign = @val >= 0 ? SIGN_POSITIVE_FINITE : SIGN_NEGATIVE_FINITE
  def <=>(other) = @val <=> other.to_f
  include Comparable
  def coerce(other) = [self.class.new(other.to_f), self]
  def +(other) = self.class.new(@val + other.to_f)
  def -(other) = self.class.new(@val - other.to_f)
  def *(other) = self.class.new(@val * other.to_f)
  def /(other) = self.class.new(@val / other.to_f)
  def -@ = self.class.new(-@val)
end
