Add-Type -AssemblyName System.Drawing

$out = 'E:\poster dakwah\ustNuzul\unspoken\eps-70'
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

Save-Page 'cover-unspoken-ep70.png' {
  param($g)
  Draw-PageBase $g 'UNSPOKEN  /  EPISODE 70' 'GESER UNTUK MEMBACA  >'
  Draw-Text $g 'PERSAHABATAN & HATI' 92 216 580 35 $sansSmall $gold
  Draw-Text $g 'Saat sahabat' 92 312 570 72 $serif $cream
  Draw-Text $g 'berhasil, hati' 92 386 570 72 $serif $cream
  Draw-Text $g 'ikut terusik?' 92 460 570 72 $serif $cream
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,574,300,574); $rule.Dispose()
  Draw-Text $g 'Memahami iri, ghibthah, dan cara menjaga persahabatan.' 92 612 510 74 $sans $cream
  Draw-Text $g 'Ustaz Muhammad Nuzul Dzikri' 92 738 500 64 $sansBold $cream
  Draw-Text $g 'UNSPOKEN  /  EPISODE 70' 92 840 500 32 $sansSmall $muted
  $sketch=[System.Drawing.Bitmap]::FromFile((Join-Path $out 'sketsa-sahabat-tanpa-wajah.png'))
  $g.DrawImage($sketch,625,680,360,240); $sketch.Dispose()
}
Save-Page 'slide-01-perasaan-dan-respons.png' {
  param($g)
  Draw-PageBase $g '01  /  PERASAAN & RESPONS' '01  /  06'
  Draw-Text $g "Perasaan muncul;`nrespons yang menentukan" 92 214 860 166 $serif $cream
  Draw-Text $g 'Sedih atau iri sesaat tidak otomatis menjadikan kita teman yang buruk. Yang penting adalah apa yang kita lakukan setelah perasaan itu muncul.' 92 460 840 190 $sans $muted
  Draw-Asset $g 'sketsa-01-lintasan-hati.png' 720 540 240 160
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,730,372,730); $rule.Dispose()
  Draw-Text $g 'LINTASAN HATI' 92 788 850 34 $sansBold $gold
  Draw-Text $g 'Jangan dipelihara, dibenarkan, atau diwujudkan untuk menyakiti sahabat.' 92 842 850 120 $serifMed $cream
}
Save-Page 'slide-02-ghibthah-dan-hasad.png' {
  param($g)
  Draw-PageBase $g '02  /  GHIBTHAH & HASAD' '02  /  06'
  Draw-Text $g 'Ingin kebaikan yang sama' 92 214 860 90 $serif $cream
  Draw-Text $g 'Ghibthah adalah berharap mendapat kebaikan serupa tanpa ingin nikmat orang lain hilang. Hasad membawa rasa kalah dan keinginan melihat nikmat itu lenyap.' 92 382 850 190 $sans $muted
  Draw-Asset $g 'sketsa-02-ghibthah-hasad.png' 740 528 230 138
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,674,372,674); $rule.Dispose()
  Draw-Text $g 'BEDAKAN ARAH HATI' 92 730 850 34 $sansBold $gold
  Draw-Text $g 'Doakan kebaikan untuk sahabat, sambil meminta karunia Allah untuk diri sendiri.' 92 784 850 130 $serifMed $cream
}
Save-Page 'slide-03-membandingkan-diri.png' {
  param($g)
  Draw-PageBase $g '03  /  PEMICU PERBANDINGAN' '03  /  06'
  Draw-Text $g "Yang dekat terasa`nmudah dibandingkan" 92 214 860 170 $serif $cream
  Draw-Text $g 'Sahabat atau saudara sering menjadi cermin karena hidup terasa mirip dan kita tahu banyak tentang mereka. Persaingan dunia membuat keberhasilan mereka terasa seperti ukuran diri.' 92 458 850 190 $sans $muted
  Draw-Asset $g 'sketsa-03-perbandingan.png' 730 548 240 170
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,742,372,742); $rule.Dispose()
  Draw-Text $g 'JANGAN TERBURU MENILAI' 92 798 850 34 $sansBold $gold
  Draw-Text $g 'Pahami konteksnya; jangan menebak motif orang sebagai crab mentality tanpa dasar.' 92 852 850 144 $serifMed $cream
}
Save-Page 'slide-04-fokus-kepada-allah.png' {
  param($g)
  Draw-PageBase $g '04  /  ARAHKAN DOA' '04  /  06'
  Draw-Text $g 'Lihat Sang Pemberi' 92 214 860 90 $serif $cream
  Draw-Text $g 'Jangan ukur hidup dengan bagian yang diterima orang lain. Minta karunia kepada Allah, sebagaimana tuntunan Surah An-Nisa ayat 32.' 92 382 850 160 $sans $muted
  Draw-Asset $g 'sketsa-04-doa.png' 730 510 240 170
  Draw-Text $g 'Nikmat sahabat bukan bukti Allah melupakan kita. Rezeki dan jalan kebaikan setiap orang berbeda.' 92 600 600 100 $sans $cream
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,760,372,760); $rule.Dispose()
  Draw-Text $g 'HIKMAH TAK SELALU TERLIHAT' 92 812 850 34 $sansBold $gold
  Draw-Text $g 'Nikmat yang datang bisa menjadi ujian; nikmat yang tertunda bisa menjaga dari ujub atau membuka kebaikan lain.' 92 866 850 135 $serifMed $cream
}
Save-Page 'slide-05-jaga-persahabatan.png' {
  param($g)
  Draw-PageBase $g '05  /  JAGA PERSAHABATAN' '05  /  06'
  Draw-Text $g 'Sensor iman masih bekerja' 92 214 860 90 $serif $cream
  Draw-Text $g 'Rasa bersalah saat iri muncul bisa menjadi tanda hati masih peka, selama kita tidak membenarkannya atau menjadikannya alasan untuk menjatuhkan sahabat.' 92 382 850 190 $sans $muted
  Draw-Asset $g 'sketsa-05-persahabatan.png' 750 530 220 140
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,674,372,674); $rule.Dispose()
  Draw-Text $g 'PILIH SIKAP BAIK' 92 730 850 34 $sansBold $gold
  Draw-Text $g 'Akui lintasan hati, lawan hasad, doakan sahabat, dan tetap dukung kebaikannya.' 92 784 850 130 $serifMed $cream
}
Save-Page 'slide-akhir-unspoken-ep70.png' {
  param($g)
  Draw-PageBase $g '06  /  BAWA PULANG' '06  /  06'
  Draw-Text $g "Saat iri datang,`npilih tiga hal:" 92 214 850 166 $serif $cream
  Draw-Text $g '1' 92 500 26 38 $sans $gold; Draw-Text $g 'Jangan pelihara hasad.' 134 500 810 38 $sans $cream
  Draw-Text $g '2' 92 574 26 38 $sans $gold; Draw-Text $g 'Minta karunia Allah untuk diri sendiri.' 134 574 810 38 $sans $cream
  Draw-Text $g '3' 92 648 26 38 $sans $gold; Draw-Text $g 'Tetap jaga dan dukung persahabatan.' 134 648 810 70 $sans $cream
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,754,372,754); $rule.Dispose()
  Draw-Text $g 'UNSPOKEN / EPISODE 70' 92 794 700 54 $serifMed $cream
  Draw-Text $g 'Ustaz Muhammad Nuzul Dzikri' 92 854 850 38 $sansBold $gold
  Draw-Text $g 'Tentang iri, ghibthah, hasad, dan menjaga hati dalam persahabatan.' 92 916 870 60 $sansSmall $muted
  Draw-Asset $g 'sketsa-06-tetap-melangkah.png' 750 990 220 160
}
$sans.Dispose(); $sansSmall.Dispose(); $sansBold.Dispose(); $serif.Dispose(); $serifMed.Dispose(); $serifQuote.Dispose(); $arabic.Dispose()













