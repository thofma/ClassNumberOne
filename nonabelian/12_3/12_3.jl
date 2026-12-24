include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 26,
    elementary_divisors_chain = [[3], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(3, 1), (12, 3)],
    d = 12,
    dlength = 3,
    out = "12_3",
    script_dir = @__DIR__,
)
