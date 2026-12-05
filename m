Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.48.128.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509644;
	b=Ujx7g3yowZ+p7G7b8a5LogG26GKCqCFTVnAxgq2K3S2ky7NjjWAGD4r7w6YiOM+x4hyN
	 BATbUXQaWkn9DEfNje5kCWh4p1R8AU9TqcBpcFHgOyG7Q09QQcS0RH4hQrfXdcER3sb0X
	 p0NE60t1mCPDpGHGbsNsr33w4NmrwqbwZItrZ8b2xzAaS0l/YRenW2xurgoHfvNUYo3zl
	 5DAeMrUENtUrk5qlDnIcwH+USNf4xl3OUrPdAF97EHytCBFI6Pv9ZhBNKmvHZRnmzd/Pe
	 YTXrtPAsNdoQ3cvidv7SihMGMGlutNjktrPgmhVHuSuMC5kf9BtVqGRyaGZLcWNevaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509644;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=IVH+4R2l8A3L+44Zpqs2ttb0Uj2SyX/u9gfA/i50h5M=;
	b=dReg4Wnfpq/zskISGXNCqh/WPX1c6yKvN817E9eegc1hwt90nXl8o/5//lx7WgMH5v2X
	 3CFt6R/aE9uZf56QodJd2ddd/IPZxufdqla2hegms1xGLDNKW9xFIq3WhopKVMMBDaSVa
	 nU7VywPGFFrJl90DdRXB7yQE89YARQo/zJdyC6DMu/BYUYPCW99OlOYa3fdl0QCmw4Kfw
	 xt3mMRcxrBciTpEjUaKnvUjs5wXkphsAA0nBJy6c3FSWrCn1gSZeE2frAG3Dx8QCbL6Iu
	 jK7BBNZQZElmxV1KbJEE/yIv/gKYsOe26JsMaIABQ2kIwEECTfvNmypy0EYKISNv66Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=kIfq6H62;
	arc=none smtp.remote-ip=194.48.128.4
