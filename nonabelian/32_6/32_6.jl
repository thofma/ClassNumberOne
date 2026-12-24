include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 58,
    elementary_divisors_chain = [[2, 4], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 2), (32, 6)],
    d = 32,
    dlength = 3,
    out = "32_6",
    script_dir = @__DIR__,
)
