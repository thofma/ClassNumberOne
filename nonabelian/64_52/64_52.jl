include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 108,
    elementary_divisors_chain = [[2, 2], [16]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 2), (64, 52)],
    d = 64,
    dlength = 3,
    out = "64_52",
    script_dir = @__DIR__,
)
