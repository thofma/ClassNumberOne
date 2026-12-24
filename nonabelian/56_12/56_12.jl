include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 96,
    elementary_divisors_chain = [[2, 2, 2], [7]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 5), (56, 12)],
    d = 56,
    dlength = 3,
    out = "56_12",
    script_dir = @__DIR__,
)
