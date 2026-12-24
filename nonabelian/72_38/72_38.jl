include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 121,
    elementary_divisors_chain = [[6, 6], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(36, 14), (72, 38)],
    d = 72,
    dlength = 3,
    out = "72_38",
    script_dir = @__DIR__,
)
