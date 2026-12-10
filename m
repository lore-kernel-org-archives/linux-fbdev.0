Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870330;
	b=BwbxAzR4nVlvybH1/LXUz+a6fBGP5guUJ3Tqx0pSuSQqCe+hl+l0/bEC6i6rkdL0vBAJ
	 XCrGiQ8HRmjBCHauZOf5gAf8BFvrfB/CYKNXKsVF1KJGFWrltXvt3/SdnBrQI5MPiFitR
	 +N+3S3ARzb63y8fVPi2snLr42bs9Yf5jKGdbRfkhEoSPleVL1uFBzOCcCjQF2+D/QgEDh
	 f5Oje0UBdcrNm+PQQpLpSQrVlzl3iVk/NHxXreQ18sac4aJIBkpd/3dztLTKwJMOBtmxL
	 LeVCKWVGfXVRUBTi2fK7NbpxFOrCni09pvbm9FF5aC2/m24jIFKdq6UdQACwS/O7Upg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870330;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=nCPHwYwYobZVHN04G0cLS/TFIePAhHz0rTKEFtD9FTU=;
	b=Y50Hp4PLsoaxUl2B1seP6trGzmv8fdzJ3WJfhfRQFSx/IdyJw5ey6v0ByPZKauwNMIQN
	 M7pDFHwKBwP3fCqDNYboUcCjn9fckzeDjujby2hmOur4vSFTiQkF7px69B2GiJuTmXy1/
	 dqaVna7BSFiMxasmF+ZLJnK5ed1UF+fJcbrB4vBsLif4erYNKYAav0JoS5SnmjAiA1Qy4
	 8mJeKaS4tWuuiHcOTd0kPZCjt6EwNAVU/Q6U4hmNeqmptmMxkT01CDpt6FS4FeEtimJwM
	 FrbLCfEqGekEklKQXUxJWuuMX2yXlyFqS+Y4qJR95EzROuwcgrkkeCGK2J3/NtU52Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b="NGJmFw/Q";
	arc=none smtp.remote-ip=80.75.33.3
Received: from smtpout03.a1.net (smtpout03.a1.net [80.75.33.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D855606A31A;
	Thu, 10 Dec 2026 02:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D855606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=NGJmFw/Q
Received: from [192.168.0.2] (unknown [100.72.70.23])
	by smtpout03.a1.net (Postfix) with ESMTPA id 4jlH2Z5Ms1zGrqnr;
	Thu, 10 Dec 2026 03:38:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796870326;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=nCPHwYwYobZVHN04G0cLS/TFIePAhHz0rTKEFtD9FTU=;
	b=NGJmFw/Q9JE5LDQIX8DbRz3ZLLt/Fr1OFMT9KD/OAuEsI8jD7TQlxWKS7JbUPbumR0YNxG
	D9kR/74gXJHhN5kuVpDU6BLhBEljf1AWR8Pji2fycgWytqOpdP53mdTnaPFa82j9VzScUI
	Arq/Q+Lzqkl8z62tYFl02lsCB+90/J3JOIdme4LJSSWv7et3lwVm13WjO7QefOBIrH7Ngb
	jS5HN09uIqpTqlSiSIc/qhpEOj/JdSQKKqfaIj1J6SIG1iTaeTbq/oNZL011bN2Xz6G+2J
	T5YiSaRbzX8vHo7DM5U8Jfmf6Plq+We2ID3/fQsmgOSl9zq4Rg2FoFV+QP1X+WF7/Sf6HY
	BtnPAeB8C4pae/S4fSFMilVcRwZB2A4gFU4ZLr8yEe3nigAhRWlKKxNpnQnt+xFHXYrMTb
	g/TmSMvVYHYc77tA7TIrBYehMI0PrQVMAbdDh2nxE19cbWlkDoVMNPIbzzsnrcHJienI4w
	M0sLFQQA2Rdec/9XUvZ2Dhj7JGDtEhvneGMJAJYJQRQda4rqcNzodVScNupi8zgBYH/79K
	uswMIbIShBOjOQBIb48vVDf8atnpoOj0/RswW2SmRmkjGPxd92snk3wSetDV0EIYp0tn9o
	Cmwjod0Om4eyy3P6kJUTukfELPiBG/Sebyv+3imuP04cUxQUow9Zo=
Message-ID: <a70279f8-d5ed-40df-b062-9f8f998cade9@a1.net>
Date: Thu, 10 Dec 2026 03:38:27 +0100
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
 
