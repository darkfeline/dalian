PYTHON    ?= python3
INDEX     ?= INDEX.md
GENERATOR := generate_index.py
SKILLS    := $(sort $(wildcard */SKILL.md))

.PHONY: all index check clean

all: index

index:
	$(PYTHON) $(GENERATOR) -o $(INDEX) .

$(INDEX): $(SKILLS) $(GENERATOR)
	$(PYTHON) $(GENERATOR) -o $@ .

check:
	$(PYTHON) $(GENERATOR) -c $(INDEX) .

clean:
	rm -f $(INDEX)
