import FileWatching

"""Run `f()` under a pidfile lock, polling so NFS notifications are not required."""
function with_cache_lock(f, path; poll_interval = 1.0)
    lock = FileWatching.trymkpidlock(path)
    if lock === false
        @info "Waiting for shared cache lock" path
    end
    while lock === false
        sleep(poll_interval)
        lock = FileWatching.trymkpidlock(path)
    end
    try
        return f()
    finally
        close(lock)
    end
end
