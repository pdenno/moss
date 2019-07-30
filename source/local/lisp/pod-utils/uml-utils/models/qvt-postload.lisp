
(in-package :qvt)

(defmethod print-object ((obj |RelationDomain|) stream)
  (with-slots (|rootVariable| |typedModel| mof:|owner|) obj
    (if (and |rootVariable| |typedModel| mof:|owner|)
	(format stream "<~A:RelationDomain ~A:~A (~A)>"
		(mofi:model-name (mof:%of-model obj))
		(mofi:nickname |typedModel|) 
		|rootVariable|
		(mof:%name mof:|owner|))
	(call-next-method))))

