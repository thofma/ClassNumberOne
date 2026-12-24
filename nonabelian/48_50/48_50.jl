include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 83,
    elementary_divisors_chain = [[3], [2, 2, 2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(3, 1), (48, 50)],
    d = 48,
    dlength = 3,
    out = "48_50",
    script_dir = @__DIR__,
)
