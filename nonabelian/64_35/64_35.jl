include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 108,
    elementary_divisors_chain = [[2, 4], [2, 4]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 2), (64, 35)],
    d = 64,
    dlength = 3,
    out = "64_35",
    script_dir = @__DIR__,
)
