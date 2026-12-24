include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 64,
    elementary_divisors_chain = [[9], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(9, 1), (36, 3)],
    d = 36,
    dlength = 3,
    out = "36_3",
    script_dir = @__DIR__,
)
