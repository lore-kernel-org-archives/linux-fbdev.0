Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216178;
	b=woaf7lPE+/uSezxDaWHf0I/674LmzmOtIkBIGfr4M3kZu6ZRJDTMvtrD79RAdRZAkx9L
	 DnU6So/DGgy6h0Wor40pvO6Pb4GrtFYyytloiH+pXolPKNJCa64Y8MiQLNE7Rbuzs+lxD
	 Oq3ZB6RR3t8Cy8F7ZtFin8103PJNHBHLQF6hhis1MvWa122eGsvNrBxGCZ1KEWcXyiKHn
	 F12zHCXPBsfJJLGY7zv9ZfffLZiPrAlxz74EdE1GBCjpxKT5Qm3lqu8bTljRMEb4QElzW
	 MQzm86RSe12Unqkf5X5GxSoqKuoHGs6c4DGC+dl1yhFL6QaOFKTtRfezjxQs9G5vjew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216178;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nE/LWzI3wwsLR15xxH3cebuYsD3P6CZWUzrGVHDIqnU=;
	b=JW9eh/0P64z7ieK+OL/v6/wMlagZz3L0jSXztwVu5P1vT7sd8H26Fifx6NULKiEBR5DC
	 2373jY4xjFoBXf7KNPgn/fTMW95xk1y4r2Da7XdjwOdm8tj9NNyPs76SgxweFqo0ssN4T
	 kCR2qu83I0SztMAMrjbcpVuyRjDa6WkCOtHIJz8cVo1kPOVMRPzMJrPFeuHa7GtEQSoCQ
	 AJqlprUysVQbfevrX8rJLOQSkNw5fxUOESDwXt/8B3JKpbuSXjuq1X+RxJYID500QnZ5I
	 teePgSvOHvdBpWpRcubAyge9iHa5XMWD27xv6Rf7ae/QNUbWkvb/dRK91sbT3mvI3QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD89606A31D;
	Mon, 14 Dec 2026 02:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBD89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 0ba985f4f76811f19a56ed5b684f684d-20261214
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:774537e8-97a1-4dfe-bfde-47a996d7388e,IP:0,U
	RL:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:03e97f02221c80286d823ed2add85de0,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:5,IP
	:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,
	LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0ba985f4f76811f19a56ed5b684f684d-20261214
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <yanglinlin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 129453724; Mon, 14 Dec 2026 10:42:46 +0800
From: Linlin Yang <yanglinlin@kylinos.cn>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Linlin Yang <yanglinlin@kylinos.cn>
Subject: [PATCH] fbdev: fbmon: prevent division by zero in EDID parsing
Date: Mon, 14 Dec 2026 10:42:40 +0800
Message-Id: <20261214024240.172973-1-yanglinlin@kylinos.cn>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

get_detailed_timing() divides the pixel clock from a detailed timing
descriptor by the product of the horizontal and vertical totals.
fb_get_monitor_limits() divides by htotal and vtotal computed from
the same EDID fields, halved for interlaced modes. A malformed EDID
can have all-zero horizontal or vertical fields (H_ACTIVE and
H_BLANKING, or V_ACTIVE and V_BLANKING), so the totals can be zero
and the kernel oopses while parsing the EDID data.

Guard both divisions like fb_videomode_from_videomode() already does.
A degenerate mode gets a refresh rate of zero instead.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 3007683144b2 ("[PATCH] fbdev: More accurate sync range extrapolation")
Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>
---
 drivers/video/fbdev/core/fbmon.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/video/fbdev/core/fbmon.c b/drivers/video/fbdev/core/fbmon.c
index f96b4e7b7f21..7f163c990d4a 100644
--- a/drivers/video/fbdev/core/fbmon.c
+++ b/drivers/video/fbdev/core/fbmon.c
@@ -569,6 +569,8 @@ static int get_dst_timing(unsigned char *block, struct fb_videomode *mode,
 static void get_detailed_timing(unsigned char *block,
 				struct fb_videomode *mode)
 {
+	int htotal, vtotal;
+
 	mode->xres = H_ACTIVE;
 	mode->yres = V_ACTIVE;
 	mode->pixclock = PIXEL_CLOCK;
@@ -586,8 +588,13 @@ static void get_detailed_timing(unsigned char *block,
 		mode->sync |= FB_SYNC_HOR_HIGH_ACT;
 	if (VSYNC_POSITIVE)
 		mode->sync |= FB_SYNC_VERT_HIGH_ACT;
-	mode->refresh = PIXEL_CLOCK/((H_ACTIVE + H_BLANKING) *
-				     (V_ACTIVE + V_BLANKING));
+	htotal = H_ACTIVE + H_BLANKING;
+	vtotal = V_ACTIVE + V_BLANKING;
+	/* a mode must have htotal and vtotal != 0 or it is invalid */
+	if (htotal && vtotal)
+		mode->refresh = PIXEL_CLOCK / (htotal * vtotal);
+	else
+		mode->refresh = 0;
 	if (INTERLACED) {
 		mode->yres *= 2;
 		mode->upper_margin *= 2;
@@ -747,6 +754,10 @@ static int fb_get_monitor_limits(unsigned char *edid, struct fb_monspecs *specs)
 			if (mode->vmode & FB_VMODE_DOUBLE)
 				vtotal *= 2;
 
+			/* a mode with a zero total is invalid */
+			if (!htotal || !vtotal)
+				continue;
+
 			hscan = (pixclock + htotal / 2) / htotal;
 			hscan = (hscan + 500) / 1000 * 1000;
 			hz = (hscan + vtotal / 2) / vtotal;
-- 
2.25.1

