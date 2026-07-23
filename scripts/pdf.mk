.PHONY: start
input = $(wildcard *.pdf)
result = $(input:.pdf=.json)

start: $(result)

%.json:%.pdf $(STRING) $(DICT) $(JSON)
	$(GS) -q -dlanguagelevel=2 -sDEVICE=nullpage --permit-file-read=$< --permit-file-write=*.bin -dBATCH $(STRING) $(DICT) $(JSON) -c "($<) pdf2dict convertToJson" | jq . >$@
# 	$(GS) -q -dlanguagelevel=2 -sDEVICE=nullpage --permit-file-read=$< --permit-file-write=*.bin -dBATCH $(STRING) $(DICT) $(JSON) -c "($<) pdf2dict"

	@echo Converted $*.pdf to $@