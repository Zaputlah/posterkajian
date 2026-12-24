Add-Type -AssemblyName System.Drawing

$out = 'E:\poster dakwah\ustNuzul\19-12-2026'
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

Save-Page 'cover-kajian-sabar-musibah.png' {
  param($g)
  Draw-PageBase $g 'CATATAN KAJIAN' 'GESER UNTUK MEMBACA  >'
  Draw-Text $g 'KITAB / BAB 2 / PASAL 1' 92 216 560 35 $sansSmall $gold
  Draw-Text $g 'Sabar di tengah' 92 312 610 72 $serif $cream
  Draw-Text $g 'ujian dan musibah' 92 386 610 72 $serif $cream
  $rule = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2)
  $g.DrawLine($rule,92,574,300,574); $rule.Dispose()
  Draw-Text $g 'Bagaimana kita memaknainya?' 92 612 550 48 $sans $cream
  Draw-Text $g 'Catatan kajian' 92 690 430 34 $sansSmall $cream
  Draw-Text $g 'Ustadz Muhammad Nuzul Dzikri' 92 730 550 36 $sansBold $cream
  Draw-Text $g "Tadzkiratus Sami' wal Mutakallim`nfi Adab al-'Alim wal-Muta'allim" 92 790 565 64 $sansSmall $muted
  Draw-Text $g 'SABTU, 19 DESEMBER 2026 / 10 RAJAB 1448 H' 92 926 650 30 $sansSmall $muted
  Draw-Text $g 'MASJID NURUL IMAN, BLOK M / PUKUL 07.00 WIB' 92 966 700 32 $sansSmall $muted
  $cover = [System.Drawing.Bitmap]::FromFile($referenceCover)
  $badge = [System.Drawing.Bitmap]::new(212,212)
  $bg = [System.Drawing.Graphics]::FromImage($badge)
  $bg.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $path = [System.Drawing.Drawing2D.GraphicsPath]::new()
  $path.AddEllipse(0,0,212,212)
  $bg.SetClip($path)
  $bg.DrawImage($cover,[System.Drawing.Rectangle]::new(0,0,212,212),[System.Drawing.Rectangle]::new(714,180,212,212),[System.Drawing.GraphicsUnit]::Pixel)
  $bg.ResetClip()
  $border = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(190,210,181,138),2)
  $bg.DrawEllipse($border,1,1,210,210)
  $bg.Dispose(); $path.Dispose(); $border.Dispose(); $cover.Dispose()
  $g.DrawImage($badge,714,178,212,212); $badge.Dispose()
}

Save-Page 'slide-01-kabar-gembira.png' {
  param($g)
  Draw-PageBase $g '01  /  SABAR' '01  /  06'
  Draw-Text $g "Kabar gembira`nbagi yang sabar" 92 214 850 166 $serif $cream
  Draw-Text $g 'Allah menyampaikan kabar gembira bagi orang-orang yang bersabar. Sabar bukan berarti ujian terasa ringan; sabar menjaga arah saat hati sedang berat.' 92 460 840 220 $sans $muted
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,766,372,766); $rule.Dispose()
  Draw-Text $g 'Bergembiralah orang-orang yang sabar.' 92 824 850 58 $serifQuote $cream
  Draw-Text $g 'وَبَشِّرِ الصَّابِرِينَ' 92 890 850 50 $arabic $gold ([System.Drawing.StringAlignment]::Far)
  Draw-Text $g 'WABASYIRIS SHABIRIN / QS. AL-BAQARAH: 155' 92 944 850 34 $sansSmall $gold
  Draw-Text $g 'Kesabaran adalah jalan yang dijalani, bukan perasaan yang harus langsung sempurna.' 92 1010 830 90 $sansSmall $muted
}

Save-Page 'slide-02-istirja-dan-muhasabah.png' {
  param($g)
  Draw-PageBase $g '02  /  MAKNA MUSIBAH' '02  /  06'
  Draw-Text $g "Musibah, lalu`nkembali kepada Allah" 92 214 860 170 $serif $cream
  Draw-Text $g 'Ujian tak hanya berupa sakit atau kehilangan fisik. Kecemasan dan hal yang tak berjalan sesuai harapan pun bisa terasa berat.' 92 458 850 152 $sans $muted
  Draw-Text $g 'إِنَّا لِلَّٰهِ وَإِنَّا إِلَيْهِ رَاجِعُونَ' 92 642 850 58 $arabic $gold ([System.Drawing.StringAlignment]::Far)
  Draw-Text $g "Inna lillahi wa inna ilaihi raji'un." 92 710 860 50 $serifQuote $gold
  Draw-Text $g 'Kita milik Allah, dan kepada-Nya kita kembali.' 92 774 840 42 $sansBold $cream
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,850,372,850); $rule.Dispose()
  Draw-Text $g 'Istirja mengingatkan hati tentang arah pulang. Musibah juga dapat menjadi ruang untuk muhasabah dan memperbarui taubat.' 92 900 850 150 $sans $muted
}

