include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 108,
    elementary_divisors_chain = [[2, 2, 2, 2], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(16, 14), (64, 225)],
    d = 64,
    dlength = 3,
    out = "64_225",
    script_dir = @__DIR__,
)
