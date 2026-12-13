function kube-all
    set namespace ""

    # Check if we have any arguments
    if test (count $argv) -gt 0
        for i in (seq 1 (count $argv))
            if test $argv[$i] = "-n"
                # Make sure we have a value after -n
                if test $i -lt (count $argv)
                    set namespace $argv[(math $i + 1)]
                end
            end
        end
    end

    if test -z "$namespace"
        set namespace (kubectl config view --minify --output 'jsonpath={..namespace}')
        if test -z "$namespace"
            set namespace "default"
        end
    end

    for resource in (kubectl api-resources --verbs=list --namespaced -o name)
        kubecolor get $resource --show-kind --ignore-not-found -n $namespace
    end
end
