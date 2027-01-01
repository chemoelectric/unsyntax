# Copyright © Barry Schwartz (2026).

# This file is part of unsyntax.

# Permission is hereby granted, free of charge, to any person
# obtaining a copy of this software and associated documentation files
# (the "Software"), to deal in the Software without restriction,
# including without limitation the rights to use, copy, modify, merge,
# publish, distribute, sublicense, and/or sell copies of the Software,
# and to permit persons to whom the Software is furnished to do so,
# subject to the following conditions:

# The above copyright notice and this permission notice (including the
# next paragraph) shall be included in all copies or substantial
# portions of the Software.

# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
# EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
# MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
# NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS
# BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN
# ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
# CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.

#
# CHICKEN reader extension for syntax-case syntax.
#
SYNTAX_CASE_READER_DIR = $(top_builddir)/src/chicken
SYNTAX_CASE_READER = $(SYNTAX_CASE_READER_DIR)/syntax-case-reader.so
$(SYNTAX_CASE_READER): src/chicken/syntax-case-reader.scm
	$(MKDIR_P) $(SYNTAX_CASE_READER_DIR) && \
	$(csc) -shared -O2 -d1 \
	       $(srcdir)/src/chicken/syntax-case-reader.scm \
	       -o $(SYNTAX_CASE_READER)-t && \
	       mv $(SYNTAX_CASE_READER)-t $(SYNTAX_CASE_READER)
CLEANFILES += $(SYNTAX_CASE_READER)

$(BUILD_STDLIBS_DIR)/build-stdlibs: \
		$(BUILD_STDLIBS_DIR)/build-stdlibs.egg \
		$(build_stdlibs_sources) \
		$(SYNTAX_CASE_READER)
	(cd $(BUILD_STDLIBS_DIR) && $(chicken_install) -n)
