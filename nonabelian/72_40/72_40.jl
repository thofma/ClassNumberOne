include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 121,
    elementary_divisors_chain = [[2, 2], [2], [3, 3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 2), (8, 3), (72, 40)],
    d = 72,
    dlength = 4,
    out = "72_40",
    script_dir = @__DIR__,
)
