
(in-package :readers)

#|
Hi Mike,

If I understand the assignment correctly, you wanted (1) the list of UNTDED elements that are used in INVOIC and also used as some WCO data element; and, (2) the list of UNTDED elements that are not in INVOIC (the 'B2B' elements). 

If I understand the assignment correctly, you wanted (1) the list INVOIC elements that are also used in the WCO data set; and (2) the list of INVOIC elements that are not used in the WCO data set. After looking at this for a while, I concluded that I can't calculate that perfectly, because the WCO data contains (in English language text) additional context information that you can't find just by looking at the UNTDED element. For example 

What I calculated might contain some things that 

For (1) a query found these:
(1000 1001 1004 1154 1156 1225 1373 3036 3039 3042 3148 3155 3164 3207 3224 3225 3227 3228 3229 3251 3412 4052 4053 4065 4215 4295 4405 4440 4441 5004 5153 5278 5286 5402 6345 7065 7102 7124 7365 7402 8028 8077 8169 8179 8212 8213 8260 8453 9213 9308)

At first glance I thought this must be wrong, because it doesn't have 2001 (date/time) in it. Of course INVOIC must have dates in it! But it turns out that INVOIC uses the segment DTM for all dates, and DTM is just the composite element C507 which consists of 2005/2380/2397. I suppose none of this matters much, since dates aren't anything special to B2G or B2B.

Here they are with names:
|#

(defparameter *untded-in-wco* '(1000 1001 1004 1154 1156 1225 1373 3036 3039 3042 3148 3155 3164 3207 3224 3225 3227 3228 3229 3251 3412 4052 4053 4065 4215 4295 4405 4440 4441 5004 5153 5278 5286 5402 6345 7065 7102 7124 7365 7402 8028 8077 8169 8179 8212 8213 8260 8453 9213 9308))

(defparameter *untded-not-in-wco* '(1056 1060 1082 1131 1153 1218 1220 1222 1227 1229 1230 1366 2005 2009 2151 2152 2379 2380 2475 3035 3045 3055 3124 3127 3128 3139 3153 3192 3194 3222 3223 3232 3233 3239 3285 3301 3413 3432 3433 3434 3436 3446 3453 4000 4043 4055 4183 4219 4221 4233 4276 4277 4279 4294 4343 4347 4400 4401 4403 4431 4435 4439 4447 4451 4453 4461 4465 4471 4517 5025 5118 5125 5152 5189 5213 5245 5249 5273 5279 5283 5284 5289 5305 5375 5379 5387 5388 5389 5393 5394 5419 5420 5463 5479 5482 5495 6060 6063 6064 6066 6069 6152 6154 6155 6162 6167 6311 6313 6314 6321 6341 6343 6347 6348 6411 6432 7008 7009 7064 7073 7075 7077 7081 7083 7085 7106 7130 7140 7143 7160 7161 7187 7224 7233 7273 7293 7294 7295 7297 7364 7383 7405 7511 8051 8053 8066 8067 8078 8092 8101 8126 8154 8155 8158 8178 8186 8211 8246 8249 8255 8273 8275 8281 8325 8339 8351 8364 8393 8395 8410 8457 8459 9302 9303 9649))

(defun mike-untded-in-wco ()
  "These are the UNTDED elements of INVOIC that are also found in the WCO data."
  (sort
   (remove-duplicates
    (append 
     (mapcar #'car
	     (lt-query (?elem)
		       '(and 
			 (edifact-msg-pos.segment INVOIC ?pos-1 ?segment-name)
			 (edifact-segment-pos.element ?segment-name ?pos-2 ?elem)
			 (wco-de.untded-id ?wco-id ?elem))))
     (mapcar #'car
	     (lt-query (?elem)
		       '(and 
			 (edifact-msg-pos.segment INVOIC ?pos-1 ?segment-name)
			 (edifact-segment-pos.composite ?segment-name ?pos-2 ?comp)
			 (edifact-segment-composite-i.subelement ?segment-name ?pos-3 ?i ?elem)
			 (wco-de.untded-id ?wco-id ?elem))))))
   #'<))

(defun mike-untded-not-in-wco ()
  "These are the UNTDED elements of INVOIC that are also found in the WCO data."
  (sort
   (set-difference 
    (remove-duplicates
     (append 
      (mapcar #'car
	      (lt-query (?elem)
			'(and 
			  (edifact-msg-pos.segment INVOIC ?pos-1 ?segment-name)
			  (edifact-segment-pos.element ?segment-name ?pos-2 ?elem))))
      (mapcar #'car
	      (lt-query (?elem)
			'(and 
			  (edifact-msg-pos.segment INVOIC ?pos-1 ?segment-name)
			  (edifact-segment-pos.composite ?segment-name ?pos-2 ?comp)
			  (edifact-segment-composite-i.subelement ?segment-name ?pos-3 ?i ?elem))))))
    *untded-in-wco*)
   #'<))


(defun mike-wco-elem-using (untded-id)
  "These are the WCO data elements that use the argument untded element."
  (sort 
   (mapcar #'car
	   (lt-query (?wco-id)
		     `(wco-de.untded-id ?wco-id ,untded-id)))
   #'<))

(defun show-untded-usage ()
  (loop for wco-id from 1 to 264 
	for untded-id = (third (trie-query `(wco-de.untded-id ,wco-id ?untded-id)))
	when (member untded-id *untded-in-wco*)
	do (format t "~% ~3,A ~5,A ~45,A ~A" wco-id untded-id 
		   (third (trie-query `(wco-de.element-name ,wco-id ?name)))
		   (third (trie-query `(wco-de.untded-name ,wco-id ?name))))))

(defun show-untded-non-usage-of-wco ()
  (loop for untded-id in *untded-not-in-wco*
	do (format t "~% ~5,A ~A" untded-id 
		   (third (trie-query `(edifact-element.name ,untded-id ?name))))))



