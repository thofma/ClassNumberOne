include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 102,
    elementary_divisors_chain = [[15], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(15, 1), (60, 9)],
    d = 60,
    dlength = 3,
    out = "60_9",
    script_dir = @__DIR__,
)
