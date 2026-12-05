Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509273;
	b=SokA4YDawy10Ux1f5JZG1B+K1phNIesDcrha2rJgXYGVT75HPCz/GspcN4A7/1C0B6kC
	 ktra3hvElPlx3/yZcVStK0D9g2NCwkne/wSw0F5PUkxq8wwhIYtRkJsQUKI9oN+tPHcq6
	 G7CYXzgJXwH3ZzmYCs9KpdYeaVrS/SlRR0wgUUsTaHqZ+/UfrYoJ7SItGw1RE68qEaiUj
	 ELG69FT2nF/if1JQ0zGaxEmAvx4CyCnhBHJq68mzRiV7WZtXSD4dmn5NaA/9cAVFQgkFp
	 fKpyqPP+ebipBfYdmAujWdMW8Ylz27lmRF+dwc5IPlWHOG38PWQkoqcJidJM8/fDrnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509273;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=uilcoIK0FVIvRpOljRNKXuo+BPzz2oZrjXHR1j4LAYw=;
	b=OaqGsPlxxHBdVJmcI9FX495DPMJh0xeHTeZvdDUjDSBjdkvHmWyLKDtL9+gOBQnro4WW
	 HzfstZ8FRTlUlIpZ+/ZrZLnmJluUwPnmZb4Yxv5t0haItVKTTNLqusrIIkTh5/0q7zQZv
	 /JtlLr/SxGgN66X0KY57ietcSuMa6OFcNpYWunX3p0D4kWOapCx0Mx1pL1HuR3PHQnzUm
	 eJC3ozIj8jgZutzl+EjJzorzUmzSd3GGFHa1rpL23VkYbj5mFPkkybUU8aA0lhQqr8KOd
	 DdimtlHZSl++rWuJlLxFHwe/xOHGqaD3A8v6YnalLZnUTNYmvFxJxZPzgXNJdiGM2gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=QsNxq324;
	arc=none smtp.remote-ip=80.75.33.7
Received: from smtpout07.a1.net (smtpout07.a1.net [80.75.33.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B92D606A31F;
	Sat,  5 Dec 2026 22:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B92D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=QsNxq324
Received: from [192.168.0.2] (unknown [100.64.120.221])
	by smtpout07.a1.net (Postfix) with ESMTPA id 4jhjW254XnzGrqnn;
	Sat,  5 Dec 2026 23:21:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796509263;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=uilcoIK0FVIvRpOljRNKXuo+BPzz2oZrjXHR1j4LAYw=;
	b=QsNxq3242R82dQQmNOwYwBJJ6qMNmyDZkk8we7j22XkBl2hTm1/+Rgudlxo8dSuenr8zIz
	Mr0vQMBCTY3JFOScn4dVmd/IxNVVzY6a07iBQjP663A0tSrTacHOncl7WEmFSJ0iQ/9b/x
	IhpcLcory/+IwEtp1yKle/bvdv0KThbRtuHIqwccx903Q1rP+vr36zMOIaj8o2YlZMNQ5F
	6w8r1FkM7UOk0pkSCNuIrv83pDhD/SIEF/tmJBcfdMNSTGy09S3Lq5Tf7Zd6j2afTkj7sM
	HfRu3jgwN2KAI2fJIP2f2pD2Vyv2oxpLhpRiY5Gsyw979nsPhl52ZQjnWFjvjFfLBcV3//
	L4a9lj155LcPlodMRlVXM5ok7dim3heoiD9ykN9oJmrhzRIZUu8PqQYsQ7dO6NJgGL1GnU
	J4Mr+cqYt9kB+wduoE3svnLjZ2dmuFKP5jTqK+IDhQGiqPn1Jre/syuNWS+NlSoPCSnw1E
	tmKxbnj3F/TaV5K7Yo4EuL8dYtFKc9K/B//3l+N+UF7k4BgNFJh7zyMQbzMy7N0QGJJt2g
	LCBHmXmvd4hyUBB4RZcbDEevy6B6qp+jLJg1KGg9Rf0gfKV7gY6UzLeUcjDcaLrQzWL9KN
	cZh/tj+6umVdZbfcqCVIzMtVRu2Smr6eJeDXnxwONeOsQuRcyFAHk=
Message-ID: <3df53a35-5612-461a-9b16-9553cfb66f86@a1.net>
Date: Sat, 5 Dec 2026 23:20:46 +0100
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
Subject: [PATCH 02/08] viafb: support low clock rates
To: FlorianSchandinat@gmx.de, linux-kernel@vger.kernel.org,
 linux-fbdev@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Level: **

Motivation: get those low-res modes working.
IGA1 also has an additional clock divider.
it extends the usable clock down to about 12.5MHz.
This is rather necessary for dotclocks below 25MHz.

Signed-off-by: Johann Klammer <klammerj@a1.net>
---
diff '--color=auto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/hw.c linux-7.3.0-gentoo.work/drivers/video/fbdev/via/hw.c
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/hw.c	2026-12-05 21:06:25.692339068 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/hw.c	2026-12-05 21:08:42.480342794 +0100
@@ -1498,7 +1498,19 @@ void viafb_fill_crtc_timing(const struct
 		&& viaparinfo->chip_info->gfx_chip_name != UNICHROME_K400)
 		viafb_load_FIFO_reg(iga, var->xres, var->yres);
 
-	viafb_set_vclock(PICOS2KHZ(var->pixclock) * 1000, iga);
+	if(iga == IGA1) {
+		if(var->pixclock > 39750) {
+			via_write_reg_mask(VIASR, 0x01, 8,8);
+			viafb_set_vclock(PICOS2KHZ(var->pixclock) * 2 * 1000, iga);
+		} else {
+			via_write_reg_mask(VIASR, 0x01, 0,8);
+			viafb_set_vclock(PICOS2KHZ(var->pixclock) * 1000, iga);
+		}
+	} else {
+		if(var->pixclock > 39750)
+			printk(KERN_WARNING "viafb_fill_crtc_timing: IGA2 may not support pixel clock below 25.175MHz\n");
+		viafb_set_vclock(PICOS2KHZ(var->pixclock) * 1000, iga);
+	}
 }
 
 void viafb_init_chip_info(int chip_type)
diff '--color=auto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/lcd.c linux-7.3.0-gentoo.work/drivers/video/fbdev/via/lcd.c
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/lcd.c	2026-11-04 08:38:55.000000000 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/lcd.c	2026-12-05 21:10:52.252346328 +0100
@@ -574,7 +574,19 @@ void viafb_lcd_set_mode(const struct fb_
 		viafb_load_FIFO_reg(set_iga, set_hres, set_vres);
 
 	fill_lcd_format();
-	viafb_set_vclock(clock, set_iga);
+	if (set_iga == IGA1) {
+		if (var->pixclock > 39750) {
+			via_write_reg_mask(VIASR, 0x01, 8, 8);
+			viafb_set_vclock(2 * clock, set_iga);
+		} else {
+			via_write_reg_mask(VIASR, 0x01, 0,8);
+			viafb_set_vclock(clock, set_iga);
+		}
+	} else {
+		if (var->pixclock > 39750)
+			printk(KERN_WARNING "viafb_lcd_set_mode: IGA2 may not support pixel clock below 25.175MHz\n");
+		viafb_set_vclock(clock, set_iga);
+	}
 	lcd_patch_skew(plvds_setting_info, plvds_chip_info);
 
 	/* If K8M800, enable LCD Prefetch Mode. */
