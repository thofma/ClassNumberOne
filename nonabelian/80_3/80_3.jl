include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 133,
    elementary_divisors_chain = [[16], [5]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(16, 1), (80, 3)],
    d = 80,
    dlength = 3,
    out = "80_3",
    script_dir = @__DIR__,
)
