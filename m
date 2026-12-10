Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870306;
	b=tyH9jkRRUMSoFNC2RqS/ILv1VvY8JSs69vbbgFhprgfNW71RLsKH7oqgauxnSb6SLNgb
	 XEMQrn+Snq31Ocknr+7MCdxBJ96GehpC1pLLtVKp+fRBY+msG1pH+L9J3pMNpIL89/6mo
	 xgIjUia6ZuwSuak8NAa7OYEc4urijqHWH5EDNft+CHdotWVbP7+gAiVY4nHydWY1FZyMG
	 kA+izt4rfJ3frGnQe2ceIJmFipbEPgkKo5A39Y9RSPXO7glE2ntpqHxxmWvhC1iIk3z0o
	 lrRdCK3Y2S5NxOEbABVPuVBKBmF1oUBFtb/4g0gSsRAeLn2U/DvfvyuYm+eRBnBb1AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870306;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=Vn/PgCv8h460XvM8rJCXAckgudivCvA0+jy8BpLO9ss=;
	b=XMJTAjyTtGMu/0KPwNAuuGcMkgogmird0A1jnCBryeM5uQMvNV0hVkobo1wHEPKRt9nT
	 20HGU2bC/mzryFyRHZlSWm4bGU6eaVZDpKdniY9rM0ghWvAzO7BpgyjFgbgMmsQVbqhIS
	 yQ+h/goCvcyO3aySStKlg/jrmPCE1wrOYBNbXTm1VbdjaNgWjZNvwkCYg9r3zeaYSD32I
	 OvxqenTX7CFevmKgOvAwB4m56+Q+R6CvTDPd7fgvTTqszgbtMAIDZC1tAfCD5j+lt9/rK
	 bi6BFoB/mgmxTfuaDo5DRQKBB4B6ROdNG1F8WPi11MfXwYMaXpGthkMsG/SqSY0II8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=4sbBk7AI;
	arc=none smtp.remote-ip=80.75.33.7
Received: from smtpout07.a1.net (smtpout07.a1.net [80.75.33.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA90606A31A;
	Thu, 10 Dec 2026 02:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA90606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=4sbBk7AI
Received: from [192.168.0.2] (unknown [100.72.70.23])
	by smtpout07.a1.net (Postfix) with ESMTPA id 4jlH260PZlzGrqnn;
	Thu, 10 Dec 2026 03:38:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796870302;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Vn/PgCv8h460XvM8rJCXAckgudivCvA0+jy8BpLO9ss=;
	b=4sbBk7AIPn0ZufxzhFhyV2shLi5FkcLKGYmlLhHs+okVMBGFRxE2eoGMwY3gP/3cIpNzC9
	LgXJ4O9YDre4Tb2RohRGyOQKkRU3+KBY9ojCx3xJPer3BaC+JIAKJLdBoCqJXmCL4fCiWD
	KxScEePzt8iCQMgobh0X+SRYNVyff5+NVT7ySQyePBd3n6P1ImU9ui9Jcrl8GguZg6K7vI
	WPU+gHfeKNPFIdZuVJiVJJbxifo8NJUG8FA3EWIBnxM8jpXvoGqsfFkvRreSHN/5ulnqo1
	CCB066n6E2tBCs22Vvl3rImxp49IHNihPApl2+eNf42nWafzEfsRevBr/Oy1PBgH98F8tJ
	7fJwpbGmhxckRa0F86n4YfrmzFMk0ac5xIqxmGhjSQK692e5POPZFpqkAITTqJW/pkncBF
	C3YVa3SeLmcFPIMT26WSn/uIHAN/+0an/NimQ0W5vPOh49nU9AMtggQF2CCrtQxCzQnZiq
	BTkArRoY6O/TiKerTvhdY4ssuodkm/1L1nBkg4G8mdGHOFJBaR+qc/UK3+G2Rq/dTJWZ4e
	jN/vPikz1qgpVEhKgREbCF89TF/toLKL2zbLePFO5ccRDyQCRS7ImecRUeDXQVCDZ6YuzT
	OqF8CD/5+DozzphzFjMV67gMrxo6CyjdnPAsbYeDdZqLGR7/1jEHo=
Message-ID: <026dbaf2-986b-44b6-9e4b-200c674591e6@a1.net>
Date: Thu, 10 Dec 2026 03:38:02 +0100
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
X-Spam-Level: **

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
