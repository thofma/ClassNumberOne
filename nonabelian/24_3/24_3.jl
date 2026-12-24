include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 45,
    elementary_divisors_chain = [[3], [2, 2], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(3, 1), (12, 3), (24, 3)],
    d = 24,
    dlength = 4,
    out = "24_3",
    script_dir = @__DIR__,
)
