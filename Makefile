ARGS := $(wordlist 2,$(words $(MAKECMDGOALS)),$(MAKECMDGOALS))
PARAM1 := $(word 1,$(ARGS))

.PHONY: create-rs
.SILENT:

create-rs:
	tctl create -f ${PARAM1}
	
RS=$(shell tctl apps ls | awk 'NR >2 {print $$2}')
rm-app-rs:
	@for i in ${RS}; do \
		echo "Delete apps: $$i"; \
		tctl rm apps/$$i; \
	done

bot-add-mcp-role:
	tctl bots update example --add-roles mcp-sever-role