(behaviour :id plan9-rio-text/output/output-point-precedes-unread-typing :origin :research-muxterm
  :title "New output appears before the line still being typed."
  :plain-title "Keeping unfinished typing after new output"
  :explain "A program prints some text. You type without pressing Enter. The program prints more while your unfinished line is still on screen."
  :you-should-see "Both pieces of program output appear together, followed by exactly the text that was typed. The program has received none of the typing yet."
  :exemplar (:gap "No Research muxterm origin capture; a host window is not an exemplar.")
  :status :draft :area :output :observability (:transcript)
  :sources ((:doc :plan9-rio-text-doc :where "Text windows, output point and keyboard input"))
  :tests ((test :slug :demo :kind :transcript :steps ((:expect-bell-input :output-point) (:snapshot)))))

(behaviour :id plan9-rio-text/input/submitted-line-delivered-once :origin :research-muxterm
  :title "Enter submits just the typed line, once."
  :plain-title "Sending a line without sending the program's output back to it"
  :explain "A program prints text before and during typing. Its input is read before Enter, after Enter, and once more to check for duplicates."
  :you-should-see "The program receives the typed characters followed by one newline. Neither piece of program output is part of its input, and nothing else follows."
  :exemplar (:gap "No Research muxterm origin capture; host observation only.")
  :status :draft :area :input :observability (:transcript)
  :sources ((:doc :plan9-rio-text-doc :where "Text windows and submitting input"))
  :tests ((test :slug :demo :kind :transcript :steps ((:expect-bell-input :submitted-once) (:snapshot)))))

(behaviour :id plan9-rio-text/input/hold-defers-delivery :origin :research-muxterm
  :title "Hold withholds even a completed line until release."
  :plain-title "Holding a completed line before the program receives it"
  :explain "With a program already waiting to read, a complete line is typed and Enter is pressed. The same line is submitted again with hold set."
  :you-should-see "Without hold, the line arrives promptly. With hold, the program keeps waiting after Enter; releasing hold delivers the whole line once."
  :exemplar (:gap "Host demonstration only; no Research muxterm origin animation.")
  :status :draft :area :input :observability (:transcript :visual)
  :sources ((:doc :plan9-rio-text-doc :where "Text window hold mode"))
  :tests ((test :slug :demo :kind :transcript :steps ((:expect-bell-input :hold) (:snapshot)))))
