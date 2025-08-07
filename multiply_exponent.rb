def multiply_recursive(num1, num2)
  return 0 if num1 == 0 || num2 == 0

  if num1 < 0
    num1 = -num1
    num2 = -num2
  end

  return -multiply_recursive(num1, -num2) if num2 < 0

  num1 + multiply_recursive(num1, num2 - 1)
end

def power_recursive(base, exponent)
  return 1 if exponent == 0

  if exponent < 0
    return 1.0 / power_recursive(base, -exponent)
  end

  multiply_recursive(base, power_recursive(base, exponent - 1))
end
