include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 45,
    elementary_divisors_chain = [[2, 2], [6]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 2), (24, 4)],
    d = 24,
    dlength = 3,
    out = "24_4",
    script_dir = @__DIR__,
)
