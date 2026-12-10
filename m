Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870299;
	b=nfQDUoJ0525us9BsIBKkiwC4y4I0ewURPJxg3R2t9mhKMEcyUjoC/dYcze+0LOWuyQ3G
	 wrDlYHxtK+LW1FZWQ6Xerv0/FGzQQT8j5q17LB0gffrxpxdogTzvieElbo0boS1XZ79fX
	 12kGH5YVKMBjGvvECL/EXPUnmxkon5tJ7ZCmmNCdh2DC3kspFFWkW75tjz2bckPE2caU4
	 L8PT0xqIZkqRfShtALnDh2+CLKYrC6vaA+v2k2acaFR3pefdnQFrwIGRnBEtFvbZDXhNv
	 iQrPh1xbEyDO8VpvGxCj8ygIgXq9FsHN/Ez4ciXyy3knutgRhA4CwIwLZ5OqdmJ7r3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870299;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=cQp1Mm5brsAbTXmkU5Rs3Df0jQ+tAitm3D3X9h6IAAY=;
	b=IRXFYNaeyYe5RCMgjLOkU60HNDxL4NCQfy3jnkWKAfF8Ce2kjGRpH9nIaVPH7oJtgU3t
	 DkDK7LNRd2P6GfDh2CIVFGrWg7B2vsc3CpKl2BRH2LJbUCN5FjiMYjf37PPdHEIFKp8ln
	 iO7Ct5aJoQY1GXlU5f9bDeL0xR4lbA6pxWxH8ZiEyVIKE6pJoEneCdMnEqro5F9PitgI5
	 r+6fc4TomSP/Urs6+F8WjjBHPYfuX7RkVS4g70nRYeHWR8n4TS+C2BAFSMuDicE9mJcDu
	 dWzfQ34yAORzYWBcEFTspikRejH+pRUgXHYiXB9gPN9JsZInOXnFrnG0aY7263h4hjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=lia1bloC;
	arc=none smtp.remote-ip=80.75.33.6
