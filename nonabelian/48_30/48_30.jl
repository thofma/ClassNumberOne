include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 83,
    elementary_divisors_chain = [[4], [3], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 1), (12, 1), (48, 30)],
    d = 48,
    dlength = 4,
    out = "48_30",
    script_dir = @__DIR__,
)
