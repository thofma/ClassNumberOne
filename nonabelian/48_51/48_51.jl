include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 83,
    elementary_divisors_chain = [[2, 2, 2, 2], [3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(16, 14), (48, 51)],
    d = 48,
    dlength = 3,
    out = "48_51",
    script_dir = @__DIR__,
)
