

(in-package :views)

(defun tools-homepage ()
  (app-page-wrapper (:menu (sidebox-menu '(:root :reference-views :tools)))
   (:h1 "Tools")
   "These pages provide the following tools to aid software developers working
    to implement the MOSS recommendation:
   <ul>
    <li>A <a href='/moss/tools/search'>tool</a> to search EDI message specs for text strings</li>
    <li>A <a href='/moss/tools/rec24'>classification</a> of CEFACT Rec 24 Trade and Transport codes</li>
  </ul>"))
  
