Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793899;
	b=Nx/6swyGFm3QBrVVau53k3ldkWoRoacgShOD6Hw22cGTtknNgwf/WrlCsaffgb4mmXoK
	 oMmbk2FFZCNQjYY0p/dCsucHlKqC6wPmYKwgAdlj4KODrJunUu580RKy4SE33qMA354Pe
	 k+EbmG/kCCnnzYH2aeHXDKAXJq/ov9qEyiu7tXMLG0NPg9M3ZLrq0gdWpLw0YN6V3niAD
	 pHgHEqRmE/M9MtV6erCAw9PDMwPfebSUf/mCJsEm4TjvHXH73fh8EMNluzhiZhpnX6DPb
	 kDNuliBJzMaFjmzPEJCdC1C/48Zbwhub7mnmtc5WxSj9H48b+skHj2UOfCth3iBpyvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793899;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=9e7qGZ/Swlony1hxLRAdTmHYJktZla9s1sMwAiDM3Xg=;
	b=xE8HVYI+Gi7a24GBvcv2MQBcqWyqg4sK7CcxvbiFgte9lfJgfzZkuRXehBO/hwnp6F18
	 Abwlfl9v9EBXIljarCtD949soNqX9QUEs35NgBl82EQ2/vch9/e1jWZcBdxrtyJVWk/1G
	 TNrv9oT/og0rZr2a/1ToYsE0BXfZY5aNX9sSmJDUrzoz0wEGuiXbfs3ml3+Smej/Aergy
	 bv+XrYtTJ+YA+zyleFeUzP4XHyf+XfTUNaXhmWR3OuCSJIHDBXgT4kCdPWVmsmNCA2fDB
	 X7pJWEvrcfEd3dM5FP+SLZ62zjwQGPheEa4Ml4/XPNmzn0PC5PMJLbnUh6l3OYq7wwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=EHjWv6jz;
	arc=none smtp.remote-ip=80.75.33.7
