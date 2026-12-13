## ----setup, include=FALSE-----------------------------------------------------
knitr::opts_chunk$set(collapse = TRUE, comment = "#>")
library(ravel)

## ----data---------------------------------------------------------------------
before <- data.frame(id = 1:3, value = c(3, NA, 7))
after <- transform(before, value = c(3, 5, 7))
ravel_compare_data(before, after, keys = "id")$columns$value
ravel_data_health(before, keys = "id")$duplicate_keys
ravel_join_audit(before, data.frame(id = c(1, 1, 2)), by = "id")

## ----validation---------------------------------------------------------------
ravel_validation_code(
  list(value = list(not_missing = TRUE, min = 0)),
  object = "after", keys = "id"
)

## ----diagnostics--------------------------------------------------------------
fit <- lm(mpg ~ wt + hp, data = mtcars)
ravel_diagnose_model(fit)$computed

## ----reprex, eval=FALSE-------------------------------------------------------
# action <- ravel_stage_reprex(
#   "data$value + 'bad input'",
#   data = list(data = before), synthetic = TRUE,
#   error_pattern = "non-numeric argument", reduce = TRUE
# )
# action$payload$code
# result <- ravel_apply_action(ravel_approve_action(action))
# cat(result$report)

## ----evidence-----------------------------------------------------------------
action <- ravel_preview_code("mean(c(3, 5, 7))")
result <- ravel_run_code(action, approve = TRUE)
ref <- ravel_result_reference(action$id, "Mean value", inputs = list(values = c(3, 5, 7)))
ref$inline
ravel_report_check(list(ref), inputs = list(values = c(3, 5, 8)))$results[[1]]$status

## ----cost, eval=FALSE---------------------------------------------------------
# ravel_set_setting("model_prices", list(
#   "anthropic/your-model" = list(
#     input_per_million = 3, output_per_million = 15, currency = "USD"
#   )
# ))
# ravel_set_setting("max_request_cost", 0.10)
# ravel_set_setting("max_output_tokens", 1500L)

