include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 121,
    elementary_divisors_chain = [[18], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(18, 2), (72, 16)],
    d = 72,
    dlength = 3,
    out = "72_16",
    script_dir = @__DIR__,
)
