include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 93,
    elementary_divisors_chain = [[3, 6], [3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(18, 5), (54, 12)],
    d = 54,
    dlength = 3,
    out = "54_12",
    script_dir = @__DIR__,
)
