include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 96,
    elementary_divisors_chain = [[2, 4], [7]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 2), (56, 4)],
    d = 56,
    dlength = 3,
    out = "56_4",
    script_dir = @__DIR__,
)
