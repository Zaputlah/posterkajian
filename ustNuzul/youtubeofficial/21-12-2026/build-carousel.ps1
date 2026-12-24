Add-Type -AssemblyName System.Drawing

$out = 'E:\poster dakwah\ustNuzul\21-12-2026'
$referenceCover = 'E:\poster dakwah\ustNuzul\12-12-2026 (Done)\cover-kajian-ujian.png'
$W = 1080; $H = 1350
$bg1 = [System.Drawing.ColorTranslator]::FromHtml('#100f0d')
$bg2 = [System.Drawing.ColorTranslator]::FromHtml('#211b15')
$cream = [System.Drawing.ColorTranslator]::FromHtml('#f4eee4')
$gold = [System.Drawing.ColorTranslator]::FromHtml('#d2b58a')
$muted = [System.Drawing.ColorTranslator]::FromHtml('#c5b9a8')
$brown = [System.Drawing.ColorTranslator]::FromHtml('#6f5838')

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
  $g.DrawString($text, $font, (New-Brush $color), [System.Drawing.RectangleF]::new([single]$x,[single]$y,[single]$width,[single]$height), $fmt)
  $fmt.Dispose()
}
function Draw-PageBase($g, $pageLabel, $footerRight) {
  $rect = [System.Drawing.Rectangle]::new(0,0,$W,$H)
  $grad = [System.Drawing.Drawing2D.LinearGradientBrush]::new($rect,$bg1,$bg2,35)
  $g.FillRectangle($grad,$rect); $grad.Dispose()
  $gridPen = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(13,210,181,138),1)
  for ($x=0; $x -le $W; $x+=48) { $g.DrawLine($gridPen,$x,0,$x,$H) }
  for ($y=0; $y -le $H; $y+=48) { $g.DrawLine($gridPen,0,$y,$W,$y) }
  $gridPen.Dispose()
  $framePen = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(110,210,181,138),1)
  $g.DrawRectangle($framePen,60,60,960,1230); $framePen.Dispose()
  $sans17 = New-Font 'Arial' 17
  Draw-Text $g $pageLabel 92 94 780 32 $sans17 $gold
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
$arabic = New-Font 'Arial' 38

