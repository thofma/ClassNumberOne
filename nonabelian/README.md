# Nonabelian searches

Run each group script from `Public` as before, for example:

```bash
julia +1.12 --proj=. nonabelian/64_180/64_180.jl
```

Each standard group script contains its original search parameters and calls a
shared implementation in `../nonabelian_search.jl`. Input databases, output
paths, batch commands and the refusal to overwrite existing results are
unchanged. `script_generator_generator.jl` now emits these short scripts.

The original scripts contained three search variants. They remain separate to
preserve their existing function calls, arguments and check order:

- `run_search_with_identification`: normality check and `find_small_group`.
- `run_search`: exact `_is_small_group` test.
- `run_search_with_relative_group`: the existing relative group filter and
  automorphism reuse path, currently used by `64_180` and the generator template.

Shared database locks use `../cache_lock.jl`. It polls Julia's nonblocking
`trymkpidlock` API once per second, so it works when NFS misses file deletion
notifications. It retains the existing pidfile format and releases the lock
when the callback returns or throws. It does not expire or remove another
process's lock. The searches under `96/` use the same locking helper.

The mathematical helpers in `../field_search_support.jl` are unchanged. Groups
still run independently; this refactor does not introduce a combined batch
search.
