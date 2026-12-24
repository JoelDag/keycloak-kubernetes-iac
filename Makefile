.PHONY: demo demo-test demo-clean check
demo demo-test demo-clean:
	@bash examples/kind/demo.sh $@
check:
	@bash scripts/check.sh