Save-Page 'cover-kajian-mahabbah-zikir.png' {
  param($g)
  Draw-PageBase $g 'KAJIAN WANITA' 'GESER UNTUK MEMBACA  >'
  Draw-Text $g 'KITAB AL-WABILUSH SHAYYIB / KEUTAMAAN KE-9' 92 216 610 35 $sansSmall $gold
  Draw-Text $g 'Zikir menumbuhkan' 92 312 610 72 $serif $cream
  Draw-Text $g 'cinta kepada Allah' 92 386 610 72 $serif $cream
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,574,300,574); $rule.Dispose()
  Draw-Text $g 'Mahabbah yang menghidupkan ibadah' 92 612 570 48 $sans $cream
  Draw-Text $g 'Kajian wanita' 92 690 430 34 $sansSmall $cream
  Draw-Text $g 'Ustadz Muhammad Nuzul Dzikri' 92 730 550 36 $sansBold $cream
  Draw-Text $g 'Al-Wabilush Shayyib' 92 790 565 36 $sansSmall $muted
  Draw-Text $g 'SENIN, 21 DESEMBER 2026 / 12 RAJAB 1448 H' 92 926 650 30 $sansSmall $muted
  $cover = [System.Drawing.Bitmap]::FromFile($referenceCover)
  $badge = [System.Drawing.Bitmap]::new(212,212)
  $bg = [System.Drawing.Graphics]::FromImage($badge)
  $bg.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $path = [System.Drawing.Drawing2D.GraphicsPath]::new(); $path.AddEllipse(0,0,212,212); $bg.SetClip($path)
  $bg.DrawImage($cover,[System.Drawing.Rectangle]::new(0,0,212,212),[System.Drawing.Rectangle]::new(714,180,212,212),[System.Drawing.GraphicsUnit]::Pixel)
  $bg.ResetClip(); $border = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(190,210,181,138),2); $bg.DrawEllipse($border,1,1,210,210)
  $bg.Dispose(); $path.Dispose(); $border.Dispose(); $cover.Dispose(); $g.DrawImage($badge,714,178,212,212); $badge.Dispose()
}
Save-Page 'slide-01-zikir-dan-cinta.png' {
  param($g)
  Draw-PageBase $g '01  /  MAHABBAH' '01  /  06'
  Draw-Text $g "Zikir menumbuhkan`ncinta kepada Allah" 92 214 850 166 $serif $cream
  Draw-Text $g 'Mengingat Allah menjadi sebab tumbuhnya cinta kepada-Nya. Cinta itu lalu mendorong hati untuk semakin banyak berzikir.' 92 460 840 180 $sans $muted
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,730,372,730); $rule.Dispose()
  Draw-Text $g 'CINTA DAN ZIKIR' 92 788 850 34 $sansBold $gold
  Draw-Text $g 'Keduanya saling menguatkan: zikir menumbuhkan cinta, dan cinta menghidupkan zikir.' 92 842 850 120 $serifMed $cream
  Draw-Text $g 'Rajab termasuk bulan haram; manfaatkan waktunya untuk mendekat kepada Allah.' 92 1010 830 78 $sansSmall $muted
}
Save-Page 'slide-02-mengenal-allah.png' {
  param($g)
  Draw-PageBase $g '02  /  MENGENAL ALLAH' '02  /  06'
  Draw-Text $g "Cinta tumbuh dari`nmengenal-Nya" 92 214 860 170 $serif $cream
  Draw-Text $g 'Cinta tidak tumbuh hanya dengan dipaksakan atau dihafalkan. Ia tumbuh saat hati mengenal Allah dan mengingat kebaikan serta keutamaan-Nya.' 92 458 850 190 $sans $muted
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,760,372,760); $rule.Dispose()
  Draw-Text $g 'MENGINGAT NIKMAT-NYA' 92 812 850 34 $sansBold $gold
  Draw-Text $g 'Semakin mengenal Allah, semakin kuat alasan hati untuk mencintai dan mengingat-Nya.' 92 870 850 120 $serifMed $cream
}
Save-Page 'slide-03-roh-ibadah.png' {
  param($g)
  Draw-PageBase $g '03  /  ROH IBADAH' '03  /  06'
  Draw-Text $g "Cinta menghidupkan`namal" 92 214 860 170 $serif $cream
  Draw-Text $g 'Dalam penjelasan Ibnul Qayyim, cinta kepada Allah adalah roh Islam yang menghidupkan salat dan amal saleh.' 92 458 850 180 $sans $muted
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,742,372,742); $rule.Dispose()
  Draw-Text $g 'IBADAH DENGAN HATI' 92 798 850 34 $sansBold $gold
  Draw-Text $g 'Ibadah tidak berhenti menjadi rutinitas atau keterpaksaan ketika hati mengenal dan mencintai Allah.' 92 852 850 144 $serifMed $cream
}
Save-Page 'slide-04-kembali-berzikir.png' {
  param($g)
  Draw-PageBase $g '04  /  KEMBALI BERAMAL' '04  /  06'
  Draw-Text $g 'Mulai lagi hari ini' 92 214 860 90 $serif $cream
  Draw-Text $g 'Jika jarang berzikir atau terjatuh dalam maksiat, jangan berputus asa. Segera istigfar, bertobat, lalu mulai berzikir kembali.' 92 382 850 190 $sans $muted
  Draw-Text $g 'ISTIGFAR  /  TAUBAT  /  ZIKIR' 92 674 850 44 $sansBold $gold
  Draw-Text $g 'Ingat keluasan rahmat Allah dan pintu ampunan-Nya.' 92 735 850 116 $serifMed $cream
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,900,372,900); $rule.Dispose()
  Draw-Text $g 'Jangan menunggu merasa sempurna untuk kembali mengingat Allah.' 92 958 850 110 $sans $muted
}
Save-Page 'slide-05-menghadapi-futur.png' {
  param($g)
  Draw-PageBase $g '05  /  FASE FUTUR' '05  /  06'
  Draw-Text $g "Saat semangat`nsedang turun" 92 214 860 166 $serif $cream
  Draw-Text $g 'Futur dapat terjadi, tetapi bukan alasan untuk bermaksiat atau meninggalkan amal seluruhnya.' 92 454 850 146 $sans $muted
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,650,372,650); $rule.Dispose()
  Draw-Text $g 'TETAP MELANGKAH' 92 700 850 34 $sansBold $gold
  Draw-Text $g 'Kurangi porsi ibadah bila perlu, atau ganti dengan amalan lain. Jaga agar hubungan dengan Allah tetap berjalan.' 92 748 850 148 $sans $cream
  Draw-Text $g 'Seperti kerja dan keluarga, tanggung jawab ibadah tetap dijalani meski tenaga sedang turun.' 92 970 850 95 $sansSmall $muted
}
Save-Page 'slide-akhir-kajian-mahabbah-zikir.png' {
  param($g)
  Draw-PageBase $g '06  /  BAWA PULANG' '06  /  06'
  Draw-Text $g "Rawat cinta kepada Allah`ndengan tiga langkah:" 92 214 850 166 $serif $cream
  Draw-Text $g '1' 92 500 26 38 $sans $gold
  Draw-Text $g 'Kenali Allah dan ingat kebaikan-Nya.' 134 500 810 38 $sans $cream
  Draw-Text $g '2' 92 574 26 38 $sans $gold
  Draw-Text $g 'Jadikan zikir penguat cinta dan ibadah.' 134 574 810 38 $sans $cream
  Draw-Text $g '3' 92 648 26 38 $sans $gold
  Draw-Text $g 'Saat futur, kurangi porsi namun tetap beramal.' 134 648 810 70 $sans $cream
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,754,372,754); $rule.Dispose()
  Draw-Text $g 'Kajian wanita' 92 794 700 54 $serifMed $cream
  Draw-Text $g 'Ustadz Muhammad Nuzul Dzikri' 92 854 800 38 $serifMed $gold
  Draw-Text $g 'Al-Wabilush Shayyib / Keutamaan zikir ke-9' 92 916 870 60 $sansSmall $muted
  Draw-Text $g 'Senin, 21 Desember 2026 / 12 Rajab 1448 H' 92 1024 870 30 $sansSmall $muted
}

$sans.Dispose(); $sansSmall.Dispose(); $sansBold.Dispose(); $serif.Dispose(); $serifMed.Dispose(); $serifQuote.Dispose(); $arabic.Dispose()











