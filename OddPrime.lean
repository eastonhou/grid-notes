import Mathlib.Data.Nat.Prime.Basic

theorem odd_prime_ne_two {p : ℕ}
    (hp : Nat.Prime p) (h₂ : p ≠ 2) : Odd p := by
  have hc : Nat.Coprime p 2 :=
    (Nat.coprime_primes hp Nat.prime_two).2 h₂
  exact Nat.coprime_two_right.1 hc
