include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 121,
    elementary_divisors_chain = [[6], [2, 6]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(6, 2), (72, 44)],
    d = 72,
    dlength = 3,
    out = "72_44",
    script_dir = @__DIR__,
)
