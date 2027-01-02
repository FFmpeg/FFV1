VERSION := 23
STATUS := draft-
OUTPUT := $(STATUS)ietf-cellar-ffv1-$(VERSION)

VERSION-v4 := 23
STATUS-v4 := draft-
OUTPUT-v4 := $(STATUS-v4)ietf-cellar-ffv1-v4-$(VERSION-v4)

$(info RFC rendering has been tested with mmark version 2.2.8, xml2rfc 2.32.0, xmlstarlet 1.6.1, pandoc 1.19.2.1, pdfcrop v1.38, and pdf2svg 0.2.3, please ensure these are installed and recent enough.)

all: $(OUTPUT).html $(OUTPUT).txt $(OUTPUT).xml $(OUTPUT-v4).html $(OUTPUT-v4).txt $(OUTPUT-v4).xml

$(OUTPUT).md: ffv1.md 
	cat rfc_frontmatter.md "$<" rfc_backmatter.md | grep -v "^AART:" | grep -v "^SVGC" | grep -v "{V4}" | sed "s|^AART:||g;s|{V3}||g;s|SVGI:||g;s|@BUILD_DATE@|$(shell date +'%F')|" > $(OUTPUT).md

$(OUTPUT-v4).md: ffv1.md 
	cat rfc_frontmatter.md "$<" rfc_backmatter.md | grep -v "^AART:" | grep -v "^SVGC" | grep -v "{V3}" | sed "s|^AART:||g;s|{V4}||g;s|SVGI:||g;s|@BUILD_DATE@|$(shell date +'%F')|" > $(OUTPUT-v4).md

%.xml: %.md mmark.version-ok xmlstarlet.version-ok pdfcrop.version-ok
	bash makesvg
	mmark "$<" | sed 's|<date year="undated"></date>|<date>undated</date>|g' > "$@"
	xmlstarlet edit --inplace --insert "/rfc" --type attr -name sortRefs -v "true" "$@"
	bash svg2src "$@"

%.html: %.xml xml2rfc.version-ok
	xml2rfc --html --v3 "$<" -o "$@"

%.txt: %.xml xml2rfc.version-ok
	xml2rfc --v3 "$<" -o "$@"

clean:
	rm -f ffv1.pdf ffv1-v4.pdf ffv1.html ffv1-v4.html draft-ietf-cellar-ffv1-* merged_* mmark.version-ok xml2rfc.version-ok xmlstarlet.version-ok pdfcrop.version-ok

define check-version
version=$$($(1) --version) || { \
    printf '$(1) --version failed (exit %s)\n' "$$?" >&2; exit 1; \
}; \
version=$$(printf '%s\n' "$$version" | sed '$(4)s/\.\([0-9][0-9]\)/\1/g;s/\./0/g') || { \
    printf '$(1) version filter failed (exit %s)\n' "$$?" >&2; exit 1; \
}; \
test "$${version}0" -ge $(3) || { \
    echo $(1) version $(2) or later is required; exit 1; \
}; \
touch "$@"
endef

mmark.version-ok:
	$(call check-version,mmark,2.2.8,202080,)

xml2rfc.version-ok:
	$(call check-version,xml2rfc,2.32.0,232000,s/.* //g;)

xmlstarlet.version-ok:
	$(call check-version,xmlstarlet,1.6.1,106010,1!d;)

pdfcrop.version-ok:
	$(call check-version,pdfcrop,1.38,1380,s/.* v//;)
