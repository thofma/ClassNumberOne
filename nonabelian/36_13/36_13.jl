include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 64,
    elementary_divisors_chain = [[2, 2], [3, 3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 2), (36, 13)],
    d = 36,
    dlength = 3,
    out = "36_13",
    script_dir = @__DIR__,
)
