include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 32,
    elementary_divisors_chain = [[2, 2], [4]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 2), (16, 7)],
    d = 16,
    dlength = 3,
    out = "16_7",
    script_dir = @__DIR__,
)
