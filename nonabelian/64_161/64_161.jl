include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 108,
    elementary_divisors_chain = [[2, 2, 2], [2, 4]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 5), (64, 161)],
    d = 64,
    dlength = 3,
    out = "64_161",
    script_dir = @__DIR__,
)
