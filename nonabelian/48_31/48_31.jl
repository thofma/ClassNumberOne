include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 83,
    elementary_divisors_chain = [[12], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(12, 2), (48, 31)],
    d = 48,
    dlength = 3,
    out = "48_31",
    script_dir = @__DIR__,
)
