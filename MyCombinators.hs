module MyCombinators where

-- W: duplicate an argument
w :: (a -> a -> b) -> a -> b
w f x = f x x
-- join

-- C: swap arguments
c :: (a -> b -> c) -> b -> a -> c
c f x y = f y x
-- flip

-- S: apply two functions to the same argument
s :: (a -> b -> c) -> (a -> b) -> a -> c
s f g x = f x (g x)
-- ap ?

-- Σ: Violet Starling (reverse substitution)
sigma :: (b -> a -> c) -> (a -> b) -> a -> c
sigma f g x = f (g x) x
-- =<< ?

-- D: Dove (after)
d :: (a -> c -> d) -> a -> (b -> c) -> b -> d
d f x g y = f x (g y)

-- Δ: Zebra Dove (before)
delta :: (b -> c -> d) -> (a -> b) -> a -> c -> d
delta f g x y = f (g x) y

-- Ψ: Psi (over)
psi :: (b -> b -> c) -> (a -> b) -> a -> a -> c
psi f g x y = f (g x) (g y)
-- on

-- Φ: Phoenix (fork)
phi :: (b -> c -> d) -> (a -> b) -> (a -> c) -> a -> d
phi f g h x = f (g x) (h x)
-- liftA2

