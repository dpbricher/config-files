# usage:
#   kctx
#     - lists all contexts
#   kctx [context] 
#     - set the current context to [context]
def kctx [context?: string] {
    if ($context | is-not-empty) {
        kubectl config use-context $context
    } else {
        kubectl config get-contexts
    }
}

# usage:
#   kns
#     - lists all available namespaces
#   kns [namespace]
#     - sets the default namespace for the current context to [namespace]
def kns [namespace?: string] {
    if ($namespace | is-not-empty) {
        kubectl config set-context --current --namespace $namespace
    } else {
        kubectl get -o custom-columns=NAME:.metadata.name --no-headers ns
        let current = (kubectl config view --minify -o jsonpath="{.contexts[0].context.namespace}")
        print $"--\ncurrent: ($current)"
    }
}
