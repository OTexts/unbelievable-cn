# make, make html  render the HTML book into _book/
# make pdf         (this book has no PDF version)
# make all         render every version of the book
# make preview     preview the HTML book, re-rendering on save
# make update      update the otexts extension
# make deploy      render the HTML book and upload it to otexts.com
# make clean       remove the rendered book

source_files := $(wildcard *.qmd)
resources    := $(wildcard figures/*)
shared_deps  := unbelievable.scss favicon.ico .htaccess _quarto.yml $(wildcard _extensions/OTexts/otexts/*)

.PHONY: default all html pdf preview update deploy clean

default: html

all: html

html: _book/.built

_book/.built: $(source_files) $(resources) $(shared_deps)
	quarto render --to otexts-html
	touch $@

preview:
	quarto preview --to otexts-html

update:
	quarto update extension OTexts/quarto-otexts --no-prompt

deploy: html
	rsync -zrvc --delete -e 'ssh -p 18765' _book/ u192-zw4zvui1lqsb@ssh.otexts.com:www/otexts.com/public_html/unbelievable-cn
	touch .deployed

clean:
	rm -rf _book
