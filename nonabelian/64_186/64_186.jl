include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 108,
    elementary_divisors_chain = [[2, 2, 2], [8]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 5), (64, 186)],
    d = 64,
    dlength = 3,
    out = "64_186",
    script_dir = @__DIR__,
)
