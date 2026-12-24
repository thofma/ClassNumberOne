include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 102,
    elementary_divisors_chain = [[12], [5]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(12, 2), (60, 6)],
    d = 60,
    dlength = 3,
    out = "60_6",
    script_dir = @__DIR__,
)
