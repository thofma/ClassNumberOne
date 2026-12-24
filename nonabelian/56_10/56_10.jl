include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 96,
    elementary_divisors_chain = [[2, 14], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(28, 4), (56, 10)],
    d = 56,
    dlength = 3,
    out = "56_10",
    script_dir = @__DIR__,
)
