PDF_SOURCES = $(wildcard *.pdf)
GENERATED_PS = $(PDF_SOURCES:.pdf=.$(EXT))
.PHONY: start

start: $(GENERATED_PS)
# 	$(GS) -dNOPAUSE -dBATCH -dPDFR_DEBUG=true $< src/pdf.ps


%.docx:%.pdf
	$(GS) -q -sDEVICE=docxwrite -o $@ $<
	@echo convert as $@ from $<
%.txt:%.pdf
	$(GS) -q -sDEVICE=txtwrite -o $@ $<
	@echo convert as $@ from $<
%.ps:%.pdf
	$(GS) -q -sDEVICE=ps2write -dlanguagelevel=3 -o $*.%d.ps $<
	@echo convert as $@ from $<
%.eps:%.pdf
	$(GS) -sDEVICE=eps2write -o $*.%d.eps $<
	@echo convert as $@ from $<

