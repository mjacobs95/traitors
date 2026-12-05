PYTHON := .venv/bin/python

.PHONY: install run reset

install:
	uv venv --python 3.12 .venv
	uv pip install --python $(PYTHON) -r requirements.txt

run:
	$(PYTHON) app.py

reset:
	@$(PYTHON) -c "import json; f='players.json'; d=json.load(open(f)); [x.update(status='active', shielded=False) for x in d]; json.dump(d, open(f,'w'), indent=2)"
	@$(PYTHON) -c "import json; json.dump({'stage': 'T1'}, open('game_state.json','w'), indent=2)"
	@echo "All players reset to active; stage reset to Task 1."