BUILD_STDLIBS_DIR = $(top_builddir)/src/chicken/build-stdlibs
CLEANFILES += $(BUILD_STDLIBS_DIR)/*.{o,so,link,import.scm}
CLEANFILES += $(BUILD_STDLIBS_DIR)/build-stdlibs.{build,install}.sh
CLEANFILES += $(BUILD_STDLIBS_DIR)build-stdlibs
DISTCLEANFILES += $(BUILD_STDLIBS_DIR)/build-stdlibs.egg

$(BUILD_STDLIBS_DIR)/build-stdlibs.egg: \
	$(top_srcdir)/src/chicken/build-stdlibs/build-stdlibs.egg.in

build_stdlibs_sources = \
  $(abs_top_srcdir)/src/build-stdlibs.scm \
  $(abs_top_builddir)/src/unsyntax/config.sld \
  $(abs_top_srcdir)/src/chicken/srfi-162/srfi/128/162-impl.scm \
  $(abs_top_srcdir)/src/unsyntax/bootstrap.sld \
  $(abs_top_srcdir)/src/unsyntax/bootstrap.scm \
  $(abs_top_srcdir)/src/unsyntax/core-procedures.sld \
  $(abs_top_srcdir)/src/unsyntax/runtime.sld \
  $(abs_top_srcdir)/src/unsyntax/stdlibs/runtime.scm \
  $(abs_top_srcdir)/src/unsyntax/stdlibs/runtime-exports.scm \
  $(abs_top_srcdir)/src/unsyntax/chicken-cond.sld \
  $(abs_top_srcdir)/src/unsyntax/scheme.sld \
  $(abs_top_srcdir)/src/unsyntax/scheme.scm \
  $(abs_top_srcdir)/src/unsyntax/program.sld \
  $(abs_top_srcdir)/src/unsyntax/program.scm \
  $(abs_top_srcdir)/src/unsyntax/expand.sld \
  $(abs_top_srcdir)/src/unsyntax/expand.scm \
  $(abs_top_srcdir)/src/unsyntax/expander.sld \
  $(abs_top_srcdir)/src/unsyntax/expander/expand.scm \
  $(abs_top_srcdir)/src/unsyntax/expander/macro.scm \
  $(abs_top_srcdir)/src/unsyntax/expander/library-manager.scm \
  $(abs_top_srcdir)/src/unsyntax/expander/cond-expand.scm \
  $(abs_top_srcdir)/src/unsyntax/expander/core-bindings.scm \
  $(abs_top_srcdir)/src/unsyntax/expander/core-syntax.scm \
  $(abs_top_srcdir)/src/unsyntax/expander/core-forms.scm \
  $(abs_top_srcdir)/src/unsyntax/expander/core-transformers.scm \
  $(abs_top_srcdir)/src/unsyntax/expander/syntax-case.scm \
  $(abs_top_srcdir)/src/unsyntax/expander/auxiliary-syntax.scm \
  $(abs_top_srcdir)/src/unsyntax/expander/primitives.scm \
  $(abs_top_srcdir)/src/unsyntax/expander/eval.scm \
  $(abs_top_srcdir)/src/unsyntax/builder.sld \
  $(abs_top_srcdir)/src/unsyntax/builder.scm \
  $(abs_top_srcdir)/src/unsyntax/backend.sld \
  $(abs_top_srcdir)/src/unsyntax/backend.scm \
  $(abs_top_srcdir)/src/unsyntax/interface.sld \
  $(abs_top_srcdir)/src/unsyntax/interface.scm \
  $(abs_top_srcdir)/src/unsyntax/store.sld \
  $(abs_top_srcdir)/src/unsyntax/store/store.scm \
  $(abs_top_srcdir)/src/unsyntax/store/library-table.scm \
  $(abs_top_srcdir)/src/unsyntax/store/context.scm \
  $(abs_top_srcdir)/src/unsyntax/library-locator.sld \
  $(abs_top_srcdir)/src/unsyntax/library-locator.scm \
  $(abs_top_srcdir)/src/unsyntax/read-syntax.sld \
  $(abs_top_srcdir)/src/unsyntax/read-syntax.scm \
  $(abs_top_srcdir)/src/unsyntax/syntactic-closure.sld \
  $(abs_top_srcdir)/src/unsyntax/syntactic-closure.scm \
  $(abs_top_srcdir)/src/unsyntax/identifier.sld \
  $(abs_top_srcdir)/src/unsyntax/identifier.scm \
  $(abs_top_srcdir)/src/unsyntax/rib.sld \
  $(abs_top_srcdir)/src/unsyntax/rib.scm \
  $(abs_top_srcdir)/src/unsyntax/auxiliary-syntax.sld \
  $(abs_top_srcdir)/src/unsyntax/auxiliary-syntax.scm \
  $(abs_top_srcdir)/src/unsyntax/syntax.sld \
  $(abs_top_srcdir)/src/unsyntax/syntax.scm \
  $(abs_top_srcdir)/src/unsyntax/error.sld \
  $(abs_top_srcdir)/src/unsyntax/error.scm \
  $(abs_top_srcdir)/src/unsyntax/source-port.sld \
  $(abs_top_srcdir)/src/unsyntax/source-port.scm \
  $(abs_top_srcdir)/src/unsyntax/source-location.sld \
  $(abs_top_srcdir)/src/unsyntax/source-location.scm \
  $(abs_top_srcdir)/src/unsyntax/library.sld \
  $(abs_top_srcdir)/src/unsyntax/library.scm \
  $(abs_top_srcdir)/src/unsyntax/features.sld \
  $(abs_top_srcdir)/src/unsyntax/features.scm \
  $(abs_top_srcdir)/src/unsyntax/command-line.sld \
  $(abs_top_srcdir)/src/unsyntax/command-line.scm \
  $(abs_top_srcdir)/src/unsyntax/variable.sld \
  $(abs_top_srcdir)/src/unsyntax/variable.scm \
  $(abs_top_srcdir)/src/unsyntax/transformer.sld \
  $(abs_top_srcdir)/src/unsyntax/transformer.scm \
  $(abs_top_srcdir)/src/unsyntax/gensym.sld \
  $(abs_top_srcdir)/src/unsyntax/gensym.scm \
  $(abs_top_srcdir)/src/unsyntax/symbol.sld \
  $(abs_top_srcdir)/src/unsyntax/symbol.scm \
  $(abs_top_srcdir)/src/unsyntax/uuid.sld \
  $(abs_top_srcdir)/src/unsyntax/uuid.scm \
  $(abs_top_srcdir)/src/unsyntax/unicode.sld \
  $(abs_top_srcdir)/src/unsyntax/unicode.scm \
  $(abs_top_srcdir)/src/unsyntax/position.sld \
  $(abs_top_srcdir)/src/unsyntax/position.scm \
  $(abs_top_srcdir)/src/unsyntax/program-name.sld \
  $(abs_top_srcdir)/src/unsyntax/program-name.scm \
  $(abs_top_srcdir)/src/unsyntax/source-location.sld \
  $(abs_top_srcdir)/src/unsyntax/source-location.scm \
  $(abs_top_srcdir)/src/unsyntax/syntax-object.sld \
  $(abs_top_srcdir)/src/unsyntax/syntax-object.scm \
  $(abs_top_srcdir)/src/unsyntax/syntax-object/chicken-declarations.scm \
  $(abs_top_srcdir)/src/unsyntax/version-etc.sld \
  $(abs_top_srcdir)/src/unsyntax/version-etc.scm \
  $(abs_top_srcdir)/src/unsyntax/define-record-type.sld \
  $(abs_top_srcdir)/src/unsyntax/define-record-type.scm \
  $(abs_top_srcdir)/src/unsyntax/assert.sld \
  $(abs_top_srcdir)/src/unsyntax/debug.sld \
  $(abs_top_srcdir)/src/unsyntax/eval.sld \
  $(abs_top_srcdir)/src/chicken/srfi-59/srfi-59.scm \
  $(abs_top_srcdir)/src/chicken/srfi-111/srfi-111.scm
