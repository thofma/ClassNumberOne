include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 64,
    elementary_divisors_chain = [[4], [3, 3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 1), (36, 7)],
    d = 36,
    dlength = 3,
    out = "36_7",
    script_dir = @__DIR__,
)
