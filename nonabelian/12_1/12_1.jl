include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 26,
    elementary_divisors_chain = [[4], [3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 1), (12, 1)],
    d = 12,
    dlength = 3,
    out = "12_1",
    script_dir = @__DIR__,
)
