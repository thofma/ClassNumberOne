include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 146,
    elementary_divisors_chain = [[2, 22], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(44, 4), (88, 10)],
    d = 88,
    dlength = 3,
    out = "88_10",
    script_dir = @__DIR__,
)
