include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 121,
    elementary_divisors_chain = [[2], [9], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(2, 1), (18, 1), (72, 15)],
    d = 72,
    dlength = 4,
    out = "72_15",
    script_dir = @__DIR__,
)
