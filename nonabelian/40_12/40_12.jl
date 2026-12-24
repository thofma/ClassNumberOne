include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 70,
    elementary_divisors_chain = [[2, 4], [5]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 2), (40, 12)],
    d = 40,
    dlength = 3,
    out = "40_12",
    script_dir = @__DIR__,
)
