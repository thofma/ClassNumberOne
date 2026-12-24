include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 146,
    elementary_divisors_chain = [[2, 2], [22]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 2), (88, 5)],
    d = 88,
    dlength = 3,
    out = "88_5",
    script_dir = @__DIR__,
)
