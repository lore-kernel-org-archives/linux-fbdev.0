Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513086;
	b=nOjVp99faeTISeXnWMEpKZK6n7jDwCVA4hE/ZpbfN5YZ38T4uNczqg6JzP1lPZbUHDeD
	 Q9yrOSWhFchTzvsxUbtcj7aNysI3fzakKEYzsdeO9to+sLZsAAjpa8kH4mEZW4W/A+onn
	 IZViOBxFnr9pUrmdOmmCudvp5bT3KEcs2l7vwFpmw8LhHpivXfSsRdZW2MiEeGsL8whB4
	 KtUvPtN0nospoR8va8gx1MVpDF0Il4INf/as5MCVUl0E7uGfQeVOSfm1dwIWs6jr9w9Z6
	 U3Y0A9h+iSAMpwKvu1flH9D8kijOT+24RjaRK0OUYmFvl6EnEOOqiipWzGMAwl1LQLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OOKPoTbgkZ7ZBwiKfuwbz6dax5hc2Qb3/hy/B+uTVd4=;
	b=2eJn/RB6rcjqd8N8EOYOEPfV1GcF6/alYjER0i+BgL/q5yqDT757D3H14vXbe7ZhXakt
	 pLV27Npqw2NaEcGhB0QR2aXY2A6JPVoIhpdQs6NrQmXQzOqtVRHwFmzvrN79sjO/Subop
	 RNMRLCgYdCJ4qDhTr3YwVfdAvt5Him+qnaj+txnua8gleUQ46StDqjm7YF9njzvGWCXMp
	 xMFIRy/wJfmjkVJMXCfgqNTl1XX20E1SeiMjtSYX6piwJZZttr9do7nFmKgp246BOKOVy
	 JMFEPiGg2CWOjOP16HTeMEpnbBVHXr/5lPGHO1eJlxBfuzcvkJPtHRTttv21iIM/isw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYzD+DTl;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41402606A323
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 13:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41402606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYzD+DTl
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so700479a91.0
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 05:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513085; x=1798117885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OOKPoTbgkZ7ZBwiKfuwbz6dax5hc2Qb3/hy/B+uTVd4=;
        b=ZYzD+DTlQQAJJ4NwpTcqH+dfafMdK0v9Pl2ocvTlA02RPRwRwT5rGUqHqKi47eBRhb
         luAyfl//6t9U6Enjf1Nwu5Q61XUG5kSXQ1moo32pd4HbETQ14W9rgMMuPYr5K9xv+Kjm
         /RmL5IWSudE8hPoPjkl9XbD1OUulXcDl3XUzGPI7gQxin+YpTU9XFurCn3k0ZWvTXtlN
         DXX3flfQGETSno909wzSlEf5I2J4/5X3sK8oXfyIk48T/Zj7P6vV5e2e78pVj9dTzGGd
         usFd61psgRjyURRjFK4QYsUPpOjFtBQJY3Yuotag8yH3mIAU5vblk35wdlhGcgyofyt2
         +bEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513085; x=1798117885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOKPoTbgkZ7ZBwiKfuwbz6dax5hc2Qb3/hy/B+uTVd4=;
        b=mFM8sr+HdO0+QBbPVlfqYqVriUa2YcacB9Don4/C2YwjiOV8kxS8Z/lEWpqdxSF5p9
         lin9pmsyVeg49PTE019uBPWEhvEhB7rjDEMfiTdFkaSw10IuZ1dIdP1x+l6WF4IhC7Yi
         NXxZ0gyQbGsoTSkZDlmvs9UNO6JOgwHmxIE+74lYDlEMsWbQRa/KM+enU6bAthGKY4PN
         4pxt04BVGJbrdw72GHmIgAMSmwcH+ioTC0xi0F3hRhyomAbdJP7sXhJDejC8SRebwBy1
         xzWTKuADAZPqB3hdetTOgvA6AxWcoG7J0Zu1W9pExQ3I01TOxn1G3vp+ZwNLcuROam+V
         h/HA==
X-Forwarded-Encrypted: i=1; AL+hErG/2WP4GuRJ2Wvr1sdAQ8JVA6mdDQh0q2GYr4fvw+MG8di8wNUD9eFFJtgkBgNl1LYvVoEiK3jSTu63aQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZhllg/Sx/5TWN7+5Qe3C1XyLGhuRfbpDO04y7LWF7+rMoTpg5
	cyFsL9BEG24zEo3mT1shauXdFQNv8dMYLe5LBWEMB3894UCtcfMGp7Su
X-Gm-Gg: AZFdTZcLza/NLIbaRQV5iFokYs0+GQWa7GFOB5ItmJ2NP+l+dXmMWQ5C9OVoE1uyRWF
	twY8g/0/04WxdWvpWh/34V7DNjYDxAY8RR3jny/RxAjnH5eY/4AxO9GZDDi1sosKUOxLwdweOOl
	yoOCmwpCm0RNXQvB7RLGQJHeYABZFO91rYW9coCRD1XQskgNJYhvBSD4mQD4ROFsrJUfAEjQEpS
	UEnd/S1JBj/0/DhUjJxmSd4r19u4HZGoU+/o4ROR4Sslp4Cwz+UV8t50sB04PsvT0XARP+7qgrg
	KJoJsOXkpV5sgRprJ7izcKvkoOz3XkxzaEDJG4iFqNxqeSm8A8SgsDVA08lFd6ox1QdH+Rtp5Vr
	Mxu1bJV+L1E2Y5XR0STE09vBoQmvnoAITU9RN6Ngd0Rs8UBXdJ12Zje0bMSCIkLkONT/TUBtMiF
	kjwaHvU2YAKztxpZnsAnS3E5AE2akzNK6H2On9oiPdzLVCbjkZYQ2j//xZWqgZsSU/C0BC8IsJj
	RTo3Dt1GQiPP6SLK/8LMP1K1YsCooDzldaK16TVzDjgacPPmTitDdn4R5sYkFJoERj0RJwx3A8b
	utja0FN2lyrQbRP8Qugalv4e7vBH7Ow38dl6nGfXqPTSMqyQxAEjuIU9UeFd9YfiQrxgcwMU
X-Received: by 2002:a17:90b:55c3:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b96fff2818mr1588113a91.54.1797513085507;
        Thu, 17 Dec 2026 05:11:25 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.223.141])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm8253076b3a.15.2026.12.17.05.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:11:25 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: gregkh@linuxfoundation.org
Cc: sudipm.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Prapti Patra <prpatra1782@gmail.com>
Subject: [PATCH] staging: sm750fb: set color offsets on the requested var in check_var
Date: Thu, 17 Dec 2026 13:11:19 +0000
Message-ID: <20261217131119.45654-1-prpatra1782@gmail.com>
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

