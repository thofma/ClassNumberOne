include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 58,
    elementary_divisors_chain = [[2, 2, 2], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 5), (32, 31)],
    d = 32,
    dlength = 3,
    out = "32_31",
    script_dir = @__DIR__,
)
