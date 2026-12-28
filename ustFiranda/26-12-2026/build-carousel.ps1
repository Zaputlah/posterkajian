Add-Type -AssemblyName System.Drawing

$out = 'E:\poster dakwah\ustFiranda\26-12-2026'
$referenceCover = 'E:\poster dakwah\ustFiranda\21-11-2026\cover-saat-hidup-tidak-baik.png'
$W = 1080; $H = 1350
$bg1 = [System.Drawing.ColorTranslator]::FromHtml('#100f0d')
$bg2 = [System.Drawing.ColorTranslator]::FromHtml('#211b15')
$cream = [System.Drawing.ColorTranslator]::FromHtml('#f4eee4')
$gold = [System.Drawing.ColorTranslator]::FromHtml('#d2b58a')
$muted = [System.Drawing.ColorTranslator]::FromHtml('#c5b9a8')

function New-Brush($color) { return [System.Drawing.SolidBrush]::new($color) }
function New-Font($family, $size, $style = [System.Drawing.FontStyle]::Regular) {
  return [System.Drawing.Font]::new($family, [single]$size, $style, [System.Drawing.GraphicsUnit]::Pixel)
}
function Draw-Text($g, $text, $x, $y, $width, $height, $font, $color, $align = [System.Drawing.StringAlignment]::Near) {
  $fmt = [System.Drawing.StringFormat]::new()
  $fmt.Alignment = $align
  $fmt.LineAlignment = [System.Drawing.StringAlignment]::Near
  $fmt.Trimming = [System.Drawing.StringTrimming]::Word
  $fmt.FormatFlags = [System.Drawing.StringFormatFlags]::LineLimit
  $brush = New-Brush $color
  $g.DrawString($text, $font, $brush, [System.Drawing.RectangleF]::new([single]$x,[single]$y,[single]$width,[single]$height), $fmt)
  $brush.Dispose(); $fmt.Dispose()
}
function Draw-Rule($g, $y) {
  $pen = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2)
  $g.DrawLine($pen,92,$y,372,$y); $pen.Dispose()
}
function Draw-PageBase($g, $pageLabel, $footerRight) {
  $rect = [System.Drawing.Rectangle]::new(0,0,$W,$H)
  $grad = [System.Drawing.Drawing2D.LinearGradientBrush]::new($rect,$bg1,$bg2,35)
  $g.FillRectangle($grad,$rect); $grad.Dispose()
  $gridPen = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(13,210,181,138),1)
  for ($x = 0; $x -le $W; $x += 48) { $g.DrawLine($gridPen,$x,0,$x,$H) }
  for ($y = 0; $y -le $H; $y += 48) { $g.DrawLine($gridPen,0,$y,$W,$y) }
  $gridPen.Dispose()
  $framePen = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(110,210,181,138),1)
  $g.DrawRectangle($framePen,60,60,960,1230); $framePen.Dispose()
  $sans17 = New-Font 'Arial' 17
  Draw-Text $g $pageLabel 92 94 790 32 $sans17 $gold
  $footer = New-Font 'Arial' 15
  Draw-Text $g 'DESIGN BY ZAPUTLAH' 92 1234 400 28 $footer $gold
  Draw-Text $g $footerRight 610 1234 378 28 $footer $muted ([System.Drawing.StringAlignment]::Far)
  $footer.Dispose(); $sans17.Dispose()
}
function Save-Page($name, $drawAction) {
  $bmp = [System.Drawing.Bitmap]::new($W,$H)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
  $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
  $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
  & $drawAction $g
  $bmp.Save((Join-Path $out $name),[System.Drawing.Imaging.ImageFormat]::Png)
  $g.Dispose(); $bmp.Dispose()
}

$sans = New-Font 'Arial' 24
$sansSmall = New-Font 'Arial' 18
$sansBold = New-Font 'Arial' 21 ([System.Drawing.FontStyle]::Bold)
$serif = New-Font 'Georgia' 58
$serifMed = New-Font 'Georgia' 38
$serifQuote = New-Font 'Georgia' 29 ([System.Drawing.FontStyle]::Italic)

