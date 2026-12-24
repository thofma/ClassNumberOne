include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 108,
    elementary_divisors_chain = [[2, 2, 2, 4], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(32, 45), (64, 199)],
    d = 64,
    dlength = 3,
    out = "64_199",
    script_dir = @__DIR__,
)
