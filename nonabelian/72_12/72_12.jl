include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 121,
    elementary_divisors_chain = [[24], [3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(24, 2), (72, 12)],
    d = 72,
    dlength = 3,
    out = "72_12",
    script_dir = @__DIR__,
)
