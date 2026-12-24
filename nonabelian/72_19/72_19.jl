include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 121,
    elementary_divisors_chain = [[8], [3, 3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 1), (72, 19)],
    d = 72,
    dlength = 3,
    out = "72_19",
    script_dir = @__DIR__,
)
