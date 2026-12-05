Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509437;
	b=GecrfFbWmFB+LelrYpM9grtfsXj8ulRTmkXJVvITSAlgKUplg2qQDZifd487eR9nwgoP
	 A+U0lUDoyYtL4vxbNQRUtxIAl/qYzArm4Jr21p/8naXK4gl7BgQiS9P0VmHQJCx2OeEVg
	 6ZAacBlmWp5Yv8ib6h1icLQ8WaaFEtqre2ogWIOG5TVkE4x6Vwh1nTLCrurIUcZmJaY7S
	 s5tke6PkzQZxF23rMdfyVxscbWaOHRAxQ8/A2aXuov6N7+Yuzp7yUG7movT+IlcWYlA2P
	 lnPUTpVuitsGFwg3vIGAT7NOnSn1pK+L037eoZhtYz4QCos6An2mS59gFxvCkuRhJqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509437;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=mcA9S9D4XiVnBAz7FbW8orWex2odwySTxl38SWcaRys=;
	b=i2VnxmUHFuNStMV+DIMUdwAhjSHjUr5eyTBub/lCmBcYdBHNblU+dDH1FYKD5nVa7Fh2
	 3W4oTWEurQ925TEhrZtXF/efwf5j8149Asyx7aHmzB1Ov25tOll1qDHbxEQmOv1NRsoNf
	 aIk6Xk5N9bb+r4ZG+QoLKWvVsr0gZyP5xd+S6mW0kh4gF1HEwjao75AO8fuCg6ZIlzMNL
	 eZfyUJka/UH+LfKlt2UHBthFDy5qjdRjTUpY9qJ2YvvSqpU8PGl5rX2GN84jbA1qtmClE
	 tJ1Fupn/+PMtdYw4USSgAMg1RKBqtrMTveo+EY+6ai1swLf67d+E7I5OqMkC6uM10dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b="ZX/SEk7L";
	arc=none smtp.remote-ip=80.75.33.3
