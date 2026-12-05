object CollatzConjecture:
  def steps(n: Int, s: Int = 0): Option[Int] =
    if n <= 0 then
      return None

    if n == 1 then
      return Some(s)

    if n % 2 == 0 then steps(n / 2, s + 1)
    else steps(n * 3 + 1, s + 1)