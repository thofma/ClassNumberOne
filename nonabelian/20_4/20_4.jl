include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 39,
    elementary_divisors_chain = [[2, 2], [5]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 2), (20, 4)],
    d = 20,
    dlength = 3,
    out = "20_4",
    script_dir = @__DIR__,
)
