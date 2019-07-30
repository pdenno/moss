(in-package :xml-parser)

;;; POD This doesn't run when compiled.
(eval-when (:compile-toplevel :load-toplevel :execute)
  (defMethod document-parser ((stream stream) &rest args
                            &key
                            ((:ignore-whitespace *ignore-whitespace*) *ignore-whitespace*)
                            ((:verbose-qnames *verbose-qnames*) *verbose-qnames*)
                            ((:verbose *xml-verbose*) *xml-verbose*)
                            encoding
                            &allow-other-keys
                            &aux
                            ;; isolate the declarations for each physical entity branch
                            ;; higher-level definitions contribute to lower ones, but
                            ;; separate branches are isolated.
                            (*entity-declarations* *entity-declarations*))
  ;; this had to be nested in order to permit the reference to args
  ;; note that the document container is not generated dependant on the construction context.
  ;; the present implementation expects to be able to expand entities and uses the document to
  ;; bind the definitions. the document itself can be specialized via its class parameter.
  (destructuring-bind (&key
                       ;; if this is the outermost invocation, instantiate a context document
                       ((:document *document*) (or *document* (apply #'make-parse-document args)))
                       ((:construction-context *construction-context*)
                        (construct-construction-context
                         *construction-context* *document*))
                       &allow-other-keys)
                      args
    ;; check settings for name handling
    (with-parse-environment (stream :encoding encoding)
      ;; bind the document parsetable, as a default to ensure a minimal lexical context
      (with-parsetable |Document|
        (multiple-value-bind (result index complete)
                             (apply #'|Document-Parser|
                                    bnfp::*atn-input
                                    args)
          ;; (break)
          (if complete
            (values result index)
            (xml-error 'incomplete-parse :result result))))))))

