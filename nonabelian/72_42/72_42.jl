include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 121,
    elementary_divisors_chain = [[6], [3], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(6, 2), (18, 3), (72, 42)],
    d = 72,
    dlength = 4,
    out = "72_42",
    script_dir = @__DIR__,
)
