include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 146,
    elementary_divisors_chain = [[2, 2, 2], [11]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 5), (88, 11)],
    d = 88,
    dlength = 3,
    out = "88_11",
    script_dir = @__DIR__,
)
