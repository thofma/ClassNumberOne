include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 45,
    elementary_divisors_chain = [[6], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(6, 2), (24, 13)],
    d = 24,
    dlength = 3,
    out = "24_13",
    script_dir = @__DIR__,
)
