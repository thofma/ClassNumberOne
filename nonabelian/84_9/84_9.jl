include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 140,
    elementary_divisors_chain = [[2, 6], [7]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(12, 5), (84, 9)],
    d = 84,
    dlength = 3,
    out = "84_9",
    script_dir = @__DIR__,
)
