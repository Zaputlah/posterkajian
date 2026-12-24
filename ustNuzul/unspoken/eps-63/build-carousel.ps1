Add-Type -AssemblyName System.Drawing

$out = 'E:\poster dakwah\ustNuzul\unspoken\eps-63'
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
function Draw-Asset($g, $name, $x, $y, $w, $h) {
  $asset = [System.Drawing.Bitmap]::FromFile((Join-Path $out $name))
  $g.DrawImage($asset,$x,$y,$w,$h)
  $asset.Dispose()
}

$sans = New-Font 'Arial' 24
$sansSmall = New-Font 'Arial' 18
$sansBold = New-Font 'Arial' 21 ([System.Drawing.FontStyle]::Bold)
$serif = New-Font 'Georgia' 58
$serifMed = New-Font 'Georgia' 38
$serifQuote = New-Font 'Georgia' 29 ([System.Drawing.FontStyle]::Italic)
$arabic = New-Font 'Arial' 38

Save-Page 'cover-unspoken-ep63.png' {
  param($g)
  Draw-PageBase $g 'UNSPOKEN  /  EPISODE 63' 'GESER UNTUK MEMBACA  >'
  Draw-Text $g 'SABAR & LUKA BATIN' 92 216 580 35 $sansSmall $gold
  Draw-Text $g 'Diam karena' 92 312 570 72 $serif $cream
  Draw-Text $g 'sabar, atau' 92 386 570 72 $serif $cream
  Draw-Text $g 'memendam luka?' 92 460 570 72 $serif $cream
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,574,300,574); $rule.Dispose()
  Draw-Text $g 'Cara mengurai sedih dan bersuara dengan hikmah.' 92 612 510 74 $sans $cream
  Draw-Text $g 'Ustadz Muhammad Nuzul Dzikri' 92 738 500 64 $sansBold $cream
  Draw-Text $g 'UNSPOKEN  /  EPISODE 63' 92 840 500 32 $sansSmall $muted
  Draw-Asset $g 'sketsa-cover-luka-dan-pulih.png' 625 680 360 240
}
Save-Page 'slide-01-diam-dan-memendam.png' {
  param($g)
  Draw-PageBase $g '01  /  DIAM & MEMENDAM' '01  /  06'
  Draw-Text $g "Diam tak selalu`nberarti sabar" 92 214 860 166 $serif $cream
  Draw-Text $g 'Memendam tanpa saluran yang tepat bisa menumpuk menjadi sakit hati, marah, kecewa, bahkan mati rasa.' 92 460 840 150 $sans $muted
  Draw-Asset $g 'sketsa-01-sabar-atau-memendam.png' 730 540 240 160
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,730,372,730); $rule.Dispose()
  Draw-Text $g 'SABAR BUKAN MEMBUNGKAM DIRI' 92 788 850 34 $sansBold $gold
  Draw-Text $g 'Sabar menahan diri dari yang haram, sambil mencari jalan pertolongan yang tepat.' 92 842 850 120 $serifMed $cream
}
Save-Page 'slide-02-mengadu-kepada-allah.png' {
  param($g)
  Draw-PageBase $g '02  /  MENGADU KEPADA ALLAH' '02  /  06'
  Draw-Text $g 'Doa bukan lawan sabar' 92 214 860 90 $serif $cream
  Draw-Text $g 'Nabi Ya''qub dan Nabi Ayyub mengadukan kesedihan serta sakitnya kepada Allah. Mengadu lewat doa adalah ikhtiar untuk memohon pertolongan dan mengurai masalah.' 92 382 850 190 $sans $muted
  Draw-Asset $g 'sketsa-02-doa.png' 740 528 230 138
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,674,372,674); $rule.Dispose()
  Draw-Text $g 'MULAI DARI ALLAH' 92 730 850 34 $sansBold $gold
  Draw-Text $g 'Sampaikan sedih dan sakit kepada-Nya; tetap berusaha mencari jalan keluar.' 92 784 850 130 $serifMed $cream
}
Save-Page 'slide-03-mencari-orang-amanah.png' {
  param($g)
  Draw-PageBase $g '03  /  CARI PERTOLONGAN' '03  /  06'
  Draw-Text $g "Pilih orang yang`namanah dan kompeten" 92 214 860 170 $serif $cream
  Draw-Text $g 'Kita boleh bercerita kepada pihak yang dapat dipercaya dan memahami persoalan. Meminta bantuan bukan berarti gagal bersabar.' 92 458 850 155 $sans $muted
  Draw-Asset $g 'sketsa-03-pendengar-amanah.png' 730 540 240 170
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,742,372,742); $rule.Dispose()
  Draw-Text $g 'JANGAN MENANGGUNG SENDIRIAN' 92 798 850 34 $sansBold $gold
  Draw-Text $g 'Pilih saluran yang bijak, aman, dan sesuai kebutuhan masalah.' 92 852 850 110 $serifMed $cream
}
Save-Page 'slide-04-menimbang-speak-up.png' {
  param($g)
  Draw-PageBase $g '04  /  MENIMBANG SPEAK UP' '04  /  06'
  Draw-Text $g 'Bersuara dengan hikmah' 92 214 860 90 $serif $cream
  Draw-Text $g 'Sebelum berbicara, periksa niat, isi, cara penyampaian, waktu, tempat, dan kemungkinan dampaknya.' 92 382 850 150 $sans $muted
  Draw-Asset $g 'sketsa-04-bicara-dengan-hikmah.png' 730 520 240 170
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,760,372,760); $rule.Dispose()
  Draw-Text $g 'TANYAKAN SEBELUM BERSUARA' 92 812 850 34 $sansBold $gold
  Draw-Text $g 'Apakah ini perlu disampaikan? Adakah cara dan waktu yang lebih membawa maslahat?' 92 866 850 125 $serifMed $cream
}
Save-Page 'slide-05-kasus-dan-konteks.png' {
  param($g)
  Draw-PageBase $g '05  /  KONTEKS & HIKMAH' '05  /  06'
  Draw-Text $g 'Setiap masalah berbeda' 92 214 860 90 $serif $cream
  Draw-Text $g 'Ada keadaan yang sulit diubah atau ditinggalkan. Respons perlu disesuaikan dengan iman, keikhlasan, ilmu, dan dinamika kasus.' 92 382 850 170 $sans $muted
  Draw-Asset $g 'sketsa-05-pintu-ikhtiar.png' 750 530 220 140
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,674,372,674); $rule.Dispose()
  Draw-Text $g 'UNTUK KASUS BERAT' 92 730 850 34 $sansBold $gold
  Draw-Text $g 'Kekerasan atau pelecehan perlu ditangani secara menyeluruh dan proporsional. Utamakan keselamatan dan cari bantuan yang kompeten.' 92 784 850 130 $serifMed $cream
}
Save-Page 'slide-akhir-unspoken-ep63.png' {
  param($g)
  Draw-PageBase $g '06  /  BAWA PULANG' '06  /  06'
  Draw-Text $g "Saat hati terluka,`npilih tiga langkah:" 92 214 850 166 $serif $cream
  Draw-Text $g '1' 92 500 26 38 $sans $gold; Draw-Text $g 'Mengadu kepada Allah dan berdoa.' 134 500 810 38 $sans $cream
  Draw-Text $g '2' 92 574 26 38 $sans $gold; Draw-Text $g 'Cari bantuan dari pihak yang amanah.' 134 574 810 38 $sans $cream
  Draw-Text $g '3' 92 648 26 38 $sans $gold; Draw-Text $g 'Bersuara dengan ilmu dan pertimbangan.' 134 648 810 70 $sans $cream
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,754,372,754); $rule.Dispose()
  Draw-Text $g 'UNSPOKEN / EPISODE 63' 92 794 700 54 $serifMed $cream
  Draw-Text $g 'Ustadz Muhammad Nuzul Dzikri' 92 854 850 38 $sansBold $gold
  Draw-Text $g 'Tentang sabar, luka batin, doa, dan komunikasi yang bijak.' 92 916 870 60 $sansSmall $muted
  Draw-Asset $g 'sketsa-06-langkah-bijak.png' 750 990 220 160
}
$sans.Dispose(); $sansSmall.Dispose(); $sansBold.Dispose(); $serif.Dispose(); $serifMed.Dispose(); $serifQuote.Dispose(); $arabic.Dispose()














