include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 133,
    elementary_divisors_chain = [[5], [2, 2, 2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(5, 1), (80, 49)],
    d = 80,
    dlength = 3,
    out = "80_49",
    script_dir = @__DIR__,
)
