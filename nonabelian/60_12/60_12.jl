include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 102,
    elementary_divisors_chain = [[2, 2], [15]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 2), (60, 12)],
    d = 60,
    dlength = 3,
    out = "60_12",
    script_dir = @__DIR__,
)
