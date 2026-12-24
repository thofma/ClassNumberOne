include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 83,
    elementary_divisors_chain = [[6], [2, 2], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(6, 2), (24, 13), (48, 33)],
    d = 48,
    dlength = 4,
    out = "48_33",
    script_dir = @__DIR__,
)
