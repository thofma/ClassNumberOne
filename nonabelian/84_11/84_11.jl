include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 140,
    elementary_divisors_chain = [[3], [2, 14]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(3, 1), (84, 11)],
    d = 84,
    dlength = 3,
    out = "84_11",
    script_dir = @__DIR__,
)
