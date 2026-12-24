include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 70,
    elementary_divisors_chain = [[2, 2], [10]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 2), (40, 8)],
    d = 40,
    dlength = 3,
    out = "40_8",
    script_dir = @__DIR__,
)
