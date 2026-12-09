Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793767;
	b=Lfwed4wSOwGsEzh5nKlD1pWsJtc1C5abcbSjPJgrGVUu9FwIrO2yAnOLRniz0s2EvZWI
	 UJLLzLjcJ9Zw7A8RPb9Tjxa5FZYgJvfbTXKbM6qnQXMVg/s3resFTfIgxAHWOsvUTf8X0
	 uROi1QUInCjV9w/YcffcuBAgZgsCWZnWCZxnFCBS7UBRXkmVsPBiGPSr5r3/iFZngLRUB
	 3rJWoCOOjPODJLnERmZ6WbyaqQruwdCZ2PHxMnKZDl0h9KCHpMerCiXy7rxMh3VDYaNKg
	 LzMhTCEVNenfYsKND8+Y4332gMHffZAutSvauD1K0F8jyFMKapqfko5WhPNxvv+J/GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793767;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=nCPHwYwYobZVHN04G0cLS/TFIePAhHz0rTKEFtD9FTU=;
	b=O26RDXBx8qGn70XbuQ7vobt28DPV1IhsFtXpnpIZbvX2BBWVr7yWdxPgFD22cHwYamIH
	 3J+QZNbIOVEfyKgVyt0T8qeAUkd4LvV7W9WB6j3FQggAvG6KCG/AeykVipNwPl2VpEuTa
	 Z4CV4iMX+Luyl6kGjlydFrSXKd1mot4lt5SjtE8hIqkmLnzmw0o9tK6YpW+86HxqJyiKe
	 jh/wZfdd+QlTnrKupd6RAq7swp5W1B9Krdzjhdses8RpgOebh7pCLpKyRWtlfAYDhRWMK
	 WDG+OZK354gVW764SmAtDTdzTk2upMBmpchAHHCSQ9lCwpuHUsag99smRddLJRuR2Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=zEyGf7k3;
	arc=none smtp.remote-ip=80.75.33.5
Received: from smtpout05.a1.net (smtpout05.a1.net [80.75.33.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B0E606A31D;
	Wed,  9 Dec 2026 05:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=zEyGf7k3
Received: from [192.168.0.2] (unknown [100.70.237.21])
	by smtpout05.a1.net (Postfix) with ESMTPA id 4jkkkC3pNWzGrqnn;
	Wed,  9 Dec 2026 06:22:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796793763;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=nCPHwYwYobZVHN04G0cLS/TFIePAhHz0rTKEFtD9FTU=;
	b=zEyGf7k3VwTgPuwuRKSQm2J2QVvLQxq1Axk2fzJBG17wxkqVIbrD4xyyq41YjQfZqOeTnt
	UMuk7CJp2oAYvGXYgBskrcuuKW/v69n9e+UhTRASHc8xdQ64LXR1o9alphca4UegRXFipa
	JclOJ2nkfl2X2noXi+8cYsQHe0e7jGvEUS0CMJKBNKVVPZ/hAsrsADmg59OWxHg3+BBdIs
	2FFdVas1nq+Wcm+/56k2WU+qfWN8220Snrz/gUY3spB1h9p2JtjwI5aaNaP19DmNMBiKcc
	1h2P81Csm0m+5YJX844oVlKTbpd9j9YsWbFF++BlMApq82dpqiUkqOyVxIXKOKns9VT7DH
	fjBBf7SztBmWQj3ldzLshrnbrpTORsTFYhtpbNNwwxKkRlFl8FqPQsRLX5DU1f5GrCj73M
	XezKnn8SDNNcy77uis/l5W/JM1SmVvCzmZwu17Yz/u8ojFzcHqnkTgWvi/tqytXWBA4QMC
	FCsj12NEtm/cQpprUMwMEpxomp7rcyUzB/1WqxNaTvJ61GhFEJb68Hhi57Cz2dDO/OgzrX
	hv5VuTrtP26eJWDOTdi/f417Vmt5okGAOMrVU2a0FY0PJ6guMA/fGLPslL+DW+AKfnQ4DI
	3NRmZ1P2ArgKmUk6rrbzP0RuqwMii70yFPync88m3j+mmA/XnWzQc=
Message-ID: <217ada3e-1698-4990-abaa-e7155799699e@a1.net>
Date: Wed, 9 Dec 2026 06:22:24 +0100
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
Subject: [PATCH RESEND 05/08] viafb: fix cursor position and size
To: FlorianSchandinat@gmx.de, linux-kernel@vger.kernel.org,
 linux-fbdev@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Level: ***

To get those low-res modes working.
the hardware cursor is ignorant of doublescan.
y coordinate and cursor height has to be doubled, so it displays correctly.

From: Johann Klammer <klammerj@a1.net>
Assisted-by: Gemini 4 Hydrogen
Signed-off-by: Johann Klammer <klammerj@a1.net>
---
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/viafbdev.c	2026-12-09 05:38:10.556235232 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/viafbdev.c	2026-12-09 05:39:07.720236789 +0100
@@ -776,7 +776,7 @@ static int viafb_cursor(struct fb_info *
 	void __iomem *engine = viapar->shared->vdev->engine_mmio;
 	u32 temp, xx, yy, bg_color = 0, fg_color = 0,
 		chip_name = viapar->shared->chip_info.gfx_chip_name;
-	int i, j = 0, cur_size = 64;
+	int i, cur_size = 64;
 
 	if (info->flags & FBINFO_HWACCEL_DISABLED || info != viafbinfo)
 		return -ENODEV;
@@ -795,6 +795,8 @@ static int viafb_cursor(struct fb_info *
 
 	if (cursor->set & FB_CUR_SETPOS) {
 		yy = cursor->image.dy - info->var.yoffset;
+		if (info->var.vmode & FB_VMODE_DOUBLE)
+			yy *= 2;
 		xx = cursor->image.dx - info->var.xoffset;
 		temp = yy & 0xFFFF;
 		temp |= (xx << 16);
@@ -892,19 +894,51 @@ static int viafb_cursor(struct fb_info *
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
+				  (cursor->image.height <= 32);
+			int row, col, dst = 0;
+
+			if (cur_size == 32) {
+				for (row = 0; row < cursor->image.height; row++) {
+					u32 row_bits = 0;
+
+					for (col = 0; col < stride; col++)
+						row_bits |= (u32)cr_data->data[row * stride + col] <<
+							    (col * 8);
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
+
+					for (col = 0; col < stride && col < 4; col++)
+						row_lo |= (u32)cr_data->data[row * stride + col] <<
+							  (col * 8);
+					for (col = 4; col < stride && col < 8; col++)
+						row_hi |= (u32)cr_data->data[row * stride + col] <<
+							  ((col - 4) * 8);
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
 
