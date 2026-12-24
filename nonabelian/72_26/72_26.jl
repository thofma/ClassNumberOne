include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 121,
    elementary_divisors_chain = [[2, 6], [6]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(12, 5), (72, 26)],
    d = 72,
    dlength = 3,
    out = "72_26",
    script_dir = @__DIR__,
)
