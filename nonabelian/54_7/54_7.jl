include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 93,
    elementary_divisors_chain = [[2], [3, 9]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(2, 1), (54, 7)],
    d = 54,
    dlength = 3,
    out = "54_7",
    script_dir = @__DIR__,
)
