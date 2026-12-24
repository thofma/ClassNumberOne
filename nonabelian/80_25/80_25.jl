include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 133,
    elementary_divisors_chain = [[2, 10], [4]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(20, 5), (80, 25)],
    d = 80,
    dlength = 3,
    out = "80_25",
    script_dir = @__DIR__,
)
