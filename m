Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511644;
	b=atyuaPMc154QaNo8J/cs5vCPZdv7HODMGthwfzPSFRgOiUW0xPvHmcuD+U7ByLZSJfGW
	 9jSPS25VBpE97R9k09feYgSftUN5xiFab2Eem+mlxXaO9mInkau/exC3jLPpkQF3aQZSg
	 kr4Vv/BxalehiMnfNu+yuzLUYya507mlX8xg0G1dvsCb5fJjZfYRdUkZDIsa/PXLa+sX/
	 vT/gxOc7YzNqvmoXSuRM4WiR+UWHWUVQ+WLNbety6xmkhCclAkZsZyXtZpRlbJauahKbi
	 ujSWYFkjBcGKA7yMan+B0o664YBOJA93nIkqnIVx6etlWBmhNIFObdIR6oZBe8fmAeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OOKPoTbgkZ7ZBwiKfuwbz6dax5hc2Qb3/hy/B+uTVd4=;
	b=k53Z5AUIM/NY1RK5k9aA8hGg4s0gVGNfIL7lRrDK0PTxn3luCvtUhUZQlgb5Mrs9cnAh
	 5a9Q53Wi6YEp7wr7B/Dqc7Tc7N2R2HrK7QVPCLTSdfih6VTAEP4xWIpCMCrf2Oa1tfnuJ
	 /7sEXlX3Dh5MgoYb2/dB7QL+KXH8GoKINkU1ShIRDw8wVhlz684hmJv/f+/iTCXSz0+Op
	 yTg8P9TCqnYRZ4Lo9fnETSLkL9Sx7fYA3HcMQuSMzf8g7kkzXfHp862f5A0HMj6I4Ks8z
	 qIXwQE6vETxh5QhVwiutqj4KdLfsliYrnv6ASndEB1hz1nBp85I7S1tMCmJrxNmgIcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgqaFA85;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262F7606A323
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 12:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 262F7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgqaFA85
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f52b18e736so5018605ad.0
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 04:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511643; x=1798116443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OOKPoTbgkZ7ZBwiKfuwbz6dax5hc2Qb3/hy/B+uTVd4=;
        b=BgqaFA859q+75n77JhQkOiaANsHvsaWqtzVMYJJKchL8ujpktmSa/an6mtuyL/je45
         ei48Kb5wKs3VILl1PFOmjSfoLvNlSIg7KhlFkNzCLQIWJ7M2aADKHKoJhW1fGmZD10DN
         DmamdRIkSmROe6SmBxNuZGFWfDtBMX2jQFr0vkzTKSW/xrJ3sDAp1o46dqz3bidB4Fe0
         PfLmXNBXTp/sk64qYuanm53wW8T3zQb7TedtGz3B0V+69FjF6GfNv3139FwE9iXb92VE
         tt4Kfckqhn67QRli6aKfJWmFeohQno0zXHgti0+nxRf6EEXZwV7R0s76AliDELAo+dfJ
         1QjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511643; x=1798116443;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOKPoTbgkZ7ZBwiKfuwbz6dax5hc2Qb3/hy/B+uTVd4=;
        b=nw0eGFl14LaoJR1fH/VoLkKtLSJORTzXFimBrfpdl2/lE/UatLowUcXpwsnIZrrCXp
         iQOzKaepBVjCmnxjwEpgxGErwSmLk6p1A3XjD2gGZziYdd43eTnEL8X9c/zmBEh/gOlI
         vNRvlZvBo6ItylyjvpUUq6y6gaPAFKmHZoiUShBBWGkOGOSYdefaVStkmEgdl6isKNeb
         L4zMZTakJze5t1JnQs4tRoL2Vf0pPFq5Qfvqn6dWFkLDmovbWBzId0jdkOKsyYRqsE2T
         3a5yArZFlt8pg+uskFTzCVrhoIoFdepB5ZBu5NxmF7HIsCxF1gSOshUe1plSpk4YvypE
         ECrA==
