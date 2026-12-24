include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 58,
    elementary_divisors_chain = [[2, 2, 2, 2], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(16, 14), (32, 46)],
    d = 32,
    dlength = 3,
    out = "32_46",
    script_dir = @__DIR__,
)
