include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 121,
    elementary_divisors_chain = [[2, 2], [3, 6]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 2), (72, 24)],
    d = 72,
    dlength = 3,
    out = "72_24",
    script_dir = @__DIR__,
)
