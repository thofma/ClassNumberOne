include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 83,
    elementary_divisors_chain = [[6], [2, 2], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(6, 2), (24, 13), (48, 32)],
    d = 48,
    dlength = 4,
    out = "48_32",
    script_dir = @__DIR__,
)
