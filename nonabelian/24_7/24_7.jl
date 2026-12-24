include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 45,
    elementary_divisors_chain = [[2, 4], [3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 2), (24, 7)],
    d = 24,
    dlength = 3,
    out = "24_7",
    script_dir = @__DIR__,
)
