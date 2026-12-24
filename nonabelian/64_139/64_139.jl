include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 108,
    elementary_divisors_chain = [[2, 2, 2], [2, 2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 5), (64, 139)],
    d = 64,
    dlength = 3,
    out = "64_139",
    script_dir = @__DIR__,
)
