Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509219;
	b=GBYvYV3d+rpC5jibF4hKuQLLG5a4ZD++TCJSf5e+xcVWBlwytalYZj0QlnDc+XElTiG/
	 EUSaRj3Ve6uIDEY/RGTx8OxdiFtzG6yq/5zZoTeTRSkKah3jkMxi7jOutyrtwdGB22bSq
	 +wb2weX9HtKw0bAmeAB/A6uwrfEJBVgLuCw87XQ9KctKgZND9XwcCHCOj0UbZpXArtX37
	 V/1WMV6U48oPwFwepD4kplp6V/tN+1hFXDJUnmuVbuNPyMNPDvzFXF4EIYzTjM8S8YUTi
	 zyeQt8c8FJAS29iVnjwOCjHc5OGmLGAaNKrbTxcCh9eoPNPH6ZjlOGRJbgM7TXWDQEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509219;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=awaUHGcb1KvsME27HGVlL2he+4IXBwVto/0cGz575zo=;
	b=vbOdM6i2dIPkB1qKgQduHycvBMdMjlPt1uyFLRGB2QpaRSXHKXAIrbsGkdRwstDfMQK0
	 TEPFEhl6PK1RZpd3KzMU99JFcQg8Z6KoRTcD8Zb4OH94i0abPvcp7mETUI7/i6zETftZ3
	 jGxYoIAH7ERjQXAsm61Elp2/H8Ln5VGrYIP/kJ3Cj9lk/+iRreNej6//bMthSo5X3fedo
	 6px8R5aV2aLKrHyMJm4xaa6UFPQWCCOjea5KC/bd34ieAm/aPBKVkkLdl0EtGYM55eme1
	 tSwtP0L7V7zuVvCW7xA/RRFMQyjVR94oEg/dQt/eoE19dVCWoaYJ9SQv7O+LwSPBwng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=M8RYF0T9;
	arc=none smtp.remote-ip=80.75.33.5
Received: from smtpout05.a1.net (smtpout05.a1.net [80.75.33.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F8A1606A31F;
	Sat,  5 Dec 2026 22:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F8A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=M8RYF0T9
Received: from [192.168.0.2] (unknown [100.64.120.221])
	by smtpout05.a1.net (Postfix) with ESMTPA id 4jhjV00PydzGrqnw;
	Sat,  5 Dec 2026 23:20:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796509208;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=awaUHGcb1KvsME27HGVlL2he+4IXBwVto/0cGz575zo=;
	b=M8RYF0T9cTvLlstJ5j+7UW+aAozLCL6kMpmNS4W4aDbPnbqUpsPZfUa05DPf4vK++w3nHq
	GLgIPXqQC0+p65gtptTI2h0ki1Uw5/WNpza26jQlJOL3nCVuKNbrq/R/sixtvwVKHtgMjh
	Oq6hREgsWo1OGW7mfVHvpo8i06Dp15dupjIhg8kO01JERffATU6mz3TSDx+31ppApG4x51
	Ak74AOXFU43jeGNZnQcp2tCWcgrp6GUUX8ikOtZ35GL/ItdfR+9lk10RKI6XY+RrwGf5Zp
	FxmqzBAdEK9nxUt2029rs8LUJMsyCJT1N+qlmEW6We4bA8uRqn42Og+bo5v+bDzximW7Zr
	gBPxZSkVoI0rEW802+j1hYW5OHoK7YjoxRWtAOkzVmnuH7i0JwIe1+fFzjzq6NlH/u9Jjx
	m3IzCRl+digsZkfYkCwO/kdyncq+hxFZ05NB+tlP5OJYS8+Tn5n3im/oI/glNiljal0iBY
	PcduOnc/DycIr+jeatUdM5f6ENM+EJ/LiygX1t251KVvvoovyOqf6b8OyyGtQzm4hPpLuS
	8moxqZ+8yg20mLaisYueUmm1bik9S2uu/MoCj+24quFZl+8JQCy6/mYY7gWhx+aJ2UCipq
	zttwTqmtwOjDxmjkHdGAetVgqj039YhLDOJ08uolNmFJsa2vEGfg4=
Message-ID: <59ad6a8f-a53b-4a7c-9009-04a27cc9e6dd@a1.net>
Date: Sat, 5 Dec 2026 23:19:47 +0100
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
Subject: [PATCH 01/08] viafb: add doublescan support
To: FlorianSchandinat@gmx.de, linux-kernel@vger.kernel.org,
 linux-fbdev@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Level: **

Motivation: get those low-res modes working.
IGA1 has a working doublescan bit. use it.

Signed-off-by: Johann Klammer <klammerj@a1.net>
---
diff '--color=auto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/hw.c linux-7.3.0-gentoo.work/drivers/video/fbdev/via/hw.c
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
+	if(timing.doublescan) {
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
diff '--color=auto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/via_modesetting.c linux-7.3.0-gentoo.work/drivers/video/fbdev/via/via_modesetting.c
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
@@ -77,6 +78,9 @@ void via_set_secondary_timing(const stru
 {
 	struct via_display_timing raw;
 
+        if(timing->doublescan)
+               printk(KERN_WARNING "via_set_secondary_timing: IGA2 does not support doublescan\n");
+
 	raw.hor_total = timing->hor_total - 1;
 	raw.hor_addr = timing->hor_addr - 1;
 	raw.hor_blank_start = timing->hor_blank_start - 1;
diff '--color=auto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/via_modesetting.h linux-7.3.0-gentoo.work/drivers/video/fbdev/via/via_modesetting.h
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/via_modesetting.h	2026-11-04 08:38:55.000000000 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/via_modesetting.h	2026-12-05 20:55:06.748320576 +0100
@@ -31,6 +31,7 @@ struct via_display_timing {
 	u16 ver_blank_end;
 	u16 ver_sync_start;
 	u16 ver_sync_end;
+	bool doublescan;
 };
 
 
diff '--color=auto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/viafbdev.c linux-7.3.0-gentoo.work/drivers/video/fbdev/via/viafbdev.c
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/viafbdev.c	2026-11-04 08:38:55.000000000 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/viafbdev.c	2026-12-05 20:59:32.472327813 +0100
@@ -178,6 +178,7 @@ static inline int get_var_refresh(struct
 		+ var->hsync_len;
 	vtotal = var->upper_margin + var->yres + var->lower_margin
 		+ var->vsync_len;
+	if(var->vmode & FB_VMODE_DOUBLE) vtotal *= 2;
 	return PICOS2KHZ(var->pixclock) * 1000 / (htotal * vtotal);
 }
 
@@ -190,8 +191,8 @@ static int viafb_check_var(struct fb_var
 
 	DEBUG_MSG(KERN_INFO "viafb_check_var!\n");
 	/* Sanity check */
-	/* HW neither support interlacte nor double-scaned mode */
-	if (var->vmode & FB_VMODE_INTERLACED || var->vmode & FB_VMODE_DOUBLE)
+	/* HW does not suport interlace */
+	if (var->vmode & FB_VMODE_INTERLACED)
 		return -EINVAL;
 
 	/* the refresh rate is not important here, as we only want to know