X-Forwarded-Encrypted: i=1; AL+hErFi2JsImXoN1SWEw1+X/IN0UflubC3YPbYn6iasGE3ui90Gny0O2K9097Ps5xu1mbduBATpHj7MajWOEw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHALt1Az7keu6cHar2DPkb3vWD/le7qi5Iv2qtROyI3upFtmJme
	3TyUmFi6Uk2svJRLSYR78vfrEGjvV5sQ9zL2TO4TMBcfCW4d93/0Wm4S
X-Gm-Gg: AZFdTZc9v7hWFUftKi6XyH1BQuuq9sQYvMhJ7woJgUhAWEH/4i59NknbTvRaAJX6Cr9
	+GVtLBdVnuEI4dAfcqR0GrT4bxA8BR23ZqruDcqzM+FdTxSLQYrAnTtwrEKe63UG1ERLcRcsEL5
	nNt+lmmGs8D47QDYZpYOShxV0uW8P2Wxj9GrYtuN9qLUDRTsT3Embc7aYR4IfCm0j70hqKTT55z
	NBe575op0RsNn9ACrqUTFLSrfpmHs3o2Wd0qo7tunSEIGaTHuEAxbD8DgaTeM+aQ5kehX24Yjdw
	3lIUoAT5eEq4QhRVslo+Yv7gkS4I4tJyIjczlg1yvim82JZf74sgQopJvd3R6OBBMC99+CsVkzE
	3XHZPoOnoPRnlrkV03DRVY/Pnxny3oIdUMAAFeNZJMhRjdDk041JMHhEnAjco7AN28KtryCUn/T
	qIrvkPjhZcLpv/L3ay1ubY+/vDPTj0aH9utV+OoqlUJ0N+l1bsmHrk/ChTlGlF7ShGBCH1qm3Ul
	NN0WFKqZOwctfhZLy3ytJkpKbAs28sbL2NFSrkRB1vLzZChbTXSvtjRP91sRD5rQ0j2kd4y40Q+
	VarqC0EDhG3Fprm9gJK3DpitmrWzlXZttRqECzPpX4IExkNOZN3GZAjHcZGjC++nmgX1aPhjMxw
	ViCOYFb6DtKT9f019uw==
X-Received: by 2002:a17:902:d4c4:b0:2f5:3278:9d2 with SMTP id d9443c01a7336-2f548c78365mr18470315ad.25.1797511643349;
        Thu, 17 Dec 2026 04:47:23 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.223.142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d02sm72952585ad.32.2026.12.17.04.47.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:47:22 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: gregkh@linuxfoundation.org
Cc: sudipm.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Prapti Patra <prpatra1782@gmail.com>
Subject: [PATCH] staging: sm750fb: set color offsets on the requested var in check_var
Date: Thu, 17 Dec 2026 12:30:33 +0000
Message-ID: <20261217123033.45259-1-prpatra1782@gmail.com>
X-Mailer: git-send-email 2.43.0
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

lynxfb_ops_check_var() is meant to validate and adjust the mode the
caller asks for, passed in @var, without touching the current mode in
info->var. Instead it calls lynxfb_set_color_offsets(info), which only
looks at and writes info->var. As a result:

 - the red/green/blue/transp bitfields of the requested mode are never
   filled in, so FBIOPUT_VSCREENINFO copies back to userspace whatever
   bitfields the caller passed in, e.g. a 32bpp layout for a 16bpp
   request. FB_ACTIVATE_TEST never reaches fb_set_par(), so there the
   wrong layout is all the caller ever gets;
 - the "bpp not supported" check tests the current depth, which is
   always valid, so it can never fail for the requested one;
 - info->var and info->fix.visual are written from inside check_var.

The live mode itself ends up correct, because fb_set_var() copies @var
into info->var and lynxfb_ops_set_par() then recomputes the bitfields
there.

This was introduced when the color offset code of check_var and set_par
was merged into one helper taking struct fb_info.

