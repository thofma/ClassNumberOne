include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 121,
    elementary_divisors_chain = [[2, 18], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(36, 5), (72, 11)],
    d = 72,
    dlength = 3,
    out = "72_11",
    script_dir = @__DIR__,
)
