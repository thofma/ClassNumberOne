include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 70,
    elementary_divisors_chain = [[2, 2, 2], [5]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 5), (40, 13)],
    d = 40,
    dlength = 3,
    out = "40_13",
    script_dir = @__DIR__,
)
