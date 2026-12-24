include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 45,
    elementary_divisors_chain = [[2], [3], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(2, 1), (6, 1), (24, 12)],
    d = 24,
    dlength = 4,
    out = "24_12",
    script_dir = @__DIR__,
)
