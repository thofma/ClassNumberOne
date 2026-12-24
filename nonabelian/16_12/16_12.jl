include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 32,
    elementary_divisors_chain = [[2, 2, 2], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 5), (16, 12)],
    d = 16,
    dlength = 3,
    out = "16_12",
    script_dir = @__DIR__,
)