Make lynxfb_set_color_offsets() work on the fb_var_screeninfo it is
given, pass @var from check_var and &info->var from set_par, and set
the visual only in set_par, where info->fix is allowed to change.

Since an unsupported depth requested from userspace now reaches the
error path, demote the message in check_var to dev_dbg() so it cannot
be used to flood the kernel log.

Compile tested only; I don't have SM750 hardware.

Fixes: b610e1193a91 ("staging: sm750fb: add common function to set color offsets and visual mode")
Signed-off-by: Prapti Patra <prpatra1782@gmail.com>
---
 drivers/staging/sm750fb/sm750.c | 57 ++++++++++++++++-----------------
 1 file changed, 28 insertions(+), 29 deletions(-)

diff --git a/drivers/staging/sm750fb/sm750.c b/drivers/staging/sm750fb/sm750.c
index aa5cd32f587b..d0a4851aa9ba 100644
--- a/drivers/staging/sm750fb/sm750.c
+++ b/drivers/staging/sm750fb/sm750.c
@@ -290,39 +290,37 @@ static inline void lynxfb_set_visual_mode(struct fb_info *info)
 	}
 }
 
-static inline int lynxfb_set_color_offsets(struct fb_info *info)
+static inline int lynxfb_set_color_offsets(struct fb_var_screeninfo *var)
 {
-	lynxfb_set_visual_mode(info);
-
-	switch (info->var.bits_per_pixel) {
+	switch (var->bits_per_pixel) {
 	case 8:
-		info->var.red.offset = 0;
-		info->var.red.length = 8;
-		info->var.green.offset = 0;
-		info->var.green.length = 8;
-		info->var.blue.offset = 0;
-		info->var.blue.length = 8;
-		info->var.transp.length = 0;
-		info->var.transp.offset = 0;
+		var->red.offset = 0;
+		var->red.length = 8;
+		var->green.offset = 0;
+		var->green.length = 8;
+		var->blue.offset = 0;
+		var->blue.length = 8;
+		var->transp.length = 0;
+		var->transp.offset = 0;
 		break;
 	case 16:
-		info->var.red.offset = 11;
-		info->var.red.length = 5;
-		info->var.green.offset = 5;
-		info->var.green.length = 6;
-		info->var.blue.offset = 0;
-		info->var.blue.length = 5;
-		info->var.transp.length = 0;
-		info->var.transp.offset = 0;
+		var->red.offset = 11;
+		var->red.length = 5;
+		var->green.offset = 5;
+		var->green.length = 6;
+		var->blue.offset = 0;
+		var->blue.length = 5;
+		var->transp.length = 0;
+		var->transp.offset = 0;
 		break;
 	case 24:
 	case 32:
-		info->var.red.offset = 16;
-		info->var.red.length = 8;
-		info->var.green.offset = 8;
-		info->var.green.length = 8;
-		info->var.blue.offset = 0;
-		info->var.blue.length = 8;
+		var->red.offset = 16;
+		var->red.length = 8;
+		var->green.offset = 8;
+		var->green.length = 8;
+		var->blue.offset = 0;
+		var->blue.length = 8;
 		break;
 	default:
 		return -EINVAL;
@@ -359,7 +357,8 @@ static int lynxfb_ops_set_par(struct fb_info *info)
 	 * and these data should be set before setcolreg routine
 	 */
 
-	ret = lynxfb_set_color_offsets(info);
+	ret = lynxfb_set_color_offsets(var);
+	lynxfb_set_visual_mode(info);
 
 	var->height = -1;
 	var->width = -1;
@@ -465,10 +464,10 @@ static int lynxfb_ops_check_var(struct fb_var_screeninfo *var,
 	par = info->par;
 	crtc = &par->crtc;
 
-	ret = lynxfb_set_color_offsets(info);
+	ret = lynxfb_set_color_offsets(var);
 
 	if (ret) {
-		dev_err(info->device, "bpp %d not supported\n",
+		dev_dbg(info->device, "bpp %d not supported\n",
 			var->bits_per_pixel);
 		return ret;
 	}
-- 
2.43.0

