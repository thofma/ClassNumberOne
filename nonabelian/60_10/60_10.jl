include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 102,
    elementary_divisors_chain = [[2, 6], [5]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(12, 5), (60, 10)],
    d = 60,
    dlength = 3,
    out = "60_10",
    script_dir = @__DIR__,
)
