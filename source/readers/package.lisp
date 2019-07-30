
(in-package :cl-user)

;;; Most things exported are the 'atoms' of trie queries, for use in the views package.

(defpackage :readers
  (:use :cl :pod-utils :trie :edi)
  (:export read-wco wco-data-element wco-de.untded-id wco-de.untded-name
	   wco-de.element-name wco-de.element-description wco-de.im1-mandate
	   wco-de.im12-mandate wco-de.im22-mandate wco-de.ex1-mandate wco-de.ex12-mandate
	   wco-de.ex22-mandate wco-de.cri-mandate wco-de.cre-mandate wco-de.conv-mandate
	   wco-de.trt-mandate wco-de.im1-cardinality wco-de.im12-cardinality 
	   wco-de.im22-cardinality wco-de.ex1-cardinality wco-de.ex12-cardinality
	   wco-de.ex22-cardinality wco-de.cri-cardinality wco-de.cre-cardinality
	   wco-de.conv-cardinality wco-de.trt-cardinality wco-de.class wco-de.synonyms
	   wco-de.format 

	   read-wco-moss-comments wco-de.moss-comment wco-de.moss-classification

	   ;; predicate symbols

	   msg msg-pos.segment msg-pos.description msg-pos.segment-title msg-pos.cardinality
	   segment-group segment-group.pos segment-group.description msg-pos.status
	   segment-group.cardinality segment-group.c/m msg-pos.depth-string
	   segment.cardinality segment.status segment msg-pos.depth
	   segment-pos.element segment-pos.status segment-pos.cardinality 
	   segment-pos.composite 
	   segment-pos.format composite composite.description segment-composite 
	   segment-composite-i.subelement segment-composite-i.status segment-composite-i.format 
	   segment-pos.cardinality element element.name 
	   element.change-status element.description element.format element.note 
	   element.code-value-name element.code-value-description 
	   element.code-value.change-status segment.name segment.description
           msg.name nested-in functional-text application-text principles-text x12-edifact
	   segment-group.status element.min-field element.max-field element-code-value.desc
	   segment-group.name segment-group.cardinality
	   segment.syntax-note segment.semantic-note segment.comment 
	   composite-pos.element composite-pos.status



	   read-edifact edifact-seg-p edifact-group-p
	   edifact-seg-p edifact-group-p edifact-elem-p edifact-composite-p
	   ;edifact-functional-text edifact-application-text edifact-principles-text x12-edifact
	   edifact-elem-all-usage edifact-alphanumeric-p edifact-numeric-p edifact-field-length

	   read-x12 x12-p
#|	   x12-msg x12-msg.name x12-msg-pos.segment  x12-msg-pos.description  x12-msg-pos.status
	   x12-msg-pos.cardinality  x12-msg-pos.depth x12-functional-text
	   x12-msg-segment-group x12-msg-segment-group.pos x12-msg-segment-group.cardinality 
	   x12-msg-segment-group.depth x12-segment x12-segment.name x12-segment-pos.element
	   x12-segment-pos.status x12-segment.syntax-note x12-segment.semantic-note x12-segment.comment
	   x12-element x12-element.name x12-element.description x12-element-code-value.desc
	   x12-element.format x12-element.min-field x12-element.max-field
	   x12-composite-pos.element x12-composite-pos.status x12-msg-segment-group.name
	   x12-segment-pos.composite x12-composite.description
|#
	   x12-nested-in 
	   x12-message-positions x12-group-p x12-seg-p x12-composite-p x12-elem-p 
	   x12-message-max-depth

	   read-untded untded-data-element untded-data-element.name untded-data-element.desc
	   untded-data-element.repr untded-data-element.old-name untded-data-element.business-terms 
	   untded-data-element.notes untded-data-element.bridges untded-data-element.change-indicator

	   read-status-codes
	   status-code status-code-superclass status-code-p-order status-code-instance code-val 
	   status-code.name status-code.desc

	   read-moss-bp bp-actor-order bp-current bp-future bp-action
	   bp-receives-edi bp-creates-edi bp-receives-paper bp-creates-paper bp-receives-edi 
	   bp-creates-edi bp-receives-edi bp-creates-edi bp-receives-paper bp-creates-paper 
	   bp-creates-track bp-actor 
	   bp-supplier bp-3pl bp-inland-foreign-carrier bp-freight-forwarder bp-consolidation-center
	   bp-export-customs bp-port-of-departure bp-ocean-carrier-departure bp-ocean-carrier-arrival
	   bp-import-customs bp-port-of-arrival bp-transit-carrier bp-customs-broker/service-provider
	   bp-deconsolidation-center bp-inland-carrier bp-deconsolidation-center

	   ;; mig-reader (edifact/post-process needs all this stuff)
	   *container-plans* read-all-data-matrix-messages toplevel-read-dm pos-in-msg find-container
	   msg-ctr sgrp-ctr segm-ctr comp-ctr de-ctr container first-segment sg-num just-type *containers*
           sort-containers container-sort-fn containing-segm-ctr pos-in-seg pos-in-celem tag
	   edi-trigger-segment restriction path-to
           edipath-string edi-trie-query edi-trie-query-all k2s edifact-seq-num-nesting elem-num
	   de-content sg-qualifiers instance-qualifiers object-name write-example-ISO-9735 ctr-id
	   pretty-name *moss-message-types* msg-type-type example-xml-dsp
	   write-all-example-edi))
	   

(in-package :readers)
(list 'content 'nesting 'parent)

  