Received: from smtpout03.a1.net (smtpout03.a1.net [80.75.33.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CC0606A31F;
	Sat,  5 Dec 2026 22:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0CC0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=ZX/SEk7L
Received: from [192.168.0.2] (unknown [100.64.120.221])
	by smtpout03.a1.net (Postfix) with ESMTPA id 4jhjZC0FsnzGrqns;
	Sat,  5 Dec 2026 23:23:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796509427;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=mcA9S9D4XiVnBAz7FbW8orWex2odwySTxl38SWcaRys=;
	b=ZX/SEk7LJNUsLrA4O250hPAkrVkRCsicOSefECschCpRYxn7Ifihbp9sHAjXstxwHWD+MM
	HXStDoypmVmJyDOFFjDKqSc+dE0nNdSKX89X22m/vgyBpMXTtcJjnmr1NIV59fcF/TYrQ4
	3OMCyEPpNZS8ruBiJ2PO3HvC8ounY+9BlYuCzaVmWx0sN09CTY9YTGK9WBdCLKAQZVVuTz
	f2uhC+mumxqkI/uNO7m4xu4qcRa9/S0p5nLZM+Pdcoh2+5aeAGCNkbMxCjwpreCvihgtGW
	ImgeuDsKGlLIjN+Ydrigxe88RjwmKK+5pHvkxJoXp+BfQhWnb94awpexNDG7Rl1NwExjWO
	Y6VRmXYn+hmxeGtK04AzQY99J+FTTPRpLnva71GDVGyh+nqsy61emumxdSLUAI8W7xpXA6
	lZfjbobXw5F3E2IKOpr+lp7hQVgq0L5ofmYSI5xGv2tnk6Ezsc+G5RiqngDkZsHh93w9XN
	tIUsu10hsO4NgsqVfBO9GTYd12l6V0VZejDyzC9unJEDuuhDJ6Vgq7An+pGxvRkNuREJcB
	tBrSFAaedt/4wAp2lo/VoxUlxrc8DKUkwXiLrDPnk67IDlRluweogRrUwigK9g7z43h3yG
	gwnaLTcFWBRVX1Zf7QH9HtIqglDsmHgv0BOU87Ru81ApNSJ2xHAgY=
Message-ID: <25960a54-d148-4061-8ca7-1a70a2252fd2@a1.net>
Date: Sat, 5 Dec 2026 23:23:30 +0100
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
Subject: [PATCH 05/08] viafb: fix cursor position and size
To: FlorianSchandinat@gmx.de, linux-kernel@vger.kernel.org,
 linux-fbdev@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Level: ***

Motivation: get those low-res modes working.
the hardware cursor is ignorant of doublescan.
y coordinate and cursor height has to be doubled, so it displays correctly.

From: [GPT-6]
Signed-off-by: Johann Klammer <klammerj@a1.net>
---
diff '--color=auto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/viafbdev.c linux-7.3.0-gentoo.work/drivers/video/fbdev/via/viafbdev.c
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/viafbdev.c	2026-12-05 21:25:49.332370762 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/viafbdev.c	2026-12-05 21:29:38.968377017 +0100
@@ -774,7 +774,7 @@ static int viafb_cursor(struct fb_info *
 	void __iomem *engine = viapar->shared->vdev->engine_mmio;
 	u32 temp, xx, yy, bg_color = 0, fg_color = 0,
 		chip_name = viapar->shared->chip_info.gfx_chip_name;
-	int i, j = 0, cur_size = 64;
+	int i, cur_size = 64;
 
 	if (info->flags & FBINFO_HWACCEL_DISABLED || info != viafbinfo)
 		return -ENODEV;
@@ -793,6 +793,8 @@ static int viafb_cursor(struct fb_info *
 
 	if (cursor->set & FB_CUR_SETPOS) {
 		yy = cursor->image.dy - info->var.yoffset;
+		if(info->var.vmode & FB_VMODE_DOUBLE)
+			yy *= 2;
 		xx = cursor->image.dx - info->var.xoffset;
 		temp = yy & 0xFFFF;
 		temp |= (xx << 16);
@@ -890,19 +892,46 @@ static int viafb_cursor(struct fb_info *
 			break;
 		}
 
-		if (cur_size == 32) {
-			for (i = 0; i < size; i++) {
-				cr_data->bak[j] = (u32) cr_data->data[i];
-				cr_data->bak[j + 1] = ~cr_data->bak[j];
-				j += 2;
-			}
-		} else {
-			for (i = 0; i < size; i++) {
-				cr_data->bak[j] = (u32) cr_data->data[i];
-				cr_data->bak[j + 1] = 0x0;
-				cr_data->bak[j + 2] = ~cr_data->bak[j];
-				cr_data->bak[j + 3] = ~cr_data->bak[j + 1];
-				j += 4;
+		{
+			int stride = (cursor->image.width + 7) >> 3;
+			int dbl = (info->var.vmode & FB_VMODE_DOUBLE) &&
+				(cursor->image.height <= 32);
+			int row, col, dst = 0;
+
+			if (cur_size == 32) {
+				for (row = 0; row < cursor->image.height; row++) {
+					u32 row_bits = 0;
+					for (col = 0; col < stride; col++)
+						row_bits |= (u32)cr_data->data[row * stride + col] << (col * 8);
+					cr_data->bak[dst] = row_bits;
+					cr_data->bak[dst + 1] = ~row_bits;
+					dst += 2;
+					if (dbl) {
+						cr_data->bak[dst] = row_bits;
+						cr_data->bak[dst + 1] = ~row_bits;
+						dst += 2;
+					}
+				}
+			} else {
+				for (row = 0; row < cursor->image.height; row++) {
+					u32 row_lo = 0, row_hi = 0;
+					for (col = 0; col < stride && col < 4; col++)
+						row_lo |= (u32)cr_data->data[row * stride + col] << (col * 8);
+					for (col = 4; col < stride && col < 8; col++)
+						row_hi |= (u32)cr_data->data[row * stride + col] << ((col - 4) * 8);
+					cr_data->bak[dst] = row_lo;
+					cr_data->bak[dst + 1] = row_hi;
+					cr_data->bak[dst + 2] = ~row_lo;
+					cr_data->bak[dst + 3] = ~row_hi;
+					dst += 4;
+					if (dbl) {
+						cr_data->bak[dst] = row_lo;
+						cr_data->bak[dst + 1] = row_hi;
+						cr_data->bak[dst + 2] = ~row_lo;
+						cr_data->bak[dst + 3] = ~row_hi;
+						dst += 4;
+					}
+				}
 			}
 		}
 
