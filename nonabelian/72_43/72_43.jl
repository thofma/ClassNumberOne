include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 121,
    elementary_divisors_chain = [[2], [3, 3], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(2, 1), (18, 4), (72, 43)],
    d = 72,
    dlength = 4,
    out = "72_43",
    script_dir = @__DIR__,
)
