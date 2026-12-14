Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228093;
	b=0B5SC+evdsXDoK+cHeJXVYOsg47R7nTXzqjEm+WiCn8kUHM5rFPbAPFEs1lGkgMLWZiK
	 hEKnjHbJwbkcFtDnlXBKrc5OA94ZpWHHcYZA5EK8YGsYDzhXCxtj4qtL9nDT69T37RLI1
	 TkUe9nlsuOVoYlv6QWeL7wXySZXKHmj3u1QvS9hQrmt48IUbtdtmNHJXuYXMEoQw2C0W6
	 SLBU5Yvl+qkrLbAqre7P0fSBdhK0b0JyU3RHmFJiV+6ow0xR1/iqWDM8mddXJPsZO6Kk3
	 TPIAsxApBNQl20uVLs46lhaXPoSh1fx6OOl1MZX09jOtkDbfS7arUCOZlHyqabisvnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228093;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UHcIgMO92NXw+DaGpqX/GSDt7arllBnM1v2kng4jaQI=;
	b=Lk+/pO8eoaxnON6hUnj3+TpWX1yq43AjEQBCAcVv6IXqZxqVrSf/Bt1wa1uIDmh3vXGc
	 6r3y8oFT+SMcpOxtw++HLB3RSW1vDXemIi6H7Z9G51mKaKhRnTF5F+Qk+Vb/XlvBCI0du
	 cs6Q2Ku2grlMQwnvphBia3N1fAHCaJ6063bORj2IoLT6nKhjOGe9OLDcIdJZ6ceH5czSn
	 Lc0MlFDPP2IxrDAfpTHmb7iTeVWJSGMkHsSl2owOGVnyNDm23UFBuVLjQoKXNYC1+Hq/k
	 n9/aIG9Wt8OcToULY9Y+K4t6c7WVfn61gJkqPmwvdiildl/eQ6A4ZboO3ODZhOtmSxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9274606A31D;
	Mon, 14 Dec 2026 06:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9274606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: cb0310c6f78311f19a56ed5b684f684d-20261214
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:463cd296-582a-42e7-aa14-4ce9911f59b3,IP:0,U
	RL:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:c199c59098955788fa493d1d8358b22a,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:5,IP:nil,URL:99|1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OS
	A:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cb0310c6f78311f19a56ed5b684f684d-20261214
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <yanglinlin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 699254732; Mon, 14 Dec 2026 14:01:24 +0800
From: Linlin Yang <yanglinlin@kylinos.cn>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Linlin Yang <yanglinlin@kylinos.cn>
Subject: [PATCH v2] fbdev: fbmon: prevent division by zero in EDID parsing
Date: Mon, 14 Dec 2026 14:01:19 +0800
Message-Id: <20261214060119.433449-1-yanglinlin@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214024240.172973-1-yanglinlin@kylinos.cn>
References: <20261214024240.172973-1-yanglinlin@kylinos.cn>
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

Drop detailed timing descriptors with a zero total from the mode
database, like fb_videomode_from_videomode() rejects invalid totals,
and guard the estimation loop in fb_get_monitor_limits(). Degenerate
modes would otherwise stay in specs->modedb, where later consumers
divide by the same totals, e.g. uvesafb's use of fb_validate_mode().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 3007683144b2 ("[PATCH] fbdev: More accurate sync range extrapolation")
Link: https://lore.kernel.org/all/20261214024240.172973-1-yanglinlin@kylinos.cn/
Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>

---
Changes in v2:
- Drop invalid detailed timings from the mode database instead of
  keeping them with a refresh rate of zero, as suggested by review.
  Degenerate modes left in specs->modedb could still trip divisions
  by zero in later consumers, such as uvesafb's fb_validate_mode().
---
 drivers/video/fbdev/core/fbmon.c | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/drivers/video/fbdev/core/fbmon.c b/drivers/video/fbdev/core/fbmon.c
index f96b4e7b7f21..eaa0f50a7078 100644
--- a/drivers/video/fbdev/core/fbmon.c
+++ b/drivers/video/fbdev/core/fbmon.c
@@ -566,9 +566,17 @@ static int get_dst_timing(unsigned char *block, struct fb_videomode *mode,
 	return num;
 }
 
-static void get_detailed_timing(unsigned char *block,
-				struct fb_videomode *mode)
+static int get_detailed_timing(unsigned char *block,
+			       struct fb_videomode *mode)
 {
+	int htotal, vtotal;
+
+	/* a mode must have htotal and vtotal != 0 or it is invalid */
+	htotal = H_ACTIVE + H_BLANKING;
+	vtotal = V_ACTIVE + V_BLANKING;
+	if (!htotal || !vtotal)
+		return -EINVAL;
+
 	mode->xres = H_ACTIVE;
 	mode->yres = V_ACTIVE;
 	mode->pixclock = PIXEL_CLOCK;
@@ -586,8 +594,7 @@ static void get_detailed_timing(unsigned char *block,
 		mode->sync |= FB_SYNC_HOR_HIGH_ACT;
 	if (VSYNC_POSITIVE)
 		mode->sync |= FB_SYNC_VERT_HIGH_ACT;
-	mode->refresh = PIXEL_CLOCK/((H_ACTIVE + H_BLANKING) *
-				     (V_ACTIVE + V_BLANKING));
+	mode->refresh = PIXEL_CLOCK / (htotal * vtotal);
 	if (INTERLACED) {
 		mode->yres *= 2;
 		mode->upper_margin *= 2;
@@ -603,7 +610,9 @@ static void get_detailed_timing(unsigned char *block,
 	DPRINTK("%d %d %d %d ", V_ACTIVE, V_ACTIVE + V_SYNC_OFFSET,
 	       V_ACTIVE + V_SYNC_OFFSET + V_SYNC_WIDTH, V_ACTIVE + V_BLANKING);
 	DPRINTK("%sHSync %sVSync\n\n", (HSYNC_POSITIVE) ? "+" : "-",
-	       (VSYNC_POSITIVE) ? "+" : "-");
+		(VSYNC_POSITIVE) ? "+" : "-");
+
+	return 0;
 }
 
 /**
@@ -645,7 +654,8 @@ static struct fb_videomode *fb_create_modedb(unsigned char *edid, int *dbsize,
 	block = edid + DETAILED_TIMING_DESCRIPTIONS_START;
 	for (i = 0; i < 4; i++, block+= DETAILED_TIMING_DESCRIPTION_SIZE) {
 		if (!(block[0] == 0x00 && block[1] == 0x00)) {
-			get_detailed_timing(block, &mode[num]);
+			if (get_detailed_timing(block, &mode[num]))
+				continue;
 			if (first) {
 			        mode[num].flag |= FB_MODE_IS_FIRST;
 				first = 0;
@@ -747,6 +757,10 @@ static int fb_get_monitor_limits(unsigned char *edid, struct fb_monspecs *specs)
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

