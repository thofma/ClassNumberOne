include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 108,
    elementary_divisors_chain = [[4, 4], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(16, 2), (64, 25)],
    d = 64,
    dlength = 3,
    out = "64_25",
    script_dir = @__DIR__,
)
