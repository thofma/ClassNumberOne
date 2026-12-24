include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 83,
    elementary_divisors_chain = [[2, 2], [12]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 2), (48, 18)],
    d = 48,
    dlength = 3,
    out = "48_18",
    script_dir = @__DIR__,
)
