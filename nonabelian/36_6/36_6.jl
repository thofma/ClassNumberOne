include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 64,
    elementary_divisors_chain = [[12], [3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(12, 2), (36, 6)],
    d = 36,
    dlength = 3,
    out = "36_6",
    script_dir = @__DIR__,
)
