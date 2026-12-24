include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_identification(;
    expo = 39,
    elementary_divisors_chain = [[4], [5]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(4, 1), (20, 1)],
    d = 20,
    dlength = 3,
    out = "20_1",
    script_dir = @__DIR__,
)
