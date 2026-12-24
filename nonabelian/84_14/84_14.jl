include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 140,
    elementary_divisors_chain = [[2, 2], [21]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 2), (84, 14)],
    d = 84,
    dlength = 3,
    out = "84_14",
    script_dir = @__DIR__,
)
