function filter_by_logging_label(tag, timestamp, record)
    local attrs = record["attrs"]
    if not attrs then
        return -1, timestamp, record
    end
    
    local app_logging = attrs["app.logging"]
    
    if app_logging == "true" then
        -- Extract labels for Loki | victoriousLogs
        record["app_name"] = attrs["app.name"] or "unknown"
        -- record["app_type"] = attrs["app.type"] or "unknown"
        -- record["app_environment"] = attrs["app.environment"] or "unknown"
        -- record["app_team"] = attrs["app.team"] or "unknown"
        -- record["app_version"] = attrs["app.version"] or "unknown"
        -- record["container_name"] = attrs["tag"] or "unknown"
        -- record["container_id"] = tag:match("docker%.([a-f0-9]+)") or "unknown"
        
        return 1, timestamp, record
    else
        return -1, timestamp, record
    end
end