Save-Page 'slide-03-selawat-dan-rahmat.png' {
  param($g)
  Draw-PageBase $g '03  /  JANJI ALLAH' '03  /  06'
  Draw-Text $g "Selawat dari Allah:`nluas maknanya" 92 214 860 170 $serif $cream
  Draw-Text $g 'Dalam kajian ini, selawat Allah dijelaskan dengan makna ampunan, rahmat, keberkahan, kemuliaan, dan kelembutan bagi hamba yang bersabar.' 92 458 850 208 $sans $muted
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,750,372,750); $rule.Dispose()
  Draw-Text $g 'Sabar bukan kehilangan rasa. Ia menjaga hati tetap berharap kepada rahmat Allah.' 92 808 850 144 $serifMed $gold
  Draw-Text $g 'Sabar dan ikhlas punya tingkatan; Allah mengetahui usaha hamba dalam menapakinya.' 92 1000 850 90 $sansSmall $muted
}

Save-Page 'slide-04-melatih-sabar.png' {
  param($g)
  Draw-PageBase $g '04  /  PROSES BERSABAR' '04  /  06'
  Draw-Text $g 'Sabar itu dilatih' 92 214 860 90 $serif $cream
  Draw-Text $g 'Menahan lisan dan sikap saat emosi datang sering lebih sulit daripada bereaksi spontan. Karena itu, sabar tumbuh melalui latihan.' 92 382 850 190 $sans $muted
  Draw-Text $g 'YATASABBAR' 92 674 850 44 $sansBold $gold
  Draw-Text $g 'يَتَصَبَّرُ' 92 710 850 48 $arabic $gold ([System.Drawing.StringAlignment]::Far)
  Draw-Text $g 'Berusaha melatih diri untuk bersabar, meski belum terasa mudah di awal.' 92 772 850 116 $serifMed $cream
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,918,372,918); $rule.Dispose()
  Draw-Text $g 'Latihan kecil: beri jeda sebelum menjawab, jaga lisan, lalu pilih sikap yang diridai Allah.' 92 970 850 110 $sans $muted
}

Save-Page 'slide-05-iman-ilmu-dan-tanya-jawab.png' {
  param($g)
  Draw-PageBase $g '05  /  IMAN & AMAL' '05  /  06'
  Draw-Text $g "Iman bertumbuh`ndalam proses" 92 214 860 166 $serif $cream
  Draw-Text $g 'Ketenangan dan manisnya iman bukan sekadar sugesti. Harapan akhirat menguatkan kita untuk menjalani hal yang berat.' 92 454 850 146 $sans $muted
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,650,372,650); $rule.Dispose()
  Draw-Text $g 'BELAJAR BERTAHAP' 92 700 850 34 $sansBold $gold
  Draw-Text $g 'Para sahabat mempelajari ayat setahap demi setahap sambil mengamalkannya. Ilmu yang dicari menambah iman dan menjadi amal.' 92 748 850 148 $sans $cream
  Draw-Text $g 'Dari sesi tanya jawab: menguatkan hati saat menghadapi ujian keluarga maupun kehilangan.' 92 970 850 95 $sansSmall $muted
}

Save-Page 'slide-akhir-kajian-sabar-musibah.png' {
  param($g)
  Draw-PageBase $g '06  /  BAWA PULANG' '06  /  06'
  Draw-Text $g "Saat ujian datang,`ningat tiga hal:" 92 214 850 166 $serif $cream
  Draw-Text $g '1' 92 500 26 38 $sans $gold
  Draw-Text $g 'Latih diri untuk bersabar.' 134 500 810 38 $sans $cream
  Draw-Text $g '2' 92 574 26 38 $sans $gold
  Draw-Text $g 'Resapi makna istirja dengan hati.' 134 574 810 38 $sans $cream
  Draw-Text $g '3' 92 648 26 38 $sans $gold
  Draw-Text $g 'Jaga lisan, terus berdoa dan berharap kepada Allah.' 134 648 810 70 $sans $cream
  $rule=[System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(165,210,181,138),2); $g.DrawLine($rule,92,754,372,754); $rule.Dispose()
  Draw-Text $g 'Catatan kajian' 92 794 700 54 $serifMed $cream
  Draw-Text $g 'Ustadz Muhammad Nuzul Dzikri' 92 854 800 38 $serifMed $gold
  Draw-Text $g 'Tadzkiratus Sami'' wal Mutakallim fi Adab al-''Alim wal-Muta''allim / Bab 2, Pasal 1' 92 916 870 60 $sansSmall $muted
  Draw-Text $g 'Sabtu, 19 Desember 2026 / 10 Rajab 1448 H' 92 1024 870 30 $sansSmall $muted
  Draw-Text $g 'Pukul 07.00 WIB / Masjid Nurul Iman, Blok M' 92 1064 870 30 $sansSmall $muted
}

$sans.Dispose(); $sansSmall.Dispose(); $sansBold.Dispose(); $serif.Dispose(); $serifMed.Dispose(); $serifQuote.Dispose(); $arabic.Dispose()








