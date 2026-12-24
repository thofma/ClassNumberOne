include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 108,
    elementary_divisors_chain = [[2, 8], [4]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(16, 5), (64, 16)],
    d = 64,
    dlength = 3,
    out = "64_16",
    script_dir = @__DIR__,
)
