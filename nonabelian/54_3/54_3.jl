include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 93,
    elementary_divisors_chain = [[6], [9]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(6, 2), (54, 3)],
    d = 54,
    dlength = 3,
    out = "54_3",
    script_dir = @__DIR__,
)