Received: from smtpout06.a1.net (smtpout06.a1.net [80.75.33.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A19FB606A31A;
	Thu, 10 Dec 2026 02:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A19FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=lia1bloC
Received: from [192.168.0.2] (unknown [100.72.70.23])
	by smtpout06.a1.net (Postfix) with ESMTPA id 4jlH1y3cYWzGrqnn;
	Thu, 10 Dec 2026 03:38:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796870294;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=cQp1Mm5brsAbTXmkU5Rs3Df0jQ+tAitm3D3X9h6IAAY=;
	b=lia1bloC5w6BV60mTKltoVAy7dkIAmhmbxfcoiel+ovIeJJZAzp/e0YQBt4Zj7cIVy8FOj
	eFjywNLM6jskYv6ithzirgW/0fDSKbVLhtmShGrqBwO1dbNbzx1fFNd0IUFoE7ugldlSD5
	oKBQDRAF7aFHhY8wb3pcVWc/4XTkLhU+6AqtE+sPdm0iNhg0yjDsCi21cD0SMbhe6Hamdu
	DQ3Hy3Rbm1fAZzCCw25CYOzybS0LEbNckcPY0IcP8kFZLtF0144f3Dj4lMdaRxQYnHm05C
	WkKEZGhTYnMXbRwiai3PI6QK3VNvYyLn+nJ8zDKKkdqGt1I+zvhvUk5Excs674LBkLSZLs
	eojgAU1Z6oflFCtHyhPOMv0KYcbMUASXb0ndfN1SRpp+vLF8PO5lUHnqMq5C6HPhsPqGLW
	IDBEFvihHdXQQxL3VTfrWlQ1XikpCOTHllkQ3gMth0iFkB2h8lV5YHj/xbS4KdYbkVNMRt
	ihjEBBLBonqaVa5QLc01YlaXoltVeUd5OK8KonoxEF6sTNQrBnYdgk3R/NkzxLHOXkRSTa
	91/ZP1hgR+ZaCxr0VW8cW9MsCcuB0KksxmvJmML8IfQRMCRpnxKtF2oblaT7Bd29ETMebP
	MUhuvze2YbNp2xJnKrusCkPerPYXwyGRORv4TeVfCXtlBMkUyy7j0=
Message-ID: <e6b0b36e-1f44-4f08-a2ae-1bda23f4b5d1@a1.net>
Date: Thu, 10 Dec 2026 03:37:51 +0100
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
Subject: [PATCH RESEND 01/08] viafb: add doublescan support
To: FlorianSchandinat@gmx.de, linux-kernel@vger.kernel.org,
 linux-fbdev@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Level: **

Get those low-res modes working.
IGA1 has a working doublescan bit. use it.

From: Johann Klammer <klammerj@a1.net>
Assisted-by: Gemini 4 Hydrogen
Signed-off-by: Johann Klammer <klammerj@a1.net>
---
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/hw.c	2026-11-04 08:38:55.000000000 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/hw.c	2026-12-05 20:52:22.244316095 +0100
@@ -1458,6 +1458,7 @@ struct via_display_timing var_to_timing(
 	struct via_display_timing timing;
 	u16 dx = (var->xres - cxres) / 2, dy = (var->yres - cyres) / 2;
 
+	timing.doublescan = !!(var->vmode & FB_VMODE_DOUBLE);
 	timing.hor_addr = cxres;
 	timing.hor_sync_start = timing.hor_addr + var->right_margin + dx;
 	timing.hor_sync_end = timing.hor_sync_start + var->hsync_len;
@@ -1470,6 +1471,14 @@ struct via_display_timing var_to_timing(
 	timing.ver_total = timing.ver_sync_end + var->upper_margin + dy;
 	timing.ver_blank_start = timing.ver_addr + dy;
 	timing.ver_blank_end = timing.ver_total - dy;
+	if (timing.doublescan) {
+		timing.ver_addr *= 2;
+		timing.ver_sync_start *= 2;
+		timing.ver_sync_end *= 2;
+		timing.ver_total = timing.ver_total * 2 + 1;
+		timing.ver_blank_start *= 2;
+		timing.ver_blank_end = timing.ver_blank_end * 2 + 1;
+	}
 	return timing;
 }
 
@@ -2116,4 +2125,5 @@ void viafb_fill_var_timing_info(struct f
 	var->lower_margin = mode->lower_margin;
 	var->vsync_len = mode->vsync_len;
 	var->sync = mode->sync;
+	var->vmode = mode->vmode;
 }
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/via_modesetting.c	2026-11-04 08:38:55.000000000 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/via_modesetting.c	2026-12-05 20:54:48.400320076 +0100
@@ -50,8 +50,9 @@ void via_set_primary_timing(const struct
 		| (raw.ver_total >> (9 - 5) & 0x20)
 		| (raw.ver_addr >> (9 - 6) & 0x40)
 		| (raw.ver_sync_start >> (9 - 7) & 0x80), 0xEF);
-	via_write_reg_mask(VIACR, 0x09, raw.ver_blank_start >> (9 - 5) & 0x20,
-		0x20);
+	via_write_reg_mask(VIACR, 0x09, (timing->doublescan << 7 & 0x80)
+		| (raw.ver_blank_start >> (9 - 5) & 0x20),
+		0xA0);
 	via_write_reg(VIACR, 0x10, raw.ver_sync_start & 0xFF);
 	via_write_reg_mask(VIACR, 0x11, raw.ver_sync_end & 0x0F, 0x0F);
 	via_write_reg(VIACR, 0x12, raw.ver_addr & 0xFF);
@@ -77,6 +78,10 @@ void via_set_secondary_timing(const stru
 {
 	struct via_display_timing raw;
 
+	if (timing->doublescan)
+		pr_warn("%s: IGA2 does not support doublescan\n",
+			__func__);
+
 	raw.hor_total = timing->hor_total - 1;
 	raw.hor_addr = timing->hor_addr - 1;
 	raw.hor_blank_start = timing->hor_blank_start - 1;
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/via_modesetting.h	2026-11-04 08:38:55.000000000 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/via_modesetting.h	2026-12-05 20:55:06.748320576 +0100
@@ -31,6 +31,7 @@ struct via_display_timing {
 	u16 ver_blank_end;
 	u16 ver_sync_start;
 	u16 ver_sync_end;
+	bool doublescan;
 };
 
 
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/viafbdev.c	2026-11-04 08:38:55.000000000 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/viafbdev.c	2026-12-05 20:59:32.472327813 +0100
@@ -178,6 +178,8 @@ static inline int get_var_refresh(struct
 		+ var->hsync_len;
 	vtotal = var->upper_margin + var->yres + var->lower_margin
 		+ var->vsync_len;
+	if (var->vmode & FB_VMODE_DOUBLE)
+		vtotal *= 2;
 	return PICOS2KHZ(var->pixclock) * 1000 / (htotal * vtotal);
 }
 
@@ -190,8 +192,8 @@ static int viafb_check_var(struct fb_var
 
 	DEBUG_MSG(KERN_INFO "viafb_check_var!\n");
 	/* Sanity check */
-	/* HW neither support interlacte nor double-scaned mode */
-	if (var->vmode & FB_VMODE_INTERLACED || var->vmode & FB_VMODE_DOUBLE)
+	/* HW does not support interlace */
+	if (var->vmode & FB_VMODE_INTERLACED)
 		return -EINVAL;
 
 	/* the refresh rate is not important here, as we only want to know
