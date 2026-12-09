Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793507;
	b=w4OlNd8buCklfbbFXVyYW9KYWR8QTCI0iSVB7LhcREaVOmLeXE7BgYSXbNitxtHlbRVN
	 mNmoacdsiKInDs43lcSLUzRafsV95yo9pRQ/lNviH4rk3kMXXX2bDn1RpEXsSvED3PAPv
	 BB9J+N9RGcrb2c9/WvDYGWXVv3QmZrTyxTHcALbRf5K/9ZKCZvwPUUSlG6MUFhVQEdLX4
	 H7sprSHwUXiXqTM71hrw0d9LKmbLt6i9vPRSSc42cx5yeRP3uHUJhSwN67eLBRc8nUpss
	 XDc1mQVU8mj/BsiZYBoczlG/j3DfCOAES20118hHsmPKqXRau2SP9rciPo1Wi4M+pQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793507;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=Vn/PgCv8h460XvM8rJCXAckgudivCvA0+jy8BpLO9ss=;
	b=vLxy5BwCxFwU61rI9+ZT2ADEZIclxTDSm+Flm/d92Wx4poO7SrNz4bThgSMJbFIPZL0x
	 BvPD41DN/hL2Ejt1VOYPG+RolEJqEvEMgtLV1cXhhIU8H3ZyY0c5zaxqUsUX5M6noVq+u
	 xeV4buTOYaK+yArCNUWCMJjwOKc3v+t4PTBNhk5SZ7GUgMr+nMOw3Ml2HbCm8PvqjNP3f
	 beEp8P3X5YJy3jaHPKnXqqSk+kAe6KDd4tlNw4atHze+Z8Z0fbLKeCHfKtTGHcnTkrA9Z
	 OSLxaiFzJkbrg0G0c/0R3USZMg+ve4lGdo8DT7YWFM7MvtWShIg2PbDHqidio5by3IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=X9FM9cBl;
	arc=none smtp.remote-ip=80.75.33.8
Received: from smtpout00.a1.net (smtpout08.a1.net [80.75.33.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B3B606A31D;
	Wed,  9 Dec 2026 05:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95B3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=X9FM9cBl
Received: from [192.168.0.2] (unknown [100.70.237.21])
	by smtpout00.a1.net (Postfix) with ESMTPA id 4jkkdB2K3kzGrqyd;
	Wed,  9 Dec 2026 06:18:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796793502;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Vn/PgCv8h460XvM8rJCXAckgudivCvA0+jy8BpLO9ss=;
	b=X9FM9cBljq9JMHd0Ksbj2u1VbBaXB4JOjyxmaNGUQ3KH9oYSVv6uB+ZFtQEjcNAswJXQ7h
	8ux1Vxc7XSyoB7WjVGUKUyvLbr15RZRM9u1r27rmuKfujFR+NIyG+HfGZRZ7vY3cy69mQa
	YnJVH4SNwI1ehOEIxsa9HfG4o2z4akt8QlCFYjH2FOBb7VaAuIFnbwCZFKwgB5ni6dFCuT
	9I1OPtgbtiDKTFqy5L4eMip00alxyEfnnQKYW7sOgfa+xtZJuTMRgUxwyM07X8Gqj6lJZC
	VpNyTITk6ckztBTB46vbIwSpHMliuR7i2iNaCFyoFmibwqiqlxZrSVny9WojabOkiz7ZTf
	zuiuo2pKNN8eDD99hqhVFcWEjMjo2o7K7YtznK/KNfNGixzUlxZrtIYkY65+7xrZZ6eyhZ
	4wugbaVV35T3dcd8CSFv6xKJpNWdP8ckjpRqjnQa/XUiSGWBZ8juKA76R0es5vKn9jh1Hc
	/0vXBb8SvoZRCdUNIVxpjlTCwIhYdW5xLp+n8GViP3EXl8O3n5HQNS1aJkzUqgaWkHTLUF
	Owm+geS6DIbWyQf8iYA5KiHn5rKgI/toY+JgWHu04E/DRouhgesWLfjN9vBmPPt9TN3kUO
	ruv/+E7N6Di2VPJp2xCC5PoqDwYQJpzfOOgUvDhpl8Or4YcSJGTJo=
Message-ID: <023eacc7-019f-4200-b29a-0a46cff9e46a@a1.net>
Date: Wed, 9 Dec 2026 06:18:03 +0100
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
Subject: [PATCH RESEND 02/08] viafb: support low clock rates
To: FlorianSchandinat@gmx.de, linux-kernel@vger.kernel.org,
 linux-fbdev@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Level: ***

Get those low-res modes working.
IGA1 also has an additional clock divider.
it extends the usable clock down to about 12.5MHz.
This is rather necessary for dotclocks below 25MHz.

From: Johann Klammer <klammerj@a1.net>
Assisted-by: Gemini 4 Hydrogen
Signed-off-by: Johann Klammer <klammerj@a1.net>
---
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/hw.c	2026-12-05 21:06:25.692339068 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/hw.c	2026-12-05 21:08:42.480342794 +0100
@@ -1498,7 +1498,20 @@ void viafb_fill_crtc_timing(const struct
 		&& viaparinfo->chip_info->gfx_chip_name != UNICHROME_K400)
 		viafb_load_FIFO_reg(iga, var->xres, var->yres);
 
-	viafb_set_vclock(PICOS2KHZ(var->pixclock) * 1000, iga);
+	if (iga == IGA1) {
+		if (var->pixclock > 39750) {
+			via_write_reg_mask(VIASR, 0x01, 8, 8);
+			viafb_set_vclock(PICOS2KHZ(var->pixclock) * 2 * 1000, iga);
+		} else {
+			via_write_reg_mask(VIASR, 0x01, 0, 8);
+			viafb_set_vclock(PICOS2KHZ(var->pixclock) * 1000, iga);
+		}
+	} else {
+		if (var->pixclock > 39750)
+			pr_warn("%s: IGA2 may not support pixel clock below 25.175MHz\n",
+				__func__);
+		viafb_set_vclock(PICOS2KHZ(var->pixclock) * 1000, iga);
+	}
 }
 
 void viafb_init_chip_info(int chip_type)
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/lcd.c	2026-11-04 08:38:55.000000000 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/lcd.c	2026-12-05 21:10:52.252346328 +0100
@@ -574,7 +574,20 @@ void viafb_lcd_set_mode(const struct fb_
 		viafb_load_FIFO_reg(set_iga, set_hres, set_vres);
 
 	fill_lcd_format();
-	viafb_set_vclock(clock, set_iga);
+	if (set_iga == IGA1) {
+		if (var->pixclock > 39750) {
+			via_write_reg_mask(VIASR, 0x01, 8, 8);
+			viafb_set_vclock(2 * clock, set_iga);
+		} else {
+			via_write_reg_mask(VIASR, 0x01, 0, 8);
+			viafb_set_vclock(clock, set_iga);
+		}
+	} else {
+		if (var->pixclock > 39750)
+			pr_warn("%s: IGA2 may not support pixel clock below 25.175MHz\n",
+				__func__);
+		viafb_set_vclock(clock, set_iga);
+	}
 	lcd_patch_skew(plvds_setting_info, plvds_chip_info);
 
 	/* If K8M800, enable LCD Prefetch Mode. */
