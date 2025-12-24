.PHONY: lint-batch
lint-batch:
	python -m blinter WINFILES --summary --severity
