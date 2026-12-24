include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 96,
    elementary_divisors_chain = [[7], [2, 2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(7, 1), (56, 11)],
    d = 56,
    dlength = 3,
    out = "56_11",
    script_dir = @__DIR__,
)
