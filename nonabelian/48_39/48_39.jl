include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 83,
    elementary_divisors_chain = [[2, 2, 2], [6]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(8, 5), (48, 39)],
    d = 48,
    dlength = 3,
    out = "48_39",
    script_dir = @__DIR__,
)
