include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 133,
    elementary_divisors_chain = [[2, 20], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(40, 9), (80, 22)],
    d = 80,
    dlength = 3,
    out = "80_22",
    script_dir = @__DIR__,
)
