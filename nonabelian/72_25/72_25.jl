include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 121,
    elementary_divisors_chain = [[3, 3], [2, 2], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(9, 2), (36, 11), (72, 25)],
    d = 72,
    dlength = 4,
    out = "72_25",
    script_dir = @__DIR__,
)
