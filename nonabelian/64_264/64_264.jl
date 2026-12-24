include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 108,
    elementary_divisors_chain = [[2, 2, 2, 2, 2], [2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(32, 51), (64, 264)],
    d = 64,
    dlength = 3,
    out = "64_264",
    script_dir = @__DIR__,
)
