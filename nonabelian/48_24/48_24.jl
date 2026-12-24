include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 83,
    elementary_divisors_chain = [[2, 12], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(24, 9), (48, 24)],
    d = 48,
    dlength = 3,
    out = "48_24",
    script_dir = @__DIR__,
)
