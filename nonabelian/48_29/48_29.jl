include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 83,
    elementary_divisors_chain = [[2], [3], [2, 2], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(2, 1), (6, 1), (24, 12), (48, 29)],
    d = 48,
    dlength = 5,
    out = "48_29",
    script_dir = @__DIR__,
)