Received: from smtpout20.a1.net (smtpout20.a1.net [194.48.128.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368C9606A31F;
	Sat,  5 Dec 2026 22:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 368C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=kIfq6H62
Received: from [192.168.0.2] (unknown [100.64.120.221])
	by smtpout20.a1.net (Postfix) with ESMTPA id 4jhjfH4MVLzGrqnr;
	Sat,  5 Dec 2026 23:27:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796509639;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=IVH+4R2l8A3L+44Zpqs2ttb0Uj2SyX/u9gfA/i50h5M=;
	b=kIfq6H62CVr6tjSNWS/H2QpMfdEksihvo8HJvLhUNQCeVbJL1maiJIfM5/Zi4In4Zgk5P/
	C7yc4rKnNSbm4xMUs5jqiSAxonHupvSUvSWh2eo0lu80V1RGoqKK7Ccl/6dsdRkLtPTFW8
	TOTUTHFbZfgKvKrM33xvTjNMaAF3/inlgXDa5tFRtScdUMII+oAMSgU8vJ9qAV4qLV0HxQ
	iyY2s8LHzcl5DO4akoap4VmrtSwosIAFQ7obVww7qzfzZ8hFd5vggJ8LHeVy99ZXsCrOrT
	NVXAVwJfVftteHUQs46HKLR4x7CM+IdHT/lkpNHUTIXccAy1QjFEpqyILrA3U7wzr2M8xA
	fwxtPi3Xx3SA1qTxNPxzdgoEqbDkDB6S0b9PBKNRAvhw8NsooD5sorfWYEdGtEa6D5ADkP
	gMYDm2i0U2x7PBgCRDGnkbTjJDLbEa4mswsE8Pxhsu77h10pgSxgUB+0pVozMw+Rv0uNdf
	6RWsQJIBw10vNL4KhWoOrUdY0kdEgpJ56+LZz98ucoKyN8T/2DAvnvdKBX8nKY1hHnTdci
	i9vLk+p7fN1DpahTdvbCiLYbkyx66KxZsdJdAbxPpypw1MmfAP7db+vKO2rukwXUqvoHOq
	/aLqIsAESi0UU93WIfl8Kbs1VTJbUF/KtFVv1+rZCFJLhVxYDx5w8=
Message-ID: <8573071c-d19e-4078-a5f7-674f0911dd0b@a1.net>
Date: Sat, 5 Dec 2026 23:27:03 +0100
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Johann Klammer <klammerj@a1.net>
Subject: [PATCH 08/08] viafb: synchronize external and internal mode lists
To: FlorianSchandinat@gmx.de, linux-kernel@vger.kernel.org,
 linux-fbdev@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Level: **

Motivation: get X modesetting working.
The generated mode lists for fbset and X.
It's all table driven, and X/fbdev does not seem to like it if
the mode returned differs from the one it requested.
Having the correct modelines available is a bonus.

Signed-off-by: Johann Klammer <klammerj@a1.net>
---
diff '--color=auto' -uprN linux-7.3.0-gentoo.orig/Documentation/fb/viafb.modelines linux-7.3.0-gentoo.work/Documentation/fb/viafb.modelines
--- linux-7.3.0-gentoo.orig/Documentation/fb/viafb.modelines	1970-01-01 01:00:00.000000000 +0100
+++ linux-7.3.0-gentoo.work/Documentation/fb/viafb.modelines	2026-12-05 09:04:22.875159081 +0100
@@ -0,0 +1,152 @@
+# 320x200 70 Hz
+Modeline "320x200-70" 12.59 320 328 376 400 200 204 205 225 DoubleScan -VSync -HSync
+# 320x240 60 Hz
+Modeline "320x240-60" 12.59 320 328 376 400 240 245 246 262 DoubleScan -VSync -HSync
+# 320x240 72 Hz
+Modeline "320x240-72" 15.75 320 328 376 400 240 244 246 262 DoubleScan -VSync -HSync
+# 400x300 56 Hz
+Modeline "400x300-56" 18.00 400 416 448 512 300 301 302 312 DoubleScan -VSync -HSync
+# 400x300 60 Hz
+Modeline "400x300-60" 20.00 400 416 480 528 300 301 303 314 DoubleScan -VSync -HSync
+# 400x300 72 Hz
+Modeline "400x300-72" 25.00 400 424 488 520 300 319 322 333 DoubleScan -VSync -HSync
+# 480x300 56 Hz
+Modeline "480x300-56" 21.66 480 496 536 616 300 301 302 312 DoubleScan -VSync -HSync
+# 480x300 60 Hz
+Modeline "480x300-60" 23.89 480 496 576 632 300 301 303 314 DoubleScan -VSync -HSync
+# 480x300 63 Hz
+Modeline "480x300-63" 25.00 480 496 576 632 300 301 303 314 DoubleScan -VSync -HSync
+# 480x300 72 Hz
+Modeline "480x300-72" 29.95 480 504 584 624 300 319 322 333 DoubleScan -VSync -HSync
+# 512x384 60 Hz
+Modeline "512x384-60" 32.50 512 528 592 672 384 385 388 403 DoubleScan -VSync -HSync
+# 512x384 78 Hz
+Modeline "512x384-78" 20.16 512 528 592 640 384 385 388 404 -VSync -HSync
+# 512x384 85 Hz
+Modeline "512x384-85" 22.00 512 528 592 640 384 385 388 404 -VSync -HSync
+# 640x240 60 Hz
+Modeline "640x240-60" 25.20 640 656 752 800 240 245 246 262 DoubleScan -VSync -HSync
+# 480x640 60 Hz
+Modeline "480x640-60" 24.82 480 504 552 624 640 641 644 663 +VSync -HSync
+# 640x480 60 Hz
+Modeline "640x480-60" 25.20 640 656 752 800 480 490 492 525 -VSync -HSync
+# 640x480 75 Hz
+Modeline "640x480-75" 31.50 640 656 720 840 480 481 484 500 -VSync -HSync
+# 640x480 85 Hz
+Modeline "640x480-85" 36.00 640 696 752 832 480 481 484 509 -VSync -HSync
+# 640x480 100 Hz
+Modeline "640x480-100" 43.16 640 680 744 848 480 481 484 509 +VSync -HSync
+# 640x480 120 Hz
+Modeline "640x480-120" 52.41 640 680 744 848 480 481 484 515 +VSync -HSync
+# 720x480 60 Hz
+Modeline "720x480-60" 26.72 720 736 808 896 480 481 484 497 +VSync -HSync
+# 720x576 60 Hz
+Modeline "720x576-60" 32.67 720 744 816 912 576 577 580 597 +VSync -HSync
+# 800x600 60 Hz
+Modeline "800x600-60" 39.79 800 840 968 1056 600 601 605 628 +VSync +HSync
+# 800x600 75 Hz
+Modeline "800x600-75" 49.50 800 816 896 1056 600 601 604 625 +VSync +HSync
+# 800x600 85 Hz
+Modeline "800x600-85" 56.21 800 832 896 1048 600 601 604 631 +VSync +HSync
+# 800x600 100 Hz
+Modeline "800x600-100" 68.18 800 848 936 1072 600 601 604 636 +VSync -HSync
+# 800x600 120 Hz
+Modeline "800x600-120" 83.96 800 856 944 1088 600 601 604 643 +VSync -HSync
+# 800x480 60 Hz
+Modeline "800x480-60" 29.76 800 824 896 992 480 483 490 500 +VSync -HSync
+# 848x480 60 Hz
+Modeline "848x480-60" 31.68 848 872 952 1056 480 483 488 500 +VSync -HSync
+# 856x480 60 Hz
+Modeline "856x480-60" 31.73 856 872 960 1064 480 481 484 497 +VSync -HSync
+# 1024x512 60 Hz
+Modeline "1024x512-60" 41.29 1024 1056 1160 1296 512 513 516 531 +VSync -HSync
+# 1024x600 60 Hz
+Modeline "1024x600-60" 49.50 1024 1112 1232 1344 600 601 604 614 +VSync -HSync
+# 1024x768 60 Hz
+Modeline "1024x768-60" 65.00 1024 1048 1184 1344 768 771 777 806 -VSync -HSync
+# 1024x768 75 Hz
+Modeline "1024x768-75" 78.72 1024 1040 1136 1312 768 769 772 800 +VSync +HSync
+# 1024x768 85 Hz
+Modeline "1024x768-85" 94.51 1024 1072 1168 1376 768 769 772 808 +VSync +HSync
+# 1024x768 100 Hz
+Modeline "1024x768-100" 113.31 1024 1096 1208 1392 768 769 772 814 +VSync -HSync
+# 1152x864 75 Hz
+Modeline "1152x864-75" 108.00 1152 1216 1344 1600 864 865 868 900 +VSync +HSync
+# 1280x768 60 Hz
+Modeline "1280x768-60" 80.14 1280 1344 1480 1680 768 769 772 795 +VSync -HSync
+# 1280x768 50 Hz
+Modeline "1280x768-50" 65.18 1280 1336 1464 1648 768 769 772 791 +VSync -HSync
+# 960x600 60 Hz
+Modeline "960x600-60" 45.53 960 992 1088 1216 600 603 609 624 +VSync -HSync
+# 1000x600 60 Hz
+Modeline "1000x600-60" 48.07 1000 1040 1144 1288 600 601 604 622 +VSync -HSync
+# 1024x576 60 Hz
+Modeline "1024x576-60" 47.00 1024 1064 1168 1312 576 577 580 597 +VSync -HSync
+# 1088x612 60 Hz
+Modeline "1088x612-60" 53.12 1088 1136 1240 1392 612 615 620 636 +VSync -HSync
+# 1152x720 60 Hz
+Modeline "1152x720-60" 66.78 1152 1208 1320 1488 720 723 729 748 +VSync -HSync
+# 1200x720 60 Hz
+Modeline "1200x720-60" 70.19 1200 1256 1384 1568 720 721 724 746 +VSync -HSync
+# 1200x900 49 Hz
+Modeline "1200x900-49" 56.49 1200 1211 1243 1264 900 901 911 912 +VSync +HSync
+# 1280x600 60 Hz
+Modeline "1280x600-60" 61.50 1280 1336 1464 1648 600 601 604 622 +VSync -HSync
+# 1280x800 60 Hz
+Modeline "1280x800-60" 83.77 1280 1352 1480 1680 800 803 809 831 +VSync -HSync
+# 1280x960 60 Hz
+Modeline "1280x960-60" 108.00 1280 1376 1488 1800 960 961 964 1000 +VSync +HSync
+# 1280x1024 60 Hz
+Modeline "1280x1024-60" 107.97 1280 1328 1440 1688 1024 1025 1028 1066 +VSync +HSync
+# 1280x1024 75 Hz
+Modeline "1280x1024-75" 134.97 1280 1296 1440 1688 1024 1025 1028 1066 +VSync +HSync
+# 1280x1024 85 Hz
+Modeline "1280x1024-85" 157.46 1280 1344 1504 1728 1024 1025 1028 1072 +VSync +HSync
+# 1360x768 60 Hz
+Modeline "1360x768-60" 85.04 1360 1432 1568 1776 768 771 776 798 +VSync +HSync
+# 1368x768 50 Hz
+Modeline "1368x768-50" 69.93 1368 1424 1568 1768 768 769 772 791 +VSync -HSync
+# 1368x768 60 Hz
+Modeline "1368x768-60" 85.87 1368 1440 1584 1800 768 769 772 795 +VSync -HSync
+# 1440x900 60 Hz
+Modeline "1440x900-60" 106.70 1440 1520 1672 1904 900 903 909 934 +VSync -HSync
+# 1440x900 75 Hz
+Modeline "1440x900-75" 136.78 1440 1536 1688 1936 900 903 909 942 +VSync -HSync
+# 1440x1050 60 Hz
+Modeline "1440x1050-60" 125.11 1440 1536 1688 1936 1050 1051 1054 1087 +VSync -HSync
+# 1600x900 60 Hz
+Modeline "1600x900-60" 118.36 1600 1688 1856 2112 900 903 908 934 +VSync -HSync
+# 1600x1024 60 Hz
+Modeline "1600x1024-60" 136.37 1600 1704 1872 2144 1024 1025 1028 1060 +VSync -HSync
+# 1600x1200 60 Hz
+Modeline "1600x1200-60" 162.02 1600 1664 1856 2160 1200 1201 1204 1250 +VSync +HSync
+# 1600x1200 75 Hz
+Modeline "1600x1200-75" 202.51 1600 1664 1856 2160 1200 1201 1204 1250 +VSync +HSync
+# 1680x1050 60 Hz
+Modeline "1680x1050-60" 146.37 1680 1784 1960 2240 1050 1053 1059 1089 -VSync -HSync
+# 1680x1050 75 Hz
+Modeline "1680x1050-75" 187.30 1680 1800 1976 2272 1050 1053 1059 1099 +VSync -HSync
+# 1792x1344 60 Hz
+Modeline "1792x1344-60" 204.79 1792 1920 2120 2448 1344 1345 1348 1394 +VSync -HSync
+# 1856x1392 60 Hz
+Modeline "1856x1392-60" 218.29 1856 1952 2176 2528 1392 1393 1396 1439 +VSync -HSync
+# 1920x1440 60 Hz
+Modeline "1920x1440-60" 234.03 1920 2048 2256 2600 1440 1441 1444 1500 +VSync -HSync
+# 1920x1440 75 Hz
+Modeline "1920x1440-75" 297.00 1920 2064 2288 2640 1440 1441 1444 1500 +VSync -HSync
+# 2048x1536 60 Hz
+Modeline "2048x1536-60" 267.52 2048 2200 2424 2800 1536 1539 1543 1592 +VSync -HSync
+# 1280x720 60 Hz
+Modeline "1280x720-60" 74.16 1280 1392 1432 1648 720 725 730 750 +VSync -HSync
+# 1280x720 50 Hz
+Modeline "1280x720-50" 60.47 1280 1328 1456 1632 720 721 724 741 +VSync -HSync
+# 1920x1080 60 Hz
+Modeline "1920x1080-60" 173.13 1920 2048 2248 2576 1080 1083 1088 1120 +VSync -HSync
+# 1920x1080 50 Hz
+Modeline "1920x1080-50" 141.50 1920 2032 2232 2544 1080 1083 1088 1114 +VSync -HSync
+# 1920x1200 60 Hz
+Modeline "1920x1200-60" 193.65 1920 2056 2256 2592 1200 1203 1209 1245 +VSync -HSync
+# 1400x1050 60 Hz
+Modeline "1400x1050-60" 121.80 1400 1488 1632 1864 1050 1053 1057 1089 +VSync -HSync
+# 1400x1050 75 Hz
+Modeline "1400x1050-75" 156.30 1400 1504 1648 1896 1050 1053 1057 1099 +VSync -HSync
diff '--color=auto' -uprN linux-7.3.0-gentoo.orig/Documentation/fb/viafb.modes linux-7.3.0-gentoo.work/Documentation/fb/viafb.modes
--- linux-7.3.0-gentoo.orig/Documentation/fb/viafb.modes	2026-11-04 08:38:48.000000000 +0100
+++ linux-7.3.0-gentoo.work/Documentation/fb/viafb.modes	2026-12-05 20:32:46.520284072 +0100
@@ -1,3 +1,64 @@
+#these lo-res ones are from modedb
+#won't work on IGA2
+
+mode "320x200-70"
+#D: 12.59MHz, H: 31.47kHz, V:70Hz
+geometry 320 200 320 200 32
+timings 79440 24 8 20 4 48 1 double true endmode
+mode "320x240-60"
+#D: 12.59MHz, H: 31.47kHz, V:60Hz
+geometry 320 240 320 240 32
+timings 79440 24 8 16 5 48 1 double true endmode
+mode "320x240-72"
+#D: 15.75MHz, H: 39.38kHz, V:72Hz
+geometry 320 240 320 240 32
+timings 63492 24 8 16 4 48 2 double true endmode
+mode "400x300-56"
+#D: 18.00MHz, H: 35.16kHz, V:56Hz
+geometry 400 300 400 300 32
+timings 55555 64 16 10 1 32 1 double true endmode
+mode "400x300-60"
+#D: 20.00MHz, H: 37.88kHz, V:60Hz
+geometry 400 300 400 300 32
+timings 50000 48 16 11 1 64 2 double true endmode
+mode "400x300-72"
+#D: 25.00MHz, H: 48.08kHz, V:72Hz
+geometry 400 300 400 300 32
+timings 40000 32 24 11 19 64 3 double true endmode
+mode "480x300-56"
+#D: 21.66MHz, H: 35.16kHz, V:56Hz
+geometry 480 300 480 300 32
+timings 46176 80 16 10 1 40 1 double true endmode
+mode "480x300-60"
+#D: 23.89MHz, H: 37.80kHz, V:60Hz
+geometry 480 300 480 300 32
+timings 41858 56 16 11 1 80 2 double true endmode
+mode "480x300-63"
+#D: 25.00MHz, H: 39.56kHz, V:63Hz
+geometry 480 300 480 300 32
+timings 40000 56 16 11 1 80 2 double true endmode
+mode "480x300-72"
+#D: 29.95MHz, H: 48.00kHz, V:72Hz
+geometry 480 300 480 300 32
+timings 33386 40 24 11 19 80 3 double true endmode
+mode "512x384-60"
+#D: 32.50MHz, H: 48.36kHz, V:60Hz
+geometry 512 384 512 384 32
+timings 30769 80 16 15 1 64 3 double true endmode
+mode "512x384-78"
+#D: 20.16MHz, H: 31.50kHz, V:78Hz
+geometry 512 384 512 384 32
+timings 49603 48 16 16 1 64 3 endmode
+mode "512x384-85"
+#D: 22.00MHz, H: 34.38kHz, V:85Hz
+geometry 512 384 512 384 32
+timings 45454 48 16 16 1 64 3 endmode
+mode "640x240-60"
+#D: 25.20MHz, H: 31.50kHz, V:60Hz
+geometry 640 240 640 240 32
+timings 39682 48 16 16 5 96 1 double true endmode
+
+
 #
 #
 #   These data are based on the CRTC parameters in
@@ -6,865 +67,251 @@
 #       (C) 2004 VIA Technologies Inc.
 #
 
-#
-#   640x480, 60 Hz, Non-Interlaced (25.175 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      640     480
-#   Scan Frequency      31.469 kHz  59.94 Hz
-#   Sync Width      3.813 us    0.064 ms
-#               12 chars    2 lines
-#   Front Porch     0.636 us    0.318  ms
-#               2 chars     10 lines
-#   Back Porch      1.907 us    1.048  ms
-#               6 chars     33 lines
-#   Active Time     25.422 us   15.253 ms
-#               80 chars    480 lines
-#   Blank Time      6.356 us    1.430 ms
-#               20 chars    45 lines
-#   Polarity        negative    negative
-#
-
+mode "480x640-60"
+#D: 24.82MHz, H: 39.78kHz, V:60Hz
+geometry 480 640 480 640 32
+timings 40285 72 24 19 1 48 3 vsync high endmode
 mode "640x480-60"
-# D: 25.175 MHz, H: 31.469 kHz, V: 59.94 Hz
-    geometry 640 480 640 480 32
-    timings 39722 48 16 33 10 96 2 endmode mode "480x640-60"
-# D: 24.823 MHz, H: 39.780 kHz, V: 60.00 Hz
-    geometry 480 640 480 640 32 timings 39722 72 24 19 1 48 3 endmode
-#
-#   640x480, 75 Hz, Non-Interlaced (31.50 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      640     480
-#   Scan Frequency      37.500 kHz  75.00 Hz
-#   Sync Width      2.032 us    0.080 ms
-#               8 chars     3 lines
-#   Front Porch     0.508 us    0.027 ms
-#               2 chars     1 lines
-#   Back Porch      3.810 us    0.427 ms
-#               15 chars    16 lines
-#   Active Time     20.317 us   12.800 ms
-#               80 chars    480 lines
-#   Blank Time      6.349 us    0.533 ms
-#               25 chars    20 lines
-#   Polarity        negative    negative
-#
-    mode "640x480-75"
-# D: 31.50 MHz, H: 37.500 kHz, V: 75.00 Hz
-    geometry 640 480 640 480 32 timings 31747 120 16 16 1 64 3 endmode
-#
-#   640x480, 85 Hz, Non-Interlaced (36.000 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      640     480
-#   Scan Frequency  43.269 kHz  85.00 Hz
-#   Sync Width      1.556 us    0.069 ms
-#               7 chars     3 lines
-#   Front Porch     1.556 us    0.023 ms
-#               7 chars     1 lines
-#   Back Porch      2.222 us    0.578 ms
-#               10 chars    25 lines
-#   Active Time     17.778 us   11.093 ms
-#               80 chars    480 lines
-#   Blank Time      5.333 us    0.670 ms
-#               24 chars    29 lines
-#   Polarity        negative    negative
-#
-    mode "640x480-85"
-# D: 36.000 MHz, H: 43.269 kHz, V: 85.00 Hz
-    geometry 640 480 640 480 32 timings 27777 80 56 25 1 56 3 endmode
-#
-#   640x480, 100 Hz, Non-Interlaced (43.163 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      640     480
-#   Scan Frequency      50.900 kHz  100.00 Hz
-#   Sync Width      1.483 us    0.058 ms
-#               8 chars     3 lines
-#   Front Porch     0.927 us    0.019 ms
-#               5 chars     1 lines
-#   Back Porch      2.409 us    0.475 ms
-#               13 chars    25 lines
-#   Active Time     14.827 us   9.430 ms
-#               80 chars    480 lines
-#   Blank Time      4.819 us    0.570 ms
-#               26 chars    29 lines
-#   Polarity        positive    positive
-#
-    mode "640x480-100"
-# D: 43.163 MHz, H: 50.900 kHz, V: 100.00 Hz
-    geometry 640 480 640 480 32 timings 23168 104 40 25 1 64 3 endmode
-#
-#   640x480, 120 Hz, Non-Interlaced (52.406 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      640     480
-#   Scan Frequency      61.800 kHz  120.00 Hz
-#   Sync Width      1.221 us    0.048 ms
-#               8 chars         3 lines
-#   Front Porch     0.763 us    0.016 ms
-#               5 chars     1 lines
-#   Back Porch      1.984 us    0.496 ms
-#               13 chars    31 lines
-#   Active Time     12.212 us   7.767 ms
-#               80 chars    480 lines
-#   Blank Time      3.969 us    0.566 ms
-#               26 chars    35 lines
-#   Polarity        positive    positive
-#
-    mode "640x480-120"
-# D: 52.406 MHz, H: 61.800 kHz, V: 120.00 Hz
-    geometry 640 480 640 480 32 timings 19081 104 40 31 1 64 3 endmode
-#
-#   720x480, 60 Hz, Non-Interlaced (26.880 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      720     480
-#   Scan Frequency      30.000 kHz  60.241 Hz
-#   Sync Width      2.679 us    0.099 ms
-#               9 chars     3 lines
-#   Front Porch     0.595 us    0.033 ms
-#               2 chars     1 lines
-#   Back Porch      3.274 us    0.462 ms
-#               11 chars    14 lines
-#   Active Time     26.786 us   16.000 ms
-#               90 chars    480 lines
-#   Blank Time      6.548 us    0.600 ms
-#               22 chars    18 lines
-#   Polarity        positive    positive
-#
-    mode "720x480-60"
-# D: 26.880 MHz, H: 30.000 kHz, V: 60.24 Hz
-    geometry 720 480 720 480 32 timings 37202 88 16 14 1 72 3 endmode
-#
-#   800x480, 60 Hz, Non-Interlaced (29.581 MHz dotclock)
-#
-#               Horizontal    Vertical
-#   Resolution      800         480
-#   Scan Frequency  29.892 kHz  60.00 Hz
-#   Sync Width      2.704 us    100.604 us
-#                   10 chars    3 lines
-#   Front Porch     0.541 us    33.535 us
-#                   2 chars     1 lines
-#   Back Porch      3.245 us    435.949 us
-#                   12 chars    13 lines
-#   Active Time     27.044 us   16.097 ms
-#                   100 chars   480 lines
-#   Blank Time      6.491 us    0.570 ms
-#                   24 chars    17 lines
-#   Polarity        positive    positive
-#
-    mode "800x480-60"
-# D: 29.500 MHz, H: 29.738 kHz, V: 60.00 Hz
-    geometry 800 480 800 480 32 timings 33805 96 24 10 3 72 7 endmode
-#
-#   720x576, 60 Hz, Non-Interlaced (32.668 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      720     576
-#   Scan Frequency      35.820 kHz  60.00 Hz
-#   Sync Width      2.204 us    0.083 ms
-#               9 chars     3 lines
-#   Front Porch     0.735 us    0.027 ms
-#               3 chars     1 lines
-#   Back Porch      2.939 us    0.459 ms
-#               12 chars    17 lines
-#   Active Time     22.040 us   16.080 ms
-#               90 chars    476 lines
-#   Blank Time      5.877 us    0.586 ms
-#               24 chars    21 lines
-#   Polarity        positive    positive
-#
-    mode "720x576-60"
-# D: 32.668 MHz, H: 35.820 kHz, V: 60.00 Hz
-    geometry 720 576 720 576 32 timings 30611 96 24 17 1 72 3 endmode
-#
-#   800x600, 60 Hz, Non-Interlaced (40.00 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      800     600
-#   Scan Frequency      37.879 kHz  60.32 Hz
-#   Sync Width      3.200 us    0.106 ms
-#               16 chars    4 lines
-#   Front Porch     1.000 us    0.026 ms
-#               5 chars     1 lines
-#   Back Porch      2.200 us    0.607 ms
-#               11 chars    23 lines
-#   Active Time     20.000 us   15.840 ms
-#               100 chars   600 lines
-#   Blank Time      6.400 us    0.739 ms
-#               32 chars    28 lines
-#   Polarity        positive    positive
-#
-    mode "800x600-60"
-# D: 40.00 MHz, H: 37.879 kHz, V: 60.32 Hz
-    geometry 800 600 800 600 32
-    timings 25000 88 40 23 1 128 4 hsync high vsync high endmode
-#
-#   800x600, 75 Hz, Non-Interlaced (49.50 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      800     600
-#   Scan Frequency      46.875 kHz  75.00 Hz
-#   Sync Width      1.616 us    0.064 ms
-#               10 chars    3 lines
-#   Front Porch     0.323 us    0.021 ms
-#               2 chars     1 lines
-#   Back Porch      3.232 us    0.448 ms
-#               20 chars    21 lines
-#   Active Time     16.162 us   12.800 ms
-#               100 chars   600 lines
-#   Blank Time      5.172 us    0.533 ms
-#               32 chars    25 lines
-#   Polarity        positive    positive
-#
-    mode "800x600-75"
-# D: 49.50 MHz, H: 46.875 kHz, V: 75.00 Hz
-    geometry 800 600 800 600 32
-    timings 20203 160 16 21 1 80 3 hsync high vsync high endmode
-#
-#   800x600, 85 Hz, Non-Interlaced (56.25 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      800     600
-#   Scan Frequency      53.674 kHz  85.061 Hz
-#   Sync Width      1.138 us    0.056 ms
-#               8 chars     3 lines
-#   Front Porch     0.569 us    0.019 ms
-#               4 chars     1 lines
-#   Back Porch      2.702 us    0.503 ms
-#               19 chars    27 lines
-#   Active Time     14.222 us   11.179 ms
-#               100 chars   600 lines
-#   Blank Time      4.409 us    0.578 ms
-#               31 chars    31 lines
-#   Polarity        positive    positive
-#
-    mode "800x600-85"
-# D: 56.25 MHz, H: 53.674 kHz, V: 85.061 Hz
-    geometry 800 600 800 600 32
-    timings 17777 152 32 27 1 64 3 hsync high vsync high endmode
-#
-#   800x600, 100 Hz, Non-Interlaced (67.50 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      800     600
-#   Scan Frequency      62.500 kHz  100.00 Hz
-#   Sync Width      0.948 us    0.064 ms
-#               8 chars     4 lines
-#   Front Porch     0.000 us    0.112 ms
-#               0 chars     7 lines
-#   Back Porch      3.200 us    0.224 ms
-#               27 chars    14 lines
-#   Active Time     11.852 us   9.600 ms
-#               100 chars   600 lines
-#   Blank Time      4.148 us    0.400 ms
-#               35 chars    25 lines
-#   Polarity        positive    positive
-#
-    mode "800x600-100"
-# D: 67.50 MHz, H: 62.500 kHz, V: 100.00 Hz
-    geometry 800 600 800 600 32
-    timings 14667 216 0 14 7 64 4 hsync high vsync high endmode
-#
-#   800x600, 120 Hz, Non-Interlaced (83.950 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      800     600
-#   Scan Frequency  77.160 kHz  120.00 Hz
-#   Sync Width      1.048 us    0.039 ms
-#               11 chars    3 lines
-#   Front Porch     0.667 us    0.013 ms
-#               7 chars     1 lines
-#   Back Porch      1.715 us    0.507 ms
-#               18 chars    39 lines
-#   Active Time     9.529 us    7.776 ms
-#               100 chars   600 lines
-#   Blank Time      3.431 us    0.557 ms
-#               36 chars    43 lines
-#   Polarity        positive    positive
-#
-    mode "800x600-120"
-# D: 83.950 MHz, H: 77.160 kHz, V: 120.00 Hz
-    geometry 800 600 800 600 32
-    timings 11912 144 56 39 1 88 3 hsync high vsync high endmode
-#
-#   848x480, 60 Hz, Non-Interlaced (31.490 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      848     480
-#   Scan Frequency  29.820 kHz  60.00 Hz
-#   Sync Width      2.795 us    0.099 ms
-#               11 chars    3 lines
-#   Front Porch     0.508 us    0.033 ms
-#               2 chars     1 lines
-#   Back Porch      3.303 us    0.429 ms
-#               13 chars    13 lines
-#   Active Time     26.929 us   16.097 ms
-#               106 chars   480 lines
-#   Blank Time      6.605 us    0.570 ms
-#               26 chars    17 lines
-#   Polarity        positive    positive
-#
-    mode "848x480-60"
-# D: 31.500 MHz, H: 29.830 kHz, V: 60.00 Hz
-    geometry 848 480 848 480 32
-    timings 31746 104 24 12 3 80 5 hsync high vsync high endmode
-#
-#   856x480, 60 Hz, Non-Interlaced (31.728 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      856     480
-#   Scan Frequency  29.820 kHz  60.00 Hz
-#   Sync Width      2.774 us    0.099 ms
-#               11 chars    3 lines
-#   Front Porch     0.504 us    0.033 ms
-#               2 chars     1 lines
-#   Back Porch      3.728 us    0.429 ms
-#               13 chars    13 lines
-#   Active Time     26.979 us   16.097 ms
-#               107 chars   480 lines
-#   Blank Time      6.556 us    0.570 ms
-#               26 chars    17 lines
-#   Polarity        positive    positive
-#
-    mode "856x480-60"
-# D: 31.728 MHz, H: 29.820 kHz, V: 60.00 Hz
-    geometry 856 480 856 480 32
-    timings 31518 104 16 13 1 88 3
-    hsync high vsync high endmode mode "960x600-60"
-# D: 45.250 MHz, H: 37.212 kHz, V: 60.00 Hz
-    geometry 960 600 960 600 32 timings 22099 128 32 15 3 96 6 endmode
-#
-#   1000x600, 60 Hz, Non-Interlaced (48.068 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1000     600
-#   Scan Frequency  37.320 kHz  60.00 Hz
-#   Sync Width      2.164 us    0.080 ms
-#               13 chars    3 lines
-#   Front Porch     0.832 us    0.027 ms
-#               5 chars     1 lines
-#   Back Porch      2.996 us    0.483 ms
-#               18 chars    18 lines
-#   Active Time     20.804 us   16.077 ms
-#               125 chars   600 lines
-#   Blank Time      5.991 us    0.589 ms
-#               36 chars    22 lines
-#   Polarity        negative    positive
-#
-    mode "1000x600-60"
-# D: 48.068 MHz, H: 37.320 kHz, V: 60.00 Hz
-    geometry 1000 600 1000 600 32
-    timings 20834 144 40 18 1 104 3 endmode mode "1024x576-60"
-# D: 46.996 MHz, H: 35.820 kHz, V: 60.00 Hz
-    geometry 1024 576 1024 576 32
-    timings 21278 144 40 17 1 104 3 endmode mode "1024x600-60"
-# D: 48.964 MHz, H: 37.320 kHz, V: 60.00 Hz
-    geometry 1024 600 1024 600 32
-    timings 20461 144 40 18 1 104 3 endmode mode "1088x612-60"
-# D: 52.952 MHz, H: 38.040 kHz, V: 60.00 Hz
-    geometry 1088 612 1088 612 32 timings 18877 152 48 16 3 104 5 endmode
-#
-#   1024x512, 60 Hz, Non-Interlaced (41.291 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1024    512
-#   Scan Frequency  31.860 kHz  60.00 Hz
-#   Sync Width      2.519 us    0.094 ms
-#               13 chars    3 lines
-#   Front Porch     0.775 us    0.031 ms
-#               4 chars     1 lines
-#   Back Porch      3.294 us    0.465 ms
-#               17 chars    15 lines
-#   Active Time     24.800 us   16.070 ms
-#               128 chars   512 lines
-#   Blank Time      6.587 us    0.596 ms
-#               34 chars    19 lines
-#   Polarity        positive    positive
-#
-    mode "1024x512-60"
-# D: 41.291 MHz, H: 31.860 kHz, V: 60.00 Hz
-    geometry 1024 512 1024 512 32
-    timings 24218 126 32 15 1 104 3 hsync high vsync high endmode
-#
-#   1024x600, 60 Hz, Non-Interlaced (48.875 MHz dotclock)
-#
-#                     Horizontal  Vertical
-#   Resolution          1024        768
-#   Scan Frequency      37.252 kHz  60.00 Hz
-#   Sync Width          2.128 us    80.532us
-#                       13 chars    3 lines
-#   Front Porch        0.818 us     26.844 us
-#                       5 chars     1 lines
-#   Back Porch          2.946 us    483.192 us
-#                       18 chars    18 lines
-#   Active Time         20.951 us   16.697 ms
-#                       128 chars   622 lines
-#   Blank Time          5.893 us    0.591 ms
-#                       36 chars    22 lines
-#   Polarity            negative    positive
-#
-#mode "1024x600-60"
-#     # D: 48.875 MHz, H: 37.252 kHz, V: 60.00 Hz
-#     geometry 1024 600 1024 600 32
-#    timings 20460  144 40 18 1 104  3
-# endmode
-#
-#   1024x768, 60 Hz, Non-Interlaced (65.00 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1024        768
-#   Scan Frequency      48.363 kHz  60.00 Hz
-#   Sync Width      2.092 us    0.124 ms
-#               17 chars    6 lines
-#   Front Porch     0.369 us    0.062 ms
-#               3 chars     3 lines
-#   Back Porch      2.462 us    0.601 ms
-#               20 chars    29 lines
-#   Active Time     15.754 us   15.880 ms
-#               128 chars   768 lines
-#   Blank Time      4.923 us    0.786 ms
-#               40 chars    38 lines
-#   Polarity        negative    negative
-#
-    mode "1024x768-60"
-# D: 65.00 MHz, H: 48.363 kHz, V: 60.00 Hz
-    geometry 1024 768 1024 768 32 timings 15385 160 24 29 3 136 6 endmode
-#
-#   1024x768, 75 Hz, Non-Interlaced (78.75 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1024        768
-#   Scan Frequency      60.023 kHz  75.03 Hz
-#   Sync Width      1.219 us    0.050 ms
-#               12 chars    3 lines
-#   Front Porch     0.203 us    0.017 ms
-#               2 chars     1 lines
-#   Back Porch      2.235 us    0.466 ms
-#               22 chars    28 lines
-#   Active Time     13.003 us   12.795 ms
-#               128 chars   768 lines
-#   Blank Time      3.657 us    0.533 ms
-#               36 chars    32 lines
-#   Polarity        positive    positive
-#
-    mode "1024x768-75"
-# D: 78.75 MHz, H: 60.023 kHz, V: 75.03 Hz
-    geometry 1024 768 1024 768 32
-    timings 12699 176 16 28 1 96 3 hsync high vsync high endmode
-#
-#   1024x768, 85 Hz, Non-Interlaced (94.50 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1024        768
-#   Scan Frequency  68.677 kHz  85.00 Hz
-#   Sync Width      1.016 us    0.044 ms
-#               12 chars    3 lines
-#   Front Porch     0.508 us    0.015 ms
-#               6 chars     1 lines
-#   Back Porch      2.201 us    0.524 ms
-#               26 chars    36 lines
-#   Active Time     10.836 us   11.183 ms
-#               128 chars   768 lines
-#   Blank Time      3.725 us    0.582 ms
-#               44 chars    40 lines
-#   Polarity        positive    positive
-#
-    mode "1024x768-85"
-# D: 94.50 MHz, H: 68.677 kHz, V: 85.00 Hz
-    geometry 1024 768 1024 768 32
-    timings 10582 208 48 36 1 96 3 hsync high vsync high endmode
-#
-#   1024x768, 100 Hz, Non-Interlaced (110.0 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1024        768
-#   Scan Frequency      79.023 kHz  99.78 Hz
-#   Sync Width      0.800 us    0.101 ms
-#               11 chars    8 lines
-#   Front Porch     0.000 us    0.000 ms
-#               0 chars     0 lines
-#   Back Porch      2.545 us    0.202 ms
-#               35 chars    16 lines
-#   Active Time     9.309 us    9.719 ms
-#               128 chars   768 lines
-#   Blank Time      3.345 us    0.304 ms
-#               46 chars    24 lines
-#   Polarity        negative    negative
-#
-    mode "1024x768-100"
-# D: 113.3 MHz, H: 79.023 kHz, V: 99.78 Hz
-    geometry 1024 768 1024 768 32
-    timings 8825 280 0 16 0 88 8 endmode mode "1152x720-60"
-# D: 66.750 MHz, H: 44.859 kHz, V: 60.00 Hz
-    geometry 1152 720 1152 720 32 timings 14981 168 56 19 3 112 6 endmode
-#
-#   1152x864, 75 Hz, Non-Interlaced (110.0 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1152        864
-#   Scan Frequency      75.137 kHz  74.99 Hz
-#   Sync Width      1.309 us    0.106 ms
-#               18 chars    8 lines
-#   Front Porch     0.245 us    0.599 ms
-#               3 chars     45 lines
-#   Back Porch      1.282 us    1.132 ms
-#               18 chars    85 lines
-#   Active Time     10.473 us   11.499 ms
-#               144 chars   864 lines
-#   Blank Time      2.836 us    1.837 ms
-#               39 chars    138 lines
-#   Polarity        positive    positive
-#
-    mode "1152x864-75"
-# D: 110.0 MHz, H: 75.137 kHz, V: 74.99 Hz
-    geometry 1152 864 1152 864 32
-    timings 9259 144 24 85 45 144 8
-    hsync high vsync high endmode mode "1200x720-60"
-# D: 70.184 MHz, H: 44.760 kHz, V: 60.00 Hz
-    geometry 1200 720 1200 720 32
-    timings 14253 184 28 22 1 128 3 endmode mode "1280x600-60"
-# D: 61.503 MHz, H: 37.320 kHz, V: 60.00 Hz
-    geometry 1280 600 1280 600 32
-    timings 16260 184 28 18 1 128 3 endmode mode "1280x720-50"
-# D: 60.466 MHz, H: 37.050 kHz, V: 50.00 Hz
-    geometry 1280 720 1280 720 32
-    timings 16538 176 48 17 1 128 3 endmode mode "1280x768-50"
-# D: 65.178 MHz, H: 39.550 kHz, V: 50.00 Hz
-    geometry 1280 768 1280 768 32 timings 15342 184 28 19 1 128 3 endmode
-#
-#   1280x768, 60 Hz, Non-Interlaced (80.136 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1280    768
-#   Scan Frequency  47.700 kHz  60.00 Hz
-#   Sync Width      1.697 us    0.063 ms
-#               17 chars    3 lines
-#   Front Porch     0.799 us    0.021 ms
-#               8 chars     1 lines
-#   Back Porch      2.496 us    0.483 ms
-#               25 chars    23 lines
-#   Active Time     15.973 us   16.101 ms
-#               160 chars   768 lines
-#   Blank Time      4.992 us    0.566 ms
-#               50 chars    27 lines
-#   Polarity        positive    positive
-#
-    mode "1280x768-60"
-# D: 80.13 MHz, H: 47.700 kHz, V: 60.00 Hz
-    geometry 1280 768 1280 768 32
-    timings 12480 200 48 23 1 126 3 hsync high vsync high endmode
-#
-#   1280x800, 60 Hz, Non-Interlaced (83.375 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1280    800
-#   Scan Frequency  49.628 kHz  60.00 Hz
-#   Sync Width      1.631 us    60.450 us
-#                   17 chars    3 lines
-#   Front Porch     0.768 us    20.15 us
-#                   8 chars     1 lines
-#   Back Porch      2.399 us    0.483 ms
-#                   25 chars    24 lines
-#   Active Time     15.352 us   16.120 ms
-#                   160 chars   800 lines
-#   Blank Time      4.798 us    0.564 ms
-#                   50 chars    28 lines
-#   Polarity        negative    positive
-#
-    mode "1280x800-60"
-# D: 83.500 MHz, H: 49.702 kHz, V: 60.00 Hz
-    geometry 1280 800 1280 800 32 timings 11994 200 72 22 3 128 6 endmode
-#
-#   1280x960, 60 Hz, Non-Interlaced (108.00 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1280    960
-#   Scan Frequency  60.000 kHz  60.00 Hz
-#   Sync Width      1.037 us    0.050 ms
-#               14 chars    3 lines
-#   Front Porch     0.889 us    0.017 ms
-#               12 chars    1 lines
-#   Back Porch      2.889 us    0.600 ms
-#               39 chars    36 lines
-#   Active Time     11.852 us   16.000 ms
-#               160 chars   960 lines
-#   Blank Time      4.815 us    0.667 ms
-#               65 chars    40 lines
-#   Polarity        positive    positive
-#
-    mode "1280x960-60"
-# D: 108.00 MHz, H: 60.000 kHz, V: 60.00 Hz
-    geometry 1280 960 1280 960 32
-    timings 9259 312 96 36 1 112 3 hsync high vsync high endmode
-#
-#   1280x1024, 60 Hz, Non-Interlaced (108.00 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1280        1024
-#   Scan Frequency      63.981 kHz  60.02 Hz
-#   Sync Width      1.037 us    0.047 ms
-#               14 chars    3 lines
-#   Front Porch     0.444 us    0.015 ms
-#               6 chars     1 lines
-#   Back Porch      2.297 us    0.594 ms
-#               31 chars    38 lines
-#   Active Time     11.852 us   16.005 ms
-#               160 chars   1024 lines
-#   Blank Time      3.778 us    0.656 ms
-#               51 chars    42 lines
-#   Polarity        positive    positive
-#
-    mode "1280x1024-60"
-# D: 108.00 MHz, H: 63.981 kHz, V: 60.02 Hz
-    geometry 1280 1024 1280 1024 32
-    timings 9260 248 48 38 1 112 3 hsync high vsync high endmode
-#
-#   1280x1024, 75 Hz, Non-Interlaced (135.00 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1280        1024
-#   Scan Frequency      79.976 kHz  75.02 Hz
-#   Sync Width      1.067 us    0.038 ms
-#               18 chars    3 lines
-#   Front Porch     0.119 us    0.012 ms
-#               2 chars     1 lines
-#   Back Porch      1.837 us    0.475 ms
-#               31 chars    38 lines
-#   Active Time     9.481 us    12.804 ms
-#               160 chars   1024 lines
-#   Blank Time      3.022 us    0.525 ms
-#               51 chars    42 lines
-#   Polarity        positive    positive
-#
-    mode "1280x1024-75"
-# D: 135.00 MHz, H: 79.976 kHz, V: 75.02 Hz
-    geometry 1280 1024 1280 1024 32
-    timings 7408 248 16 38 1 144 3 hsync high vsync high endmode
-#
-#   1280x1024, 85 Hz, Non-Interlaced (157.50 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1280        1024
-#   Scan Frequency  91.146 kHz  85.02 Hz
-#   Sync Width      1.016 us    0.033 ms
-#               20 chars    3 lines
-#   Front Porch     0.406 us    0.011 ms
-#               8 chars     1 lines
-#   Back Porch      1.422 us    0.483 ms
-#               28 chars    44 lines
-#   Active Time     8.127 us    11.235 ms
-#               160 chars   1024 lines
-#   Blank Time      2.844 us    0.527 ms
-#               56 chars    48 lines
-#   Polarity        positive    positive
-#
-    mode "1280x1024-85"
-# D: 157.50 MHz, H: 91.146 kHz, V: 85.02 Hz
-    geometry 1280 1024 1280 1024 32
-    timings 6349 224 64 44 1 160 3
-    hsync high vsync high endmode mode "1440x900-60"
-# D: 106.500 MHz, H: 55.935 kHz, V: 60.00 Hz
-    geometry 1440 900 1440 900 32
-    timings 9390 232 80 25 3 152 6
-    hsync high vsync high endmode mode "1440x900-75"
-# D: 136.750 MHz, H: 70.635 kHz, V: 75.00 Hz
-    geometry 1440 900 1440 900 32
-    timings 7315 248 96 33 3 152 6 hsync high vsync high endmode
-#
-#   1440x1050, 60 Hz, Non-Interlaced (125.10 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1440        1050
-#   Scan Frequency      65.220 kHz  60.00 Hz
-#   Sync Width      1.204 us    0.046 ms
-#               19 chars    3 lines
-#   Front Porch     0.760 us    0.015 ms
-#               12 chars    1 lines
-#   Back Porch      1.964 us    0.495 ms
-#               31 chars    33 lines
-#   Active Time     11.405 us   16.099 ms
-#               180 chars   1050 lines
-#   Blank Time      3.928 us    0.567 ms
-#               62 chars    37 lines
-#   Polarity        positive    positive
-#
-    mode "1440x1050-60"
-# D: 125.10 MHz, H: 65.220 kHz, V: 60.00 Hz
-    geometry 1440 1050 1440 1050 32
-    timings 7993 248 96 33 1 152 3
-    hsync high vsync high endmode mode "1600x900-60"
-# D: 118.250 MHz, H: 55.990 kHz, V: 60.00 Hz
-    geometry 1600 900 1600 900 32
-    timings 8415 256 88 26 3 168 5 endmode mode "1600x1024-60"
-# D: 136.358 MHz, H: 63.600 kHz, V: 60.00 Hz
-    geometry 1600 1024 1600 1024 32 timings 7315 272 104 32 1 168 3 endmode
-#
-#   1600x1200, 60 Hz, Non-Interlaced (156.00 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1600        1200
-#   Scan Frequency      76.200 kHz  60.00 Hz
-#   Sync Width      1.026 us    0.105 ms
-#               20 chars    8 lines
-#   Front Porch     0.205 us    0.131 ms
-#               4 chars     10 lines
-#   Back Porch      1.636 us    0.682 ms
-#               32 chars    52 lines
-#   Active Time     10.256 us   15.748 ms
-#               200 chars   1200 lines
-#   Blank Time      2.872 us    0.866 ms
-#               56 chars    66 lines
-#   Polarity        negative    negative
-#
-    mode "1600x1200-60"
-# D: 156.00 MHz, H: 76.200 kHz, V: 60.00 Hz
-    geometry 1600 1200 1600 1200 32 timings 6172 256 32 52 10 160 8 endmode
-#
-#   1600x1200, 75 Hz, Non-Interlaced (202.50 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1600        1200
-#   Scan Frequency  93.750 kHz  75.00 Hz
-#   Sync Width      0.948 us    0.032 ms
-#               24 chars    3 lines
-#   Front Porch     0.316 us    0.011 ms
-#               8 chars     1 lines
-#   Back Porch      1.501 us    0.491 ms
-#               38 chars    46 lines
-#   Active Time     7.901 us    12.800 ms
-#               200 chars   1200 lines
-#   Blank Time      2.765 us    0.533 ms
-#               70 chars    50 lines
-#   Polarity    positive    positive
-#
-    mode "1600x1200-75"
-# D: 202.50 MHz, H: 93.750 kHz, V: 75.00 Hz
-    geometry 1600 1200 1600 1200 32
-    timings 4938 304 64 46 1 192 3
-    hsync high vsync high endmode mode "1680x1050-60"
-# D: 146.250 MHz, H: 65.290 kHz, V: 59.954 Hz
-    geometry 1680 1050 1680 1050 32
-    timings 6814 280 104 30 3 176 6
-    hsync high vsync high endmode mode "1680x1050-75"
-# D: 187.000 MHz, H: 82.306 kHz, V: 74.892 Hz
-    geometry 1680 1050 1680 1050 32
-    timings 5348 296 120 40 3 176 6
-    hsync high vsync high endmode mode "1792x1344-60"
-# D: 202.975 MHz, H: 83.460 kHz, V: 60.00 Hz
-    geometry 1792 1344 1792 1344 32
-    timings 4902 320 128 43 1 192 3
-    hsync high vsync high endmode mode "1856x1392-60"
-# D: 218.571 MHz, H: 86.460 kHz, V: 60.00 Hz
-    geometry 1856 1392 1856 1392 32
-    timings 4577 336 136 45 1 200 3
-    hsync high vsync high endmode mode "1920x1200-60"
-# D: 193.250 MHz, H: 74.556 kHz, V: 60.00 Hz
-    geometry 1920 1200 1920 1200 32
-    timings 5173 336 136 36 3 200 6
-    hsync high vsync high endmode mode "1920x1440-60"
-# D: 234.000 MHz, H:90.000 kHz, V: 60.00 Hz
-    geometry 1920 1440 1920 1440 32
-    timings 4274 344 128 56 1 208 3
-    hsync high vsync high endmode mode "1920x1440-75"
-# D: 297.000 MHz, H:112.500 kHz, V: 75.00 Hz
-    geometry 1920 1440 1920 1440 32
-    timings 3367 352 144 56 1 224 3
-    hsync high vsync high endmode mode "2048x1536-60"
-# D: 267.250 MHz, H: 95.446 kHz, V: 60.00 Hz
-    geometry 2048 1536 2048 1536 32
-    timings 3742 376 152 49 3 224 4 hsync high vsync high endmode
-#
-#   1280x720, 60 Hz, Non-Interlaced (74.481 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1280        720
-#   Scan Frequency      44.760 kHz  60.00 Hz
-#   Sync Width      1.826 us    67.024 ms
-#               17 chars    3 lines
-#   Front Porch     0.752 us    22.341 ms
-#               7 chars     1 lines
-#   Back Porch      2.578 us    491.510 ms
-#               24 chars    22 lines
-#   Active Time     17.186 us   16.086 ms
-#               160 chars   720 lines
-#   Blank Time      5.156 us    0.581 ms
-#               48 chars    26 lines
-#   Polarity        negative    negative
-#
-    mode "1280x720-60"
-# D: 74.481 MHz, H: 44.760 kHz, V: 60.00 Hz
-    geometry 1280 720 1280 720 32 timings 13426 192 64 22 1 136 3 endmode
-#
-#   1920x1080, 60 Hz, Non-Interlaced (172.798 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1920        1080
-#   Scan Frequency      67.080 kHz  60.00 Hz
-#   Sync Width      1.204 us    44.723 ms
-#               26 chars    3 lines
-#   Front Porch     0.694 us    14.908 ms
-#               15 chars     1 lines
-#   Back Porch      1.898 us    506.857 ms
-#               41 chars    34 lines
-#   Active Time     11.111 us   16.100 ms
-#               240 chars   1080 lines
-#   Blank Time      3.796 us    0.566 ms
-#               82 chars    38 lines
-#   Polarity        negative    negative
-#
-    mode "1920x1080-60"
-# D: 74.481 MHz, H: 67.080 kHz, V: 60.00 Hz
-    geometry 1920 1080 1920 1080 32 timings 5787 328 120 34 1 208 3 endmode
-#
-#   1400x1050, 60 Hz, Non-Interlaced (122.61 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1400        1050
-#   Scan Frequency      65.218 kHz  59.99 Hz
-#   Sync Width      1.037 us    0.047 ms
-#               19 chars    3 lines
-#   Front Porch     0.444 us    0.015 ms
-#               11 chars     1 lines
-#   Back Porch      1.185 us    0.188 ms
-#               30 chars    33 lines
-#   Active Time     12.963 us   16.411 ms
-#               175 chars   1050 lines
-#   Blank Time      2.667 us    0.250 ms
-#               60 chars    37 lines
-#   Polarity        negative    positive
-#
-    mode "1400x1050-60"
-# D: 122.750 MHz, H: 65.317 kHz, V: 59.99 Hz
-    geometry 1400 1050 1408 1050 32
-    timings 8214 232 88 32 3 144 4 endmode mode "1400x1050-75"
-# D: 156.000 MHz, H: 82.278 kHz, V: 74.867 Hz
-    geometry 1400 1050 1408 1050 32 timings 6410 248 104 42 3 144 4 endmode
-#
-#   1366x768, 60 Hz, Non-Interlaced (85.86 MHz dotclock)
-#
-#               Horizontal  Vertical
-#   Resolution      1366        768
-#   Scan Frequency      47.700 kHz  60.00 Hz
-#   Sync Width      1.677 us    0.063 ms
-#               18 chars    3 lines
-#   Front Porch     0.839 us    0.021 ms
-#               9 chars     1 lines
-#   Back Porch      2.516 us    0.482 ms
-#               27 chars    23 lines
-#   Active Time     15.933 us   16.101 ms
-#               171 chars   768 lines
-#   Blank Time      5.031 us    0.566 ms
-#               54 chars    27 lines
-#   Polarity        negative    positive
-#
-    mode "1360x768-60"
-# D: 84.750 MHz, H: 47.720 kHz, V: 60.00 Hz
-    geometry 1360 768 1360 768 32
-    timings 11799 208 72 22 3 136 5 endmode mode "1366x768-60"
-# D: 85.86 MHz, H: 47.700 kHz, V: 60.00 Hz
-    geometry 1366 768 1366 768 32
-    timings 11647 216 72 23 1 144 3 endmode mode "1366x768-50"
-# D: 69,924 MHz, H: 39.550 kHz, V: 50.00 Hz
-    geometry 1366 768 1366 768 32 timings 14301 200 56 19 1 144 3 endmode
+#D: 25.20MHz, H: 31.50kHz, V:60Hz
+geometry 640 480 640 480 32
+timings 39682 48 16 33 10 96 2 endmode
+mode "640x480-75"
+#D: 31.50MHz, H: 37.50kHz, V:75Hz
+geometry 640 480 640 480 32
+timings 31746 120 16 16 1 64 3 endmode
+mode "640x480-85"
+#D: 36.00MHz, H: 43.27kHz, V:85Hz
+geometry 640 480 640 480 32
+timings 27780 80 56 25 1 56 3 endmode
+mode "640x480-100"
+#D: 43.16MHz, H: 50.90kHz, V:100Hz
+geometry 640 480 640 480 32
+timings 23167 104 40 25 1 64 3 vsync high endmode
+mode "640x480-120"
+#D: 52.41MHz, H: 61.80kHz, V:120Hz
+geometry 640 480 640 480 32
+timings 19081 104 40 31 1 64 3 vsync high endmode
+mode "720x480-60"
+#D: 26.72MHz, H: 29.82kHz, V:60Hz
+geometry 720 480 720 480 32
+timings 37426 88 16 13 1 72 3 vsync high endmode
+mode "720x576-60"
+#D: 32.67MHz, H: 35.82kHz, V:60Hz
+geometry 720 576 720 576 32
+timings 30611 96 24 17 1 72 3 vsync high endmode
+mode "800x600-60"
+#D: 39.79MHz, H: 37.68kHz, V:60Hz
+geometry 800 600 800 600 32
+timings 25131 88 40 23 1 128 4 hsync high vsync high endmode
+mode "800x600-75"
+#D: 49.50MHz, H: 46.88kHz, V:75Hz
+geometry 800 600 800 600 32
+timings 20202 160 16 21 1 80 3 hsync high vsync high endmode
+mode "800x600-85"
+#D: 56.21MHz, H: 53.64kHz, V:85Hz
+geometry 800 600 800 600 32
+timings 17790 152 32 27 1 64 3 hsync high vsync high endmode
+mode "800x600-100"
+#D: 68.18MHz, H: 63.60kHz, V:100Hz
+geometry 800 600 800 600 32
+timings 14667 136 48 32 1 88 3 vsync high endmode
+mode "800x600-120"
+#D: 83.96MHz, H: 77.17kHz, V:120Hz
+geometry 800 600 800 600 32
+timings 11911 144 56 39 1 88 3 vsync high endmode
+mode "800x480-60"
+#D: 29.76MHz, H: 30.00kHz, V:60Hz
+geometry 800 480 800 480 32
+timings 33602 96 24 10 3 72 7 vsync high endmode
+mode "848x480-60"
+#D: 31.68MHz, H: 30.00kHz, V:60Hz
+geometry 848 480 848 480 32
+timings 31565 104 24 12 3 80 5 vsync high endmode
+mode "856x480-60"
+#D: 31.73MHz, H: 29.82kHz, V:60Hz
+geometry 856 480 856 480 32
+timings 31517 104 16 13 1 88 3 vsync high endmode
+mode "1024x512-60"
+#D: 41.29MHz, H: 31.86kHz, V:60Hz
+geometry 1024 512 1024 512 32
+timings 24218 136 32 15 1 104 3 vsync high endmode
+mode "1024x600-60"
+#D: 49.50MHz, H: 36.83kHz, V:60Hz
+geometry 1024 600 1024 600 32
+timings 20202 112 88 10 1 120 3 vsync high endmode
+mode "1024x768-60"
+#D: 65.00MHz, H: 48.36kHz, V:60Hz
+geometry 1024 768 1024 768 32
+timings 15385 160 24 29 3 136 6 endmode
+mode "1024x768-75"
+#D: 78.72MHz, H: 60.00kHz, V:75Hz
+geometry 1024 768 1024 768 32
+timings 12703 176 16 28 1 96 3 hsync high vsync high endmode
+mode "1024x768-85"
+#D: 94.51MHz, H: 68.68kHz, V:85Hz
+geometry 1024 768 1024 768 32
+timings 10581 208 48 36 1 96 3 hsync high vsync high endmode
+mode "1024x768-100"
+#D: 113.31MHz, H: 81.40kHz, V:100Hz
+geometry 1024 768 1024 768 32
+timings 8825 184 72 42 1 112 3 vsync high endmode
+mode "1152x864-75"
+#D: 108.00MHz, H: 67.50kHz, V:75Hz
+geometry 1152 864 1152 864 32
+timings 9259 256 64 32 1 128 3 hsync high vsync high endmode
+mode "1280x768-60"
+#D: 80.14MHz, H: 47.70kHz, V:60Hz
+geometry 1280 768 1280 768 32
+timings 12478 200 64 23 1 136 3 vsync high endmode
+mode "1280x768-50"
+#D: 65.18MHz, H: 39.55kHz, V:50Hz
+geometry 1280 768 1280 768 32
+timings 15342 184 56 19 1 128 3 vsync high endmode
+mode "960x600-60"
+#D: 45.53MHz, H: 37.44kHz, V:60Hz
+geometry 960 600 960 600 32
+timings 21964 128 32 15 3 96 6 vsync high endmode
+mode "1000x600-60"
+#D: 48.07MHz, H: 37.32kHz, V:60Hz
+geometry 1000 600 1000 600 32
+timings 20803 144 40 18 1 104 3 vsync high endmode
+mode "1024x576-60"
+#D: 47.00MHz, H: 35.82kHz, V:60Hz
+geometry 1024 576 1024 576 32
+timings 21278 144 40 17 1 104 3 vsync high endmode
+mode "1088x612-60"
+#D: 53.12MHz, H: 38.16kHz, V:60Hz
+geometry 1088 612 1088 612 32
+timings 18825 152 48 16 3 104 5 vsync high endmode
+mode "1152x720-60"
+#D: 66.78MHz, H: 44.88kHz, V:60Hz
+geometry 1152 720 1152 720 32
+timings 14974 168 56 19 3 112 6 vsync high endmode
+mode "1200x720-60"
+#D: 70.19MHz, H: 44.76kHz, V:60Hz
+geometry 1200 720 1200 720 32
+timings 14248 184 56 22 1 128 3 vsync high endmode
+mode "1200x900-49"
+#D: 56.49MHz, H: 44.69kHz, V:49Hz
+geometry 1200 900 1200 900 32
+timings 17703 21 11 1 1 32 10 hsync high vsync high endmode
+mode "1280x600-60"
+#D: 61.50MHz, H: 37.32kHz, V:60Hz
+geometry 1280 600 1280 600 32
+timings 16259 184 56 18 1 128 3 vsync high endmode
+mode "1280x800-60"
+#D: 83.77MHz, H: 49.86kHz, V:60Hz
+geometry 1280 800 1280 800 32
+timings 11938 200 72 22 3 128 6 vsync high endmode
+mode "1280x960-60"
+#D: 108.00MHz, H: 60.00kHz, V:60Hz
+geometry 1280 960 1280 960 32
+timings 9259 312 96 36 1 112 3 hsync high vsync high endmode
+mode "1280x1024-60"
+#D: 107.97MHz, H: 63.96kHz, V:60Hz
+geometry 1280 1024 1280 1024 32
+timings 9262 248 48 38 1 112 3 hsync high vsync high endmode
+mode "1280x1024-75"
+#D: 134.97MHz, H: 79.96kHz, V:75Hz
+geometry 1280 1024 1280 1024 32
+timings 7409 248 16 38 1 144 3 hsync high vsync high endmode
+mode "1280x1024-85"
+#D: 157.46MHz, H: 91.12kHz, V:85Hz
+geometry 1280 1024 1280 1024 32
+timings 6351 224 64 44 1 160 3 hsync high vsync high endmode
+mode "1360x768-60"
+#D: 85.04MHz, H: 47.88kHz, V:60Hz
+geometry 1360 768 1360 768 32
+timings 11759 208 72 22 3 136 5 hsync high vsync high endmode
+mode "1368x768-50"
+#D: 69.93MHz, H: 39.55kHz, V:50Hz
+geometry 1368 768 1368 768 32
+timings 14301 200 56 19 1 144 3 vsync high endmode
+mode "1368x768-60"
+#D: 85.87MHz, H: 47.70kHz, V:60Hz
+geometry 1368 768 1368 768 32
+timings 11646 216 72 23 1 144 3 vsync high endmode
+mode "1440x900-60"
+#D: 106.70MHz, H: 56.04kHz, V:60Hz
+geometry 1440 900 1440 900 32
+timings 9372 232 80 25 3 152 6 vsync high endmode
+mode "1440x900-75"
+#D: 136.78MHz, H: 70.65kHz, V:75Hz
+geometry 1440 900 1440 900 32
+timings 7311 248 96 33 3 152 6 vsync high endmode
+mode "1440x1050-60"
+#D: 125.11MHz, H: 64.62kHz, V:60Hz
+geometry 1440 1050 1440 1050 32
+timings 7993 248 96 33 1 152 3 vsync high endmode
+mode "1600x900-60"
+#D: 118.36MHz, H: 56.04kHz, V:60Hz
+geometry 1600 900 1600 900 32
+timings 8449 256 88 26 3 168 5 vsync high endmode
+mode "1600x1024-60"
+#D: 136.37MHz, H: 63.61kHz, V:60Hz
+geometry 1600 1024 1600 1024 32
+timings 7333 272 104 32 1 168 3 vsync high endmode
+mode "1600x1200-60"
+#D: 162.02MHz, H: 75.01kHz, V:60Hz
+geometry 1600 1200 1600 1200 32
+timings 6172 304 64 46 1 192 3 hsync high vsync high endmode
+mode "1600x1200-75"
+#D: 202.51MHz, H: 93.76kHz, V:75Hz
+geometry 1600 1200 1600 1200 32
+timings 4938 304 64 46 1 192 3 hsync high vsync high endmode
+mode "1680x1050-60"
+#D: 146.37MHz, H: 65.34kHz, V:60Hz
+geometry 1680 1050 1680 1050 32
+timings 6832 280 104 30 3 176 6 endmode
+mode "1680x1050-75"
+#D: 187.30MHz, H: 82.44kHz, V:75Hz
+geometry 1680 1050 1680 1050 32
+timings 5339 296 120 40 3 176 6 vsync high endmode
+mode "1792x1344-60"
+#D: 204.79MHz, H: 83.66kHz, V:60Hz
+geometry 1792 1344 1792 1344 32
+timings 4883 328 128 46 1 200 3 vsync high endmode
+mode "1856x1392-60"
+#D: 218.29MHz, H: 86.35kHz, V:60Hz
+geometry 1856 1392 1856 1392 32
+timings 4581 352 96 43 1 224 3 vsync high endmode
+mode "1920x1440-60"
+#D: 234.03MHz, H: 90.01kHz, V:60Hz
+geometry 1920 1440 1920 1440 32
+timings 4273 344 128 56 1 208 3 vsync high endmode
+mode "1920x1440-75"
+#D: 297.00MHz, H: 112.50kHz, V:75Hz
+geometry 1920 1440 1920 1440 32
+timings 3367 352 144 56 1 224 3 vsync high endmode
+mode "2048x1536-60"
+#D: 267.52MHz, H: 95.54kHz, V:60Hz
+geometry 2048 1536 2048 1536 32
+timings 3738 376 152 49 3 224 4 vsync high endmode
+mode "1280x720-60"
+#D: 74.16MHz, H: 45.00kHz, V:60Hz
+geometry 1280 720 1280 720 32
+timings 13484 216 112 20 5 40 5 vsync high endmode
+mode "1280x720-50"
+#D: 60.47MHz, H: 37.05kHz, V:50Hz
+geometry 1280 720 1280 720 32
+timings 16538 176 48 17 1 128 3 vsync high endmode
+mode "1920x1080-60"
+#D: 173.13MHz, H: 67.21kHz, V:60Hz
+geometry 1920 1080 1920 1080 32
+timings 5776 328 128 32 3 200 5 vsync high endmode
+mode "1920x1080-50"
+#D: 141.50MHz, H: 55.62kHz, V:50Hz
+geometry 1920 1080 1920 1080 32
+timings 7067 312 112 26 3 200 5 vsync high endmode
+mode "1920x1200-60"
+#D: 193.65MHz, H: 74.71kHz, V:60Hz
+geometry 1920 1200 1920 1200 32
+timings 5164 336 136 36 3 200 6 vsync high endmode
+mode "1400x1050-60"
+#D: 121.80MHz, H: 65.34kHz, V:60Hz
+geometry 1400 1050 1400 1050 32
+timings 8210 232 88 32 3 144 4 vsync high endmode
+mode "1400x1050-75"
+#D: 156.30MHz, H: 82.44kHz, V:75Hz
+geometry 1400 1050 1400 1050 32
+timings 6398 248 104 42 3 144 4 vsync high endmode
