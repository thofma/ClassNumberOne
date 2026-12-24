include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 83,
    elementary_divisors_chain = [[2, 2], [3], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 2), (12, 4), (48, 48)],
    d = 48,
    dlength = 4,
    out = "48_48",
    script_dir = @__DIR__,
)
