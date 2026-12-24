include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 83,
    elementary_divisors_chain = [[4, 4], [3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(16, 2), (48, 11)],
    d = 48,
    dlength = 3,
    out = "48_11",
    script_dir = @__DIR__,
)
