include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 70,
    elementary_divisors_chain = [[8], [5]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 1), (40, 3)],
    d = 40,
    dlength = 3,
    out = "40_3",
    script_dir = @__DIR__,
)
