include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 121,
    elementary_divisors_chain = [[2, 2, 2], [3, 3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 5), (72, 46)],
    d = 72,
    dlength = 3,
    out = "72_46",
    script_dir = @__DIR__,
)