Save-Page 'cover-keseharian-bernilai-ibadah.png' {
  param($g)
  Draw-PageBase $g 'CATATAN KAJIAN' 'GESER UNTUK MEMBACA  >'
  Draw-Text $g 'NIAT / IBADAH HARIAN' 92 216 610 35 $sansSmall $gold
  Draw-Text $g 'Keseharian' 92 312 610 72 $serif $cream
  Draw-Text $g 'bernilai ibadah' 92 386 610 72 $serif $gold
  Draw-Rule $g 500
  Draw-Text $g 'Menghadirkan niat yang benar dalam aktivitas sehari-hari.' 92 540 570 84 $sans $cream
  Draw-Text $g 'Kajian tematik' 92 676 430 34 $sansSmall $muted
  Draw-Text $g 'Ustadz Dr. Firanda Andirja, M.A.' 92 718 590 38 $sansBold $cream
  Draw-Text $g '26 DESEMBER 2026' 92 900 560 32 $sansSmall $muted
  $cover = [System.Drawing.Bitmap]::FromFile($referenceCover)
  $badge = [System.Drawing.Bitmap]::new(212,212)
  $bg = [System.Drawing.Graphics]::FromImage($badge)
  $bg.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $path = [System.Drawing.Drawing2D.GraphicsPath]::new(); $path.AddEllipse(0,0,212,212); $bg.SetClip($path)
  $bg.DrawImage($cover,[System.Drawing.Rectangle]::new(0,0,212,212),[System.Drawing.Rectangle]::new(710,175,212,212),[System.Drawing.GraphicsUnit]::Pixel)
  $bg.ResetClip(); $border = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(190,210,181,138),2); $bg.DrawEllipse($border,1,1,210,210)
  $bg.Dispose(); $path.Dispose(); $border.Dispose(); $cover.Dispose(); $g.DrawImage($badge,714,178,212,212); $badge.Dispose()
}

Save-Page 'slide-01-niat-dan-amal.png' {
  param($g)
  Draw-PageBase $g '01  /  NIAT' '01  /  06'
  Draw-Text $g "Niat memberi arah`npada amal" 92 214 850 166 $serif $cream
  Draw-Text $g 'Aktivitas yang asalnya mubah dapat bernilai pahala ketika diniatkan untuk mencari rida Allah.' 92 460 840 150 $sans $muted
  Draw-Rule $g 680
  Draw-Text $g 'AL-WASAIL LAHA AHKAM AL-MAQASID' 92 736 850 38 $sansBold $gold
  Draw-Text $g 'Sarana mengikuti tujuan yang diniatkan.' 92 800 850 94 $serifMed $cream
  Draw-Text $g 'Niat baik memberi nilai pada yang halal; niat tidak menjadikan yang haram boleh.' 92 970 840 90 $sansSmall $muted
}

Save-Page 'slide-02-kerja-amanah.png' {
  param($g)
  Draw-PageBase $g '02  /  MENCARI NAFKAH' '02  /  06'
  Draw-Text $g 'Bekerja dengan niat baik' 92 214 850 90 $serif $cream
  Draw-Text $g 'Nafkah halal bagi keluarga dan kerabat bisa bernilai jihad serta sedekah.' 92 382 850 170 $sans $muted
  Draw-Rule $g 620
  Draw-Text $g 'AMANAH DAN AHLI' 92 678 850 38 $sansBold $gold
  Draw-Text $g 'Kerjakan tanggung jawab dengan jujur, profesional, dan sesuai kemampuan.' 92 738 850 116 $serifMed $cream
  Draw-Text $g 'Jaga hak orang lain dan jangan sampai pekerjaan melalaikan kewajiban.' 92 930 850 84 $sansSmall $muted
}

