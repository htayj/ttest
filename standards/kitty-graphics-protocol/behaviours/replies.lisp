(behaviour :id kitty-graphics-protocol/graphics/query-rgb-replies :origin :kitty
  :title "A direct RGB query replies with quiet level zero"
  :description "A direct RGB query replies with quiet level zero. The valid 1x1 f=24 t=d payload is /wAA (one opaque red RGB pixel). q=0 is explicit. :expect-reply uses the runner DA1 barrier; no graphics response before answered DA1 is the protocol-specific negative, not a generic graphics/pixel inference."
  :plain-title "Trying a tiny picture without keeping it"
  :explain "A program can send one red dot as a trial picture. The terminal should report that it understood the dot without keeping an image. Here replies are explicitly enabled."
  :you-should-see "The picture trial is invisible. Expected reply and Observed reply should both identify the trial image and end in OK. The terminal is also asked to identify itself after the trial so a missing graphics reply cannot leave the program waiting indefinitely."
  :exemplar (:system :kitty
             :caveat "kitty is the protocol's originating terminal, running on an isolated X11 display with fixed fonts. The reply is the scored evidence; any pictured square is an illustration, not a pixel-conformance verdict.")
  :sequences ((:apc "G" :name "KITTY-GRAPHICS"))
  :area :graphics :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-graphics-protocol-doc :where "Querying support and available transmission mediums")
            (:doc :kitty-graphics-protocol-doc :where "Suppressing responses from the terminal")
            (:doc :kitty-graphics-protocol-doc :where "Control data reference, keys a, q, f, t, s, v, i and p"))
  :status :verified
  :notes "The valid 1x1 f=24 t=d payload is /wAA (one opaque red RGB pixel). q=0 is explicit. :expect-reply uses the runner DA1 barrier; no graphics response before answered DA1 is the protocol-specific negative, not a generic graphics/pixel inference. Each expectation drains through the runner DA1 barrier. Both cases clean their own allocated image id in :restore. The source audit and independent terminal evidence are recorded in verification.lisp."
  :tests ((test :slug :scored :kind :reply
            :steps ((:send (:apc "Ga=d,d=I,i=41001,q=2"))
                    (:send (:apc "Ga=q,t=d,f=24,s=1,v=1,i=41001,q=0;/wAA"))
                    (:expect-reply (:apc :payload "Gi=41001;OK")))
            :restore ((:send (:apc "Ga=d,d=I,i=41001,q=2"))))
          (test :slug :demo :kind :reply
            :steps ((:send (:apc "Ga=d,d=I,i=41101,q=2"))
                    (:send (:csi "2" #\J)
                           (:csi "1;1" #\H)
                           (:text "Trying a tiny picture without keeping it")
                           (:csi "3;1" #\H)
                           (:text "Graphics command trial; replies enabled (q=0).")
                           (:csi "5;1" #\H)
                           (:text "Expected reply: ESC _ Gi=41101;OK ESC \\")
                           (:csi "11;10" #\H)
                           (:text "Expected: no picture should appear."))
                    (:send (:apc "Ga=q,t=d,f=24,s=1,v=1,i=41101,q=0;/wAA"))
                    (:expect-reply (:apc :payload "Gi=41101;OK"))
                    (:show-observation :at (7 1) :label "Observed reply: ")
                    (:snapshot))
            :restore ((:send (:apc "Ga=d,d=I,i=41101,q=2"))))))

(behaviour :id kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix :origin :kitty
  :title "Conflicting image id and image number report EINVAL"
  :description "Conflicting image id and image number report EINVAL. Only the standardized EINVAL code is asserted, accepting either the bare code or a colon followed by an unspecified explanation. No invalid base64 or guessed unsupported-format error is used."
  :plain-title "Rejecting two conflicting picture identifiers"
  :explain "A picture request cannot name both an exact image and an image number. This trial deliberately supplies both and checks the standard error name, not the terminal-specific explanation."
  :you-should-see "No picture should be drawn. Expected reply names EINVAL, and Observed reply should begin with the same identifier fields and EINVAL error name. Any explanation after the error name can differ or be absent."
  :exemplar (:system :kitty
             :caveat "kitty is the protocol's originating terminal, running on an isolated X11 display with fixed fonts. The reply is the scored evidence; any pictured square is an illustration, not a pixel-conformance verdict.")
  :sequences ((:apc "G" :name "KITTY-GRAPHICS"))
  :area :graphics :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-graphics-protocol-doc :where "Requesting image ids from the terminal, note forbidding both i and I"))
  :status :verified
  :notes "Only the standardized EINVAL code is asserted, accepting either the bare code or a colon followed by an unspecified explanation. No invalid base64 or guessed unsupported-format error is used. Each expectation drains through the runner DA1 barrier. Both cases clean their own allocated image id in :restore. The source audit and independent terminal evidence are recorded in verification.lisp."
  :tests ((test :slug :scored :kind :reply
            :steps ((:send (:apc "Ga=d,d=I,i=41002,q=2"))
                    (:send (:apc "Ga=t,t=d,f=24,s=1,v=1,i=41002,q=0,I=42002;/wAA"))
                    (:expect-reply (:or (:apc :payload "Gi=41002,I=42002;EINVAL")
                                        (:apc :payload (:prefix "Gi=41002,I=42002;EINVAL:")))))
            :restore ((:send (:apc "Ga=d,d=I,i=41002,q=2"))))
          (test :slug :demo :kind :reply
            :steps ((:send (:apc "Ga=d,d=I,i=41102,q=2"))
                    (:send (:csi "2" #\J)
                           (:csi "1;1" #\H)
                           (:text "Rejecting two conflicting picture identifiers")
                           (:csi "3;1" #\H)
                           (:text "Graphics command trial; replies enabled (q=0).")
                           (:csi "5;1" #\H)
                           (:text "Expected reply: ESC _ Gi=41102,I=42102;EINVAL [optional text] ESC \\")
                           (:csi "11;10" #\H)
                           (:text "Expected: no picture should appear."))
                    (:send (:apc "Ga=t,t=d,f=24,s=1,v=1,i=41102,q=0,I=42102;/wAA"))
                    (:expect-reply (:or (:apc :payload "Gi=41102,I=42102;EINVAL")
                                        (:apc :payload (:prefix "Gi=41102,I=42102;EINVAL:"))))
                    (:show-observation :at (7 1) :label "Observed reply: ")
                    (:snapshot))
            :restore ((:send (:apc "Ga=d,d=I,i=41102,q=2"))))))

(behaviour :id kitty-graphics-protocol/graphics/query-does-not-store :origin :kitty
  :title "Query action does not store a new image"
  :description "Query action does not store a new image. A fresh positive id is queried, then placed. This tests non-storage of a new image, not preservation of an existing image with the same id."
  :plain-title "A trial picture is not saved for later display"
  :explain "Trying a picture is different from saving it. After a successful trial, this program asks to display that same image; the terminal should say that there is no saved image."
  :you-should-see "No picture should be drawn. The trial first receives OK. Expected reply then names ENOENT for the attempted display, and Observed reply should start with that same image, placement and error name."
  :exemplar (:system :kitty
             :caveat "kitty is the protocol's originating terminal, running on an isolated X11 display with fixed fonts. The reply is the scored evidence; any pictured square is an illustration, not a pixel-conformance verdict.")
  :sequences ((:apc "G" :name "KITTY-GRAPHICS"))
  :area :graphics :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-graphics-protocol-doc :where "Querying support and available transmission mediums")
            (:doc :kitty-graphics-protocol-doc :where "Display images on screen"))
  :status :verified
  :notes "A fresh positive id is queried, then placed. This tests non-storage of a new image, not preservation of an existing image with the same id. Each expectation drains through the runner DA1 barrier. Both cases clean their own allocated image id in :restore. The source audit and independent terminal evidence are recorded in verification.lisp."
  :tests ((test :slug :scored :kind :reply
            :steps ((:send (:apc "Ga=d,d=I,i=41003,q=2"))
                    (:send (:apc "Ga=q,t=d,f=24,s=1,v=1,i=41003,q=0;/wAA"))
                    (:expect-reply (:apc :payload "Gi=41003;OK"))
                    (:send (:apc "Ga=p,i=41003,p=43003,q=0"))
                    (:expect-reply (:apc :payload (:prefix "Gi=41003,p=43003;ENOENT:"))))
            :restore ((:send (:apc "Ga=d,d=I,i=41003,q=2"))))
          (test :slug :demo :kind :reply
            :steps ((:send (:apc "Ga=d,d=I,i=41103,q=2"))
                    (:send (:csi "2" #\J)
                           (:csi "1;1" #\H)
                           (:text "A trial picture is not saved for later display")
                           (:csi "3;1" #\H)
                           (:text "Graphics command trial; replies enabled (q=0).")
                           (:csi "5;1" #\H)
                           (:text "Expected reply: ESC _ Gi=41103,p=43103;ENOENT:... ESC \\")
                           (:csi "11;10" #\H)
                           (:text "Expected: no picture should appear."))
                    (:send (:apc "Ga=q,t=d,f=24,s=1,v=1,i=41103,q=0;/wAA"))
                    (:expect-reply (:apc :payload "Gi=41103;OK"))
                    (:send (:apc "Ga=p,i=41103,p=43103,q=0"))
                    (:expect-reply (:apc :payload (:prefix "Gi=41103,p=43103;ENOENT:")))
                    (:show-observation :at (7 1) :label "Observed reply: ")
                    (:snapshot))
            :restore ((:send (:apc "Ga=d,d=I,i=41103,q=2"))))))

(behaviour :id kitty-graphics-protocol/graphics/transmission-acknowledged :origin :kitty
  :title "Transmit-only direct RGB data is acknowledged"
  :description "Transmit-only direct RGB data is acknowledged. a=t is used, never a=T. A successful reply only establishes transmission acceptance; pixels are tested separately."
  :plain-title "Saving a picture without asking to show it"
  :explain "Programs can upload a small picture now and display it later. This trial sends a two-by-two red picture using the save-only action and asks for an acknowledgement."
  :you-should-see "Only the text labels should be visible; this is a save-only request, not a display request. Expected reply and Observed reply should identify the saved image and end in OK. This reply check does not prove that a picture can be drawn."
  :exemplar (:system :kitty
             :caveat "kitty is the protocol's originating terminal, running on an isolated X11 display with fixed fonts. The reply is the scored evidence; any pictured square is an illustration, not a pixel-conformance verdict.")
  :sequences ((:apc "G" :name "KITTY-GRAPHICS"))
  :area :graphics :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-graphics-protocol-doc :where "Querying support and available transmission mediums")
            (:doc :kitty-graphics-protocol-doc :where "Display images on screen")
            (:doc :kitty-graphics-protocol-doc :where "Control data reference, keys a, q, f, t, s, v, i and p"))
  :status :verified
  :notes "a=t is used, never a=T. A successful reply only establishes transmission acceptance; pixels are tested separately. Each expectation drains through the runner DA1 barrier. Both cases clean their own allocated image id in :restore. The source audit and independent terminal evidence are recorded in verification.lisp."
  :tests ((test :slug :scored :kind :reply
            :steps ((:send (:apc "Ga=d,d=I,i=41004,q=2"))
                    (:send (:apc "Ga=t,t=d,f=24,s=2,v=2,i=41004,q=0;/wAA/wAA/wAA/wAA"))
                    (:expect-reply (:apc :payload "Gi=41004;OK")))
            :restore ((:send (:apc "Ga=d,d=I,i=41004,q=2"))))
          (test :slug :demo :kind :reply
            :steps ((:send (:apc "Ga=d,d=I,i=41104,q=2"))
                    (:send (:csi "2" #\J)
                           (:csi "1;1" #\H)
                           (:text "Saving a picture without asking to show it")
                           (:csi "3;1" #\H)
                           (:text "Graphics command trial; replies enabled (q=0).")
                           (:csi "5;1" #\H)
                           (:text "Expected reply: ESC _ Gi=41104;OK ESC \\")
                           (:csi "11;10" #\H)
                           (:text "Expected: no picture should appear."))
                    (:send (:apc "Ga=t,t=d,f=24,s=2,v=2,i=41104,q=0;/wAA/wAA/wAA/wAA"))
                    (:expect-reply (:apc :payload "Gi=41104;OK"))
                    (:show-observation :at (7 1) :label "Observed reply: ")
                    (:snapshot))
            :restore ((:send (:apc "Ga=d,d=I,i=41104,q=2"))))))

(behaviour :id kitty-graphics-protocol/graphics/placement-acknowledged :origin :kitty
  :title "Placing a transmitted image echoes its placement id"
  :description "Placing a transmitted image echoes its placement id. The image is uploaded with a=t before a=p. A distinct positive placement id is checked in the response. The small square in the demo is diagnostic only."
  :plain-title "Acknowledging a request to show a saved red square"
  :explain "After saving a two-by-two red picture, the program asks to put it at a labelled location. The reply should name both the picture and this particular placement."
  :you-should-see "A tiny red square should sit at row 12, column 10, immediately below the location label. Expected reply and Observed reply should end in OK and name the same image and placement. The scored claim here is the reply, not the square appearance."
  :exemplar (:system :kitty
             :caveat "kitty is the protocol's originating terminal, running on an isolated X11 display with fixed fonts. The reply is the scored evidence; any pictured square is an illustration, not a pixel-conformance verdict.")
  :sequences ((:apc "G" :name "KITTY-GRAPHICS"))
  :area :graphics :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-graphics-protocol-doc :where "Display images on screen")
            (:doc :kitty-graphics-protocol-doc :where "Control data reference, keys a, q, f, t, s, v, i and p"))
  :status :verified
  :notes "The image is uploaded with a=t before a=p. A distinct positive placement id is checked in the response. The small square in the demo is diagnostic only. Each expectation drains through the runner DA1 barrier. Both cases clean their own allocated image id in :restore. The source audit and independent terminal evidence are recorded in verification.lisp."
  :tests ((test :slug :scored :kind :reply
            :steps ((:send (:apc "Ga=d,d=I,i=41005,q=2"))
                    (:send (:apc "Ga=t,t=d,f=24,s=2,v=2,i=41005,q=0;/wAA/wAA/wAA/wAA"))
                    (:expect-reply (:apc :payload "Gi=41005;OK"))
                    (:send (:csi "12;10" #\H) (:apc "Ga=p,i=41005,p=43005,C=1,q=0"))
                    (:expect-reply (:apc :payload "Gi=41005,p=43005;OK")))
            :restore ((:send (:apc "Ga=d,d=I,i=41005,q=2"))))
          (test :slug :demo :kind :reply
            :steps ((:send (:apc "Ga=d,d=I,i=41105,q=2"))
                    (:send (:csi "2" #\J)
                           (:csi "1;1" #\H)
                           (:text "Acknowledging a request to show a saved red square")
                           (:csi "3;1" #\H)
                           (:text "Graphics command trial; replies enabled (q=0).")
                           (:csi "5;1" #\H)
                           (:text "Expected reply: ESC _ Gi=41105,p=43105;OK ESC \\")
                           (:csi "11;10" #\H)
                           (:text "Expected square: row 12, column 10"))
                    (:send (:apc "Ga=t,t=d,f=24,s=2,v=2,i=41105,q=0;/wAA/wAA/wAA/wAA"))
                    (:expect-reply (:apc :payload "Gi=41105;OK"))
                    (:send (:csi "12;10" #\H) (:apc "Ga=p,i=41105,p=43105,C=1,q=0"))
                    (:expect-reply (:apc :payload "Gi=41105,p=43105;OK"))
                    (:show-observation :at (7 1) :label "Observed reply: ")
                    (:snapshot))
            :restore ((:send (:apc "Ga=d,d=I,i=41105,q=2"))))))

(behaviour :id kitty-graphics-protocol/graphics/missing-image-enoent :origin :kitty
  :title "A placement of a missing image reports ENOENT"
  :description "A placement of a missing image reports ENOENT. The id is deleted before the request. ENOENT is checked by prefix, never by free-form explanation."
  :plain-title "Asking for a picture that was never saved"
  :explain "An application may accidentally request an image the terminal does not have. The terminal should report a missing image rather than pretend the display request succeeded."
  :you-should-see "No picture should be drawn. Expected reply names ENOENT for the requested picture and placement, and Observed reply should begin with those same identifiers and error name. The explanation after the colon is not prescribed."
  :exemplar (:system :kitty
             :caveat "kitty is the protocol's originating terminal, running on an isolated X11 display with fixed fonts. The reply is the scored evidence; any pictured square is an illustration, not a pixel-conformance verdict.")
  :sequences ((:apc "G" :name "KITTY-GRAPHICS"))
  :area :graphics :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-graphics-protocol-doc :where "Display images on screen"))
  :status :verified
  :notes "The id is deleted before the request. ENOENT is checked by prefix, never by free-form explanation. Each expectation drains through the runner DA1 barrier. Both cases clean their own allocated image id in :restore. The source audit and independent terminal evidence are recorded in verification.lisp."
  :tests ((test :slug :scored :kind :reply
            :steps ((:send (:apc "Ga=d,d=I,i=41006,q=2"))
                    (:send (:apc "Ga=p,i=41006,p=43006,q=0"))
                    (:expect-reply (:apc :payload (:prefix "Gi=41006,p=43006;ENOENT:"))))
            :restore ((:send (:apc "Ga=d,d=I,i=41006,q=2"))))
          (test :slug :demo :kind :reply
            :steps ((:send (:apc "Ga=d,d=I,i=41106,q=2"))
                    (:send (:csi "2" #\J)
                           (:csi "1;1" #\H)
                           (:text "Asking for a picture that was never saved")
                           (:csi "3;1" #\H)
                           (:text "Graphics command trial; replies enabled (q=0).")
                           (:csi "5;1" #\H)
                           (:text "Expected reply: ESC _ Gi=41106,p=43106;ENOENT:... ESC \\")
                           (:csi "11;10" #\H)
                           (:text "Expected: no picture should appear."))
                    (:send (:apc "Ga=p,i=41106,p=43106,q=0"))
                    (:expect-reply (:apc :payload (:prefix "Gi=41106,p=43106;ENOENT:")))
                    (:show-observation :at (7 1) :label "Observed reply: ")
                    (:snapshot))
            :restore ((:send (:apc "Ga=d,d=I,i=41106,q=2"))))))

(behaviour :id kitty-graphics-protocol/graphics/delete-frees-image :origin :kitty
  :title "Deleting an image with uppercase I removes its stored data"
  :description "Deleting an image with uppercase I removes its stored data. d=I without p frees an unplaced image with no scrollback references. This checks stored-data deletion, not the distinct claim that deleting a visible placement erases its pixels."
  :plain-title "Removing a saved picture so it cannot be shown again"
  :explain "The program saves a red picture, then deletes its stored data, not just a visible placement. A later attempt to show it should report that the picture is missing."
  :you-should-see "No picture should remain or appear. The upload first receives OK. After deletion, Expected reply names ENOENT for the display attempt, and Observed reply should begin with the same identifiers and error name."
  :exemplar (:system :kitty
             :caveat "kitty is the protocol's originating terminal, running on an isolated X11 display with fixed fonts. The reply is the scored evidence; any pictured square is an illustration, not a pixel-conformance verdict.")
  :sequences ((:apc "G" :name "KITTY-GRAPHICS"))
  :area :graphics :observability (:reply) :encoding-axis :any :detection :none
  :sources ((:doc :kitty-graphics-protocol-doc :where "Deleting images, d=I and the note on freeing image data")
            (:doc :kitty-graphics-protocol-doc :where "Display images on screen"))
  :status :verified
  :notes "d=I without p frees an unplaced image with no scrollback references. This checks stored-data deletion, not the distinct claim that deleting a visible placement erases its pixels. Each expectation drains through the runner DA1 barrier. Both cases clean their own allocated image id in :restore. The source audit and independent terminal evidence are recorded in verification.lisp."
  :tests ((test :slug :scored :kind :reply
            :steps ((:send (:apc "Ga=d,d=I,i=41007,q=2"))
                    (:send (:apc "Ga=t,t=d,f=24,s=2,v=2,i=41007,q=0;/wAA/wAA/wAA/wAA"))
                    (:expect-reply (:apc :payload "Gi=41007;OK"))
                    (:send (:apc "Ga=d,d=I,i=41007,q=2") (:apc "Ga=p,i=41007,p=43007,q=0"))
                    (:expect-reply (:apc :payload (:prefix "Gi=41007,p=43007;ENOENT:"))))
            :restore ((:send (:apc "Ga=d,d=I,i=41007,q=2"))))
          (test :slug :demo :kind :reply
            :steps ((:send (:apc "Ga=d,d=I,i=41107,q=2"))
                    (:send (:csi "2" #\J)
                           (:csi "1;1" #\H)
                           (:text "Removing a saved picture so it cannot be shown again")
                           (:csi "3;1" #\H)
                           (:text "Graphics command trial; replies enabled (q=0).")
                           (:csi "5;1" #\H)
                           (:text "Expected reply: ESC _ Gi=41107,p=43107;ENOENT:... ESC \\")
                           (:csi "11;10" #\H)
                           (:text "Expected: no picture should appear."))
                    (:send (:apc "Ga=t,t=d,f=24,s=2,v=2,i=41107,q=0;/wAA/wAA/wAA/wAA"))
                    (:expect-reply (:apc :payload "Gi=41107;OK"))
                    (:send (:apc "Ga=d,d=I,i=41107,q=2") (:apc "Ga=p,i=41107,p=43107,q=0"))
                    (:expect-reply (:apc :payload (:prefix "Gi=41107,p=43107;ENOENT:")))
                    (:show-observation :at (7 1) :label "Observed reply: ")
                    (:snapshot))
            :restore ((:send (:apc "Ga=d,d=I,i=41107,q=2"))))))
