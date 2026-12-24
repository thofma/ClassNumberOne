include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 133,
    elementary_divisors_chain = [[2, 2, 2], [10]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 5), (80, 37)],
    d = 80,
    dlength = 3,
    out = "80_37",
    script_dir = @__DIR__,
)
