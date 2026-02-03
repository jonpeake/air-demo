# # Auto-indents
# data |>
# select(foo) |>
# filter(bar) |>
# mutate(baz) |>
# summarise(foo)

# # White space
# 1+2:3*(4/5)
# foo <- function(bar=1,baz=2) list(bar,baz)

# # Line breaks
# list(foo,
# bar)

# list(
# foo, bar)

# data |>
# select(foo) |> filter(!bar)

# # Autobracing
# if (condition)
#   a

# for (i in 1:5) x <- x + i

# fn <- function(a, b)
#   a + b

# if (condition) a else { b }

# fn <- function(x) {
#   if (condition) stop("oh no")
#   if (condition) return(1)
#   if (condition) x <- 1
#   x + 1
# }

# Skipping formatting
## fmt: skip
# list(
#   dollar = "USA",
#   yen    = "Japan",
#   yuan   = "China"
# )

# # This skips formatting for `tribble()` and its arguments
# # fmt: skip
# tribble(
#   ~x, ~y,
#    1,  2,
# )

# # This skips formatting for `graph_from_literal()` and its arguments,
# # retaining the formatting of the domain specific language
# # fmt: skip
# igraph::graph_from_literal(Alice +--+ Bob)
