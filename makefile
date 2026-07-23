
MKDIR=$(dir $(realpath $(lastword $(MAKEFILE_LIST))))
pdf:
	$(MAKE) GS=gswin64c "STRING=$(MKDIR)lib/string.ps" "DICT=$(MKDIR)lib/pdf2dict.ps" "JSON=$(MKDIR)lib/json.ps" -f "$(MKDIR)scripts/pdf.mk" -C .assets start
# 	echo $(MKDIR) 
convert:
	$(MAKE) EXT=txt GS=gswin64c -f "$(MKDIR)scripts/convert.mk" -C .assets start

clean:
	del .assets\\*.json
	del .assets\\*.docx
	del .assets\\*.bin
	del .assets\\*.txt