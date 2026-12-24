include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 133,
    elementary_divisors_chain = [[2, 8], [5]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(16, 5), (80, 32)],
    d = 80,
    dlength = 3,
    out = "80_32",
    script_dir = @__DIR__,
)
