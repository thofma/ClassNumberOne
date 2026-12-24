"""
    foreach_releasing!(f, items::Vector)

Call `f(index, item)` in the original order, removing each item from `items`
before processing it. This lets rejected fields and their arithmetic caches
be collected while the remaining fields are processed. The vector is consumed.
"""
function foreach_releasing!(f, items::Vector)
  n = length(items)
  reverse!(items)
  for i in 1:n
    f(i, pop!(items))
  end
  return nothing
end

"""
    matches_small_group(G, target::Tuple{Int, Int})

Reject groups with a different distribution of element orders before trying
the exact presentation-based isomorphism test. Matching distributions still
go through Hecke's exact test.
"""
function matches_small_group(G, target::Tuple{Int, Int})
  order(G) == target[1] || return false
  counts = Dict{Int, Int}()
  for g in G
    o = Int(order(g))
    counts[o] = get(counts, o, 0) + 1
  end
  expected = Hecke.DefaultSmallGroupDB().db[target[1]][target[2]].orderdis
  counts == Dict(expected) || return false
  return Hecke._is_small_group(G, target)
end

"""
    class_field_has_group(C, target::Tuple{Int, Int})

Test the absolute Galois group of a normal class field in its relative
representation, before constructing an absolute simple defining polynomial.
Initialise with norm relations before the automorphism API's default call to
`number_field(C)`, so that it reuses the same construction as the field search.
"""
function class_field_has_group(C, target::Tuple{Int, Int})
  G, = class_field_group_data(C)
  return matches_small_group(G, target)
end

"""
    class_field_group_data(C)

Return the absolute Galois group in the relative representation, together with
its field-map generators, so that matching fields can reuse those generators.
"""
function class_field_group_data(C)
  number_field(C; using_norm_relation = true)
  generators = Hecke.absolute_automorphism_group(C)
  G = group_from_generators(generators, Int(degree(C) * degree(base_field(C))))
  return G, generators
end

"""
    cache_absolute_automorphisms!(K, embedding, relative_generators)

Transport known automorphism generators through an isomorphism from the absolute
simple field `K` to its relative representation. Cache their complete closure
for the absolute group, CM and subfield checks, avoiding a fresh root search.
"""
function cache_absolute_automorphisms!(K::AbsSimpleNumField, embedding, relative_generators)
  @assert domain(embedding) === K
  @assert absolute_degree(codomain(embedding)) == degree(K)
  a = embedding(gen(K))
  generators = [hom(K, K, preimage(embedding, s(a)); check = true)
                for s in relative_generators]
  automorphisms = Hecke.closure(generators, degree(K))
  @assert length(automorphisms) == degree(K)
  Hecke.set_automorphisms(K, automorphisms)
  return automorphisms
end

"""
    group_from_generators(generators, expected_order)

Build the regular permutation representation before computing the multiplication
table. For n automorphisms and r generators, this needs only r*n expensive
compositions after closure, instead of n^2 compositions of field maps.
"""
function group_from_generators(generators, expected_order::Int)
  elements = Hecke.closure(generators, *)
  @assert length(elements) == expected_order
  P = Hecke.SymmetricGroup(expected_order)
  # Use exact equality, as in Hecke's multiplication table, rather than hashing
  # freshly composed field maps.
  permutations = [P([begin
    image = g * s
    position = findfirst(==(image), elements)
    position === nothing && error("Generator does not preserve the automorphism group")
    position::Int
  end for g in elements]) for s in generators]
  permutation_elements = Hecke.closure(permutations, *)
  @assert length(permutation_elements) == expected_order
  return Hecke.generic_group(permutation_elements, *)[1]
end