Received: from smtpout07.a1.net (smtpout07.a1.net [80.75.33.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A17606A31D;
	Wed,  9 Dec 2026 05:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=EHjWv6jz
Received: from [192.168.0.2] (unknown [100.70.237.21])
	by smtpout07.a1.net (Postfix) with ESMTPA id 4jkkmb5wBKzGrqnn;
	Wed,  9 Dec 2026 06:24:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796793888;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9e7qGZ/Swlony1hxLRAdTmHYJktZla9s1sMwAiDM3Xg=;
	b=EHjWv6jzBkRjExUywcFACyOIC0Wmv3xpLFwLCCSFah97N9oMi0WQMax5iNLE/EgQqZDWQn
	AdIy934qLpJdMBUKsvL2a/3pvYGFDAu6UJv8nORH2PAu8CiLRxPc3wF1ztniLhtlSz2dhw
	AnHirWRLUPNX3bf5f80xHmNR0Fu/trnpifdL6KxQ18nCvb2GMzJulsQRRI6XhArFd5rqER
	C85CINzaXjIXscXXToUz6ieYeegzKR8b9RukO1a5z1jTU/2p6TZwOqlcqA+BsnHMc8Gt2J
	2BwqOWrn6m9MBRBf9hpn7+P+PXAgpqk/+yjA8HrkemJxbEhex1jeYcOXxqgCkVx8EheQqc
	yrHsWmqVl5eCLrhCHjafF5xzpjW7gcgUKcssiTDosHwNysbXoILGls09HyPrB1M83H+FNo
	dNTkdVC93IQ8gLmPGWQjE+xtbzy41Y11K7QdIdZAGGJ9uX+ELBqTmHrvflhteWq/X3b/am
	vyOstYVTwfEj0z3wG4VoDV4uxMjgZJj8QvECX7o0eX7Y4LxFympn+NLVfylL+zgg4rPdCP
	UXdtSuL84FhCSVsPcFU1u72vMIiMleJDx8yeixifKlNDcU3UQq0T7g96ownsFpphazNm08
	JsGEkCCQdxJvs5W79TmVeqIe+8/iBBN/4OJDvahm6Zgy7DBmTNi5Q=
Message-ID: <cf2c225f-94f8-4cc7-9a54-92a9d7879bcf@a1.net>
Date: Wed, 9 Dec 2026 06:24:29 +0100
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
Subject: [PATCH RESEND 06/08] viafb: fix and expand list of display modes
To: FlorianSchandinat@gmx.de, linux-kernel@vger.kernel.org,
 linux-fbdev@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Level: **

This adds several lo-resolution modes.
The lo-re modes only work on IGA1. IGA2 lacks the necessary. Clock
divider and doublescan. It also fixes some modes that failed to modeset
because dimensions weren't multiples of eight (1366x768), one that was
mismatched between fb.modes and the table(1440x1050) and thus failed to
set. 1024x600 had excessive line jitter. GPT6 changed the margins to
center it on the display and modified the clock. The chatbot's suspicion 
was that the pll running with rdiv==0  {99, 99, 29, 0} (48.88 MHz) has a 
bad duty cycle or oscillates, or that the hblank calculation was off by 
one. What originally fixed it was flipping the hsync bit via 
''
python3 -c 'f=open("/dev/port","wb",buffering=0); f.seek(0x3c2); f.write(b"\x0f")'
''
The chatbot says that's not valid by the VESA standard, so dropped.
Anyway, there was a bug. now it's gone. The fudged timing seems to have 
fixed it. After I got X working, I get snow at 1920x1080 60 Hz@32bpp on 
ME6000 (which is a computer mainboard). Likely a bandwidth problem as the
clock is over 133MHz. Reducing the frequency helped, so there's a 
1920x1080 50Hz mode in there now. I had tried a reduced blanking too, but 
those. Seem not to work ok on a vga output. Reducing bpp helps, too.

From: Johann Klammer <klammerj@a1.net>
Assisted-by: Gemini 4 Hydrogen
Signed-off-by: Johann Klammer <klammerj@a1.net>
---
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/viamode.c	2026-11-04 08:38:55.000000000 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/viamode.c	2026-12-05 21:33:03.392382585 +0100
@@ -255,6 +255,33 @@ struct VPITTable VPIT = {
 /********************/
 
 static const struct fb_videomode viafb_modes[] = {
+	/* 320x200 @ 70 Hz, 31.5 kHz hsync, 8:5 aspect ratio */
+	{NULL, 70, 320, 200, 79440, 24, 8, 20, 4, 48, 1, 0, FB_VMODE_DOUBLE, 0},
+	/* 320x240 @ 60 Hz, 31.5 kHz hsync, 4:3 aspect ratio */
+	{NULL, 60, 320, 240, 79440, 24, 8, 16, 5, 48, 1, 0, FB_VMODE_DOUBLE, 0},
+	/* 320x240 @ 72 Hz, 36.5 kHz hsync */
+	{NULL, 72, 320, 240, 63492, 24, 8, 16, 4, 48, 2, 0, FB_VMODE_DOUBLE, 0},
+	/* 400x300 @ 56 Hz, 35.2 kHz hsync, 4:3 aspect ratio */
+	{NULL, 56, 400, 300, 55555, 64, 16, 10, 1, 32, 1, 0, FB_VMODE_DOUBLE, 0},
+	/* 400x300 @ 60 Hz, 37.8 kHz hsync */
+	{NULL, 60, 400, 300, 50000, 48, 16, 11, 1, 64, 2, 0, FB_VMODE_DOUBLE, 0},
+	/* 400x300 @ 72 Hz, 48.0 kHz hsync */
+	{NULL, 72, 400, 300, 40000, 32, 24, 11, 19, 64, 3, 0, FB_VMODE_DOUBLE, 0},
+	/* 480x300 @ 56 Hz, 35.2 kHz hsync, 8:5 aspect ratio */
+	{NULL, 56, 480, 300, 46176, 80, 16, 10, 1, 40, 1, 0, FB_VMODE_DOUBLE, 0},
+	/* 480x300 @ 60 Hz, 37.8 kHz hsync */
+	{NULL, 60, 480, 300, 41858, 56, 16, 11, 1, 80, 2, 0, FB_VMODE_DOUBLE, 0},
+	/* 480x300 @ 63 Hz, 39.6 kHz hsync */
+	{NULL, 63, 480, 300, 40000, 56, 16, 11, 1, 80, 2, 0, FB_VMODE_DOUBLE, 0},
+	/* 480x300 @ 72 Hz, 48.0 kHz hsync */
+	{NULL, 72, 480, 300, 33386, 40, 24, 11, 19, 80, 3, 0, FB_VMODE_DOUBLE, 0},
+	/* 512x384 @ 60 Hz, 48.4 kHz hsync, 4:3 aspect ratio */
+	{NULL, 60, 512, 384, 30769, 80, 16, 15, 1, 64, 3, 0, FB_VMODE_DOUBLE, 0},
+	/* 512x384 @ 78 Hz, 31.50 kHz hsync */
+	{NULL, 78, 512, 384, 49603, 48, 16, 16, 1, 64, 3, 0, FB_VMODE_NONINTERLACED, 0},
+	/* 512x384 @ 85 Hz, 34.38 kHz hsync */
+	{NULL, 85, 512, 384, 45454, 48, 16, 16, 1, 64, 3, 0, FB_VMODE_NONINTERLACED, 0},
+	{NULL, 60, 640, 240, 39682, 48, 16, 16, 5, 96, 1, 0, FB_VMODE_DOUBLE, 0},
 	{NULL, 60, 480, 640, 40285, 72, 24, 19, 1, 48, 3, FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 60, 640, 480, 39682, 48, 16, 33, 10, 96, 2, 0, 0, 0},
 	{NULL, 75, 640, 480, 31746, 120, 16, 16, 1, 64, 3, 0, 0, 0},
@@ -272,7 +299,7 @@ static const struct fb_videomode viafb_m
 	{NULL, 60, 848, 480, 31565, 104, 24, 12, 3, 80, 5, FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 60, 856, 480, 31517, 104, 16, 13, 1, 88, 3, FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 60, 1024, 512, 24218, 136, 32, 15, 1, 104, 3, FB_SYNC_VERT_HIGH_ACT, 0, 0},
-	{NULL, 60, 1024, 600, 20423, 144, 40, 18, 1, 104, 3, FB_SYNC_VERT_HIGH_ACT, 0, 0},
+	{NULL, 60, 1024, 600, 20202, 112, 88, 10, 1, 120, 3, FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 60, 1024, 768, 15385, 160, 24, 29, 3, 136, 6, 0, 0, 0},
 	{NULL, 75, 1024, 768, 12703, 176, 16, 28, 1, 96, 3, FB_SYNC_HOR_HIGH_ACT | FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 85, 1024, 768, 10581, 208, 48, 36, 1, 96, 3, FB_SYNC_HOR_HIGH_ACT | FB_SYNC_VERT_HIGH_ACT, 0, 0},
@@ -294,12 +321,11 @@ static const struct fb_videomode viafb_m
 	{NULL, 75, 1280, 1024, 7409, 248, 16, 38, 1, 144, 3, FB_SYNC_HOR_HIGH_ACT | FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 85, 1280, 1024, 6351, 224, 64, 44, 1, 160, 3, FB_SYNC_HOR_HIGH_ACT | FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 60, 1360, 768, 11759, 208, 72, 22, 3, 136, 5, FB_SYNC_HOR_HIGH_ACT | FB_SYNC_VERT_HIGH_ACT, 0, 0},
-	{NULL, 60, 1368, 768, 11646, 216, 72, 23, 1, 144, 3, FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 50, 1368, 768, 14301, 200, 56, 19, 1, 144, 3, FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 60, 1368, 768, 11646, 216, 72, 23, 1, 144, 3, FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 60, 1440, 900, 9372, 232, 80, 25, 3, 152, 6, FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 75, 1440, 900, 7311, 248, 96, 33, 3, 152, 6, FB_SYNC_VERT_HIGH_ACT, 0, 0},
-	{NULL, 60, 1440, 1040, 7993, 248, 96, 33, 1, 152, 3, FB_SYNC_VERT_HIGH_ACT, 0, 0},
+	{NULL, 60, 1440, 1050, 7993, 248, 96, 33, 1, 152, 3, FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 60, 1600, 900, 8449, 256, 88, 26, 3, 168, 5, FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 60, 1600, 1024, 7333, 272, 104, 32, 1, 168, 3, FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 60, 1600, 1200, 6172, 304, 64, 46, 1, 192, 3, FB_SYNC_HOR_HIGH_ACT | FB_SYNC_VERT_HIGH_ACT, 0, 0},
@@ -314,6 +340,7 @@ static const struct fb_videomode viafb_m
 	{NULL, 60, 1280, 720, 13484, 216, 112, 20, 5, 40, 5, FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 50, 1280, 720, 16538, 176, 48, 17, 1, 128, 3, FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 60, 1920, 1080, 5776, 328, 128, 32, 3, 200, 5, FB_SYNC_VERT_HIGH_ACT, 0, 0},
+	{NULL, 50, 1920, 1080, 7067, 312, 112, 26, 3, 200, 5, FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 60, 1920, 1200, 5164, 336, 136, 36, 3, 200, 6, FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 60, 1400, 1050, 8210, 232, 88, 32, 3, 144, 4, FB_SYNC_VERT_HIGH_ACT, 0, 0},
 	{NULL, 75, 1400, 1050, 6398, 248, 104, 42, 3, 144, 4, FB_SYNC_VERT_HIGH_ACT, 0, 0} };
