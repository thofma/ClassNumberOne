include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 45,
    elementary_divisors_chain = [[2, 6], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(12, 5), (24, 11)],
    d = 24,
    dlength = 3,
    out = "24_11",
    script_dir = @__DIR__,
)
