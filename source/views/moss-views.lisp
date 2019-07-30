
;;; Copyright (c) 2007, Peter Denno.  All rights reserved.

;;; Redistribution and use in source and binary forms, with or without
;;; modification, are permitted provided that the following conditions
;;; are met:

;;;   * Redistributions of source code must retain the above copyright
;;;     notice, this list of conditions and the following disclaimer.

;;;   * Redistributions in binary form must reproduce the above
;;;     copyright notice, this list of conditions and the following
;;;     disclaimer in the documentation and/or other materials
;;;     provided with the distribution.

;;; THIS SOFTWARE IS PROVIDED BY THE AUTHOR 'AS IS' AND ANY EXPRESSED
;;; OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
;;; WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
;;; ARE DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY
;;; DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
;;; DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE
;;; GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
;;; INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY,
;;; WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING
;;; NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
;;; SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.

(in-package :views)

;;; /moss/moss-views
(defun moss-views ()
  (app-page-wrapper (:menu (sidebox-menu '(:root :moss-views)))
    (:h1 "MOSS Views")
    "The MOSS Views are views that center on the work products of the MOSS project, 
     whereas the other views (WCO, EDIFACT, UNTDED) are views of standards, annotated
     with notes from the MOSS project." (:p) "The MOSS views are:"
    (:ul
      (:li (:strong "MOSS Data Matrix") " - that describes the properties identified
        as essential to driving the business process, and a mapping of these properties
        to messages used in the supply chain.")
      (:li (:strong "MOSS Conceptual Model") " - that describes objects and relationships
        in the domain of off-shore supply chains. This view is provided as UML class diagrams, 
        and can be found in the " (:a :href "/moss/repository" "Proof-of-Concept Repository")".")
      (:li (:strong "MOSS Current / Future State Matrix") " - that describes the 
        current and future state messaging responsibilities of each party, and provides
        links to describe recommended message information content.")
      (:li (:strong "MOSS Recommended Process View") " - that describes, by 
        means of an activity diagram, the process and message flow in the 
        MOSS recommended business process." 
	(:br) (:strong " (Not yet implemented)")))))

