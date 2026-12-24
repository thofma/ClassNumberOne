include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 93,
    elementary_divisors_chain = [[2], [3, 3], [3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(2, 1), (18, 4), (54, 8)],
    d = 54,
    dlength = 4,
    out = "54_8",
    script_dir = @__DIR__,
)
