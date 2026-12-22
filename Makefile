USER_CODEX_DIR := $(or $(CODEX_HOME),$(HOME)/.codex)
ESSENTIALS_AGENTS := $(wildcard plugins/essentials/agents/*.md)

USER_PI_DIR := $(or $(PI_CODING_AGENT_DIR),$(HOME)/.pi/agent)

agent_to_toml = awk -v name=$(basename $(notdir $(1))) -v models=plugins/scripts/models.tsv -f plugins/scripts/agent-to-toml.awk $(1)

.PHONY: install install-codex install-pi

install: install-codex install-pi

# Convert every agent once before writing, so a failure leaves the installed agents unchanged.
install-codex:
	@$(foreach f,$(ESSENTIALS_AGENTS),$(call agent_to_toml,$(f)) > /dev/null || exit 1;)
	mkdir -p $(USER_CODEX_DIR)/agents
	$(foreach f,$(ESSENTIALS_AGENTS),$(call agent_to_toml,$(f)) > $(USER_CODEX_DIR)/agents/$(basename $(notdir $(f))).toml || exit 1;)

install-pi:
	rm -rf $(USER_PI_DIR)/skills/essentials
	mkdir -p $(USER_PI_DIR)/skills/essentials
	tar -C plugins/essentials/skills -cf - . | tar -C $(USER_PI_DIR)/skills/essentials -xf -
