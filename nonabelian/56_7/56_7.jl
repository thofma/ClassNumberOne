include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 96,
    elementary_divisors_chain = [[2, 2], [14]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 2), (56, 7)],
    d = 56,
    dlength = 3,
    out = "56_7",
    script_dir = @__DIR__,
)
