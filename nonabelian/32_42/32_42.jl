include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 58,
    elementary_divisors_chain = [[2, 2, 2], [4]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 5), (32, 42)],
    d = 32,
    dlength = 3,
    out = "32_42",
    script_dir = @__DIR__,
)
