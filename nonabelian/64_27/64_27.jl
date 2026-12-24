include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 108,
    elementary_divisors_chain = [[4, 8], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(32, 3), (64, 27)],
    d = 64,
    dlength = 3,
    out = "64_27",
    script_dir = @__DIR__,
)
