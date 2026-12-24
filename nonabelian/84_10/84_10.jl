include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 140,
    elementary_divisors_chain = [[21], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(21, 2), (84, 10)],
    d = 84,
    dlength = 3,
    out = "84_10",
    script_dir = @__DIR__,
)
