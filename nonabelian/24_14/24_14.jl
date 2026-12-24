include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 45,
    elementary_divisors_chain = [[2, 2, 2], [3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 5), (24, 14)],
    d = 24,
    dlength = 3,
    out = "24_14",
    script_dir = @__DIR__,
)
