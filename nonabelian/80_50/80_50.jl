include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 133,
    elementary_divisors_chain = [[2, 2, 4], [5]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(16, 10), (80, 50)],
    d = 80,
    dlength = 3,
    out = "80_50",
    script_dir = @__DIR__,
)
