include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 102,
    elementary_divisors_chain = [[20], [3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(20, 2), (60, 1)],
    d = 60,
    dlength = 3,
    out = "60_1",
    script_dir = @__DIR__,
)