Save-Page 'slide-03-makan-dan-istirahat.png' {
  param($g)
  Draw-PageBase $g '03  /  MENJAGA TUBUH' '03  /  06'
  Draw-Text $g "Makan dan tidur pun`nbisa berpahala" 92 214 850 166 $serif $cream
  Draw-Text $g 'Pilih yang halal dan tidak berlebihan. Istirahatkan tubuh agar kuat beribadah, bekerja, dan menunaikan tanggung jawab.' 92 460 850 180 $sans $muted
  Draw-Rule $g 730
  Draw-Text $g 'AWALI DENGAN NIAT DAN DOA' 92 788 850 38 $sansBold $gold
  Draw-Text $g 'Rutinitas sederhana menjadi bermakna saat dilakukan dengan tujuan yang baik.' 92 850 850 116 $serifMed $cream
  Draw-Text $g 'Jaga pola hidup tanpa melupakan salat dan zikir.' 92 1030 840 52 $sansSmall $muted
}

Save-Page 'slide-04-keluarga-dan-kasih-sayang.png' {
  param($g)
  Draw-PageBase $g '04  /  KEHIDUPAN KELUARGA' '04  /  06'
  Draw-Text $g "Kebaikan dimulai`ndi rumah" 92 214 850 166 $serif $cream
  Draw-Text $g 'Menafkahi, membantu, menyuapi pasangan, dan menjaga hubungan suami-istri secara halal dapat bernilai sedekah.' 92 460 850 170 $sans $muted
  Draw-Rule $g 706
  Draw-Text $g 'DALAM IKATAN YANG HALAL' 92 764 850 38 $sansBold $gold
  Draw-Text $g 'Niat menjaga kehormatan, menyenangkan pasangan, dan mengharapkan keturunan saleh.' 92 826 850 142 $serifMed $cream
  Draw-Text $g 'Perhatikan adab dan hak pasangan dalam setiap langkah.' 92 1030 840 52 $sansSmall $muted
}

Save-Page 'slide-05-aktivitas-dan-batasan.png' {
  param($g)
  Draw-PageBase $g '05  /  NIAT DAN BATASAN' '05  /  06'
  Draw-Text $g "Aktivitas santai`npun punya nilai" 92 214 850 166 $serif $cream
  Draw-Text $g 'Olahraga untuk menjaga kesehatan. Belanja sesuai kebutuhan. Berlibur untuk menyegarkan diri agar kembali bersemangat beramal.' 92 460 850 184 $sans $muted
  Draw-Rule $g 730
  Draw-Text $g 'TETAP JAGA BATAS' 92 788 850 38 $sansBold $gold
  Draw-Text $g 'Hindari boros, sombong, dan riya. Jangan tinggalkan salat, zikir, atau kewajiban.' 92 850 850 120 $serifMed $cream
}

Save-Page 'slide-akhir-langkah-niat.png' {
  param($g)
  Draw-PageBase $g '06  /  BAWA PULANG' '06  /  06'
  Draw-Text $g "Jadikan keseharian`nbekal akhirat" 92 214 850 166 $serif $cream
  Draw-Text $g '1' 92 500 26 38 $sans $gold
  Draw-Text $g 'Periksa niat sebelum memulai.' 134 500 810 45 $sans $cream
  Draw-Text $g '2' 92 574 26 38 $sans $gold
  Draw-Text $g 'Pilih cara yang halal, jujur, dan amanah.' 134 574 810 60 $sans $cream
  Draw-Text $g '3' 92 662 26 38 $sans $gold
  Draw-Text $g 'Jaga kewajiban, iringi aktivitas dengan doa.' 134 662 810 60 $sans $cream
  Draw-Rule $g 760
  Draw-Text $g 'Catatan kajian' 92 800 700 54 $serifMed $cream
  Draw-Text $g 'Ustadz Dr. Firanda Andirja, M.A.' 92 864 800 42 $serifMed $gold
  Draw-Text $g '26 Desember 2026' 92 948 800 32 $sansSmall $muted
}

$sans.Dispose(); $sansSmall.Dispose(); $sansBold.Dispose(); $serif.Dispose(); $serifMed.Dispose(); $serifQuote.Dispose()
