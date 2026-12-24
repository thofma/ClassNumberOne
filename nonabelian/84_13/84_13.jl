include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 140,
    elementary_divisors_chain = [[2, 14], [3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(28, 4), (84, 13)],
    d = 84,
    dlength = 3,
    out = "84_13",
    script_dir = @__DIR__,
)
