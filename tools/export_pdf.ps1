# Opens the built report in Word, refreshes the contents, tables and figures lists, saves it, and exports a PDF next to
# it (plan 15, T08-005). Prints the total page count and the page where LAMPIRAN starts, for the 30-page limit.
# Run from the project root: powershell -NoProfile -File tools/export_pdf.ps1

$docx = (Resolve-Path "laporan/Laporan-UAS-EVD-SIGI.docx").Path
$pdf = [System.IO.Path]::ChangeExtension($docx, ".pdf")
$word = New-Object -ComObject Word.Application
$word.Visible = $false
$word.DisplayAlerts = 0
try {
  $doc = $word.Documents.Open($docx)
  $doc.Fields.Update() | Out-Null
  foreach ($toc in $doc.TablesOfContents) { $toc.Update() }
  # The lists use single spacing with no gaps (FTMM guide 6.2.3); Word's own TOC styles add space after each entry.
  foreach ($toc in $doc.TablesOfContents) {
    $toc.Range.ParagraphFormat.SpaceBefore = 0
    $toc.Range.ParagraphFormat.SpaceAfter = 0
    $toc.Range.ParagraphFormat.LineSpacingRule = 0
  }
  $doc.Repaginate()
  foreach ($toc in $doc.TablesOfContents) { $toc.UpdatePageNumbers() }
  $doc.Save()
  $doc.ExportAsFixedFormat($pdf, 17)
  $pages = $doc.ComputeStatistics(2)
  $find = $doc.Content
  $find.Find.Execute("LAMPIRAN") | Out-Null
  $appendix = $null
  while ($find.Find.Found) {
    if ($find.Paragraphs(1).Style.NameLocal -like "Heading 1*") { $appendix = $find.Information(3); break }
    $find.Find.Execute("LAMPIRAN") | Out-Null
  }
  $bab1 = $doc.Content
  $bab1.Find.Execute("PENDAHULUAN") | Out-Null
  while ($bab1.Find.Found -and -not ($bab1.Paragraphs(1).Style.NameLocal -like "Heading 1*")) { $bab1.Find.Execute("PENDAHULUAN") | Out-Null }
  "pages total: $pages; Bab I starts on physical page $($bab1.Information(3)); LAMPIRAN starts on physical page $appendix"
  $doc.Close()
} finally {
  $word.Quit()
}
"saved $pdf"
