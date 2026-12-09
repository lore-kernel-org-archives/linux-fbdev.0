Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793694;
	b=FiLX9Cna+ulkNKoE+jV6TWX+JtikWhxNW92RqVsFJrEYgYNZBSMKPIwtZ7QkS6YtfNia
	 OayLcS1yOBa+OlyTOoNnMSjMf10MWOjHz2hdTUK8PCdU7/TNHddlwPP6UqYgnu109dw6v
	 7DDDausX9aI9PfjXJKiVkTSUHA2J8jpAc7cEGAKOFM36yNglGZ3RHCYhPN+quT7zuGBJ3
	 kuW4oyz1+nj0fscBTQ7NfxC7aO/YqsFOMdiImqgTo7r+EMUUnaMYOOqEyLm55ooh1sRzf
	 wEhxeh19NszydLKBRgekeBhEN3ZmORLxwHb0AU4Rz93x+xiRGxF2j2pgdL8ayYdTTfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793694;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=sVQjgh+yeUlt+/Dqh5GWi3LyQ/A71rftMktgLQ2TFoc=;
	b=z2qEyn5BWrufQOoa9myuwT9q+qcs4uvKUIgofPpxMfGG5hAeLrBQoJ0OHV7/YvvNCtFY
	 2/vTDbIj+OJ5j9B5dNzf0zcTw0DYNbXnnCWe/CketNT2zSnaXgNIPKt+V2ALI2VlrpZPk
	 sIWbejjenwEXG0tfa9A7Fy11xXQq7yz/bIPLNRF7CQEaAs2KMYZ6RoWb4/mvs9S0m/JeC
	 O/nY+fJ9vgskhkgITzPxL9DQ01HHRTBN8MvzxOuzA54h5tXMstsSXZv9oyfJfkcQHeHgE
	 z2YQNl0LSbBfsyztciML+lS1n/d3GR60HQcDOOHnreaVnERkeqnYrmNV2v+gWpXyqmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b="X/7GOajW";
	arc=none smtp.remote-ip=80.75.33.5
Received: from smtpout05.a1.net (smtpout05.a1.net [80.75.33.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FE5606A31D;
	Wed,  9 Dec 2026 05:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01FE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=X/7GOajW
Received: from [192.168.0.2] (unknown [100.70.237.21])
	by smtpout05.a1.net (Postfix) with ESMTPA id 4jkkhp1JDKzGrqnn;
	Wed,  9 Dec 2026 06:21:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796793690;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=sVQjgh+yeUlt+/Dqh5GWi3LyQ/A71rftMktgLQ2TFoc=;
	b=X/7GOajWnCLFw3bMufKxWQ+uhBtKjHi9ClA/7F2Hu0TmcxoCyVL+QP20YcCN0gj70A+kIn
	QDDtszaH84Mpg58SIB28a11AkYJxXL1acQJVrF9L0kdPvBRPe2tnWnjuEiPn2WJpzImilz
	S8JPRoNQyaAj/8XePaztg3ahMebG6lwDK4G6K1uWmb6xHx1VXsZe4RhdZkDH12LCn9OUWc
	bfPjpUM492bDqPsP07ab+h/m7hcHHcTGNfbs2EpUOrIYN/OWHqqtdLjqg5kS0Ok+iYBAGj
	8Jh+IX3nW+Ph6cVridIfHTQsccWEHZ1PBGaPwUPtC/mhLKJao/KhUr8wGRidShnaQqIiZU
	U9ZTqqtGQMR/iq6oAJbaEsnQSdIx7Rs34t/FG5eDSStB7v/GWhKKBRqtBEsoHkW0UwA77k
	pOJk8y3/sUkjqYtDV/CnseuDiayLX2YAGPbfq70Kaf4sCjKnVETEK9oP0GuwaEC/BFsLJX
	ALLKRadhptpAIx65NG6m7NNXeK1GtaNa0zDz5gK9oJCnG/G5/eadexOFizzozzMeNdDfPX
	nvhdOmSDzhW3ZiM6tAIBjJPGk8zmwPtKGVogtNKPaEDp/DBT2hKseBfPWbW/SQQDGc2VeA
	bvhcS9KA8DJTI4XfSXGQsnFkHTa0cRH50WWVmRNZLNkRWSTagLItY=
Message-ID: <924bec74-cd12-4832-b39c-2ee6949e30e2@a1.net>
Date: Wed, 9 Dec 2026 06:21:11 +0100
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
Subject: [PATCH RESEND 04/08] viafb: fix broken depth selection
To: FlorianSchandinat@gmx.de, linux-kernel@vger.kernel.org,
 linux-fbdev@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Level: **

Get X/fbdev working.
BUG: x.org's fbdev won't switch modes successfully,
due to a broken depth selection logic using fb_get_color_depth().
Symptom: All modes > 8 bits will revert to 8 bits palettized.
X fails to start with "[ 40915.533] (EE) FBDEV(0): FBIOPUT_VSCREENINFO succeeded but modified mode"
This replaces it with a saner one.

From: Johann Klammer <klammerj@a1.net>
Assisted-by: Gemini 4 Hydrogen
Signed-off-by: Johann Klammer <klammerj@a1.net>
---
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/viafbdev.c	2026-12-09 05:35:41.920231184 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/viafbdev.c	2026-12-09 05:36:43.220232853 +0100
@@ -183,10 +183,17 @@ static inline int get_var_refresh(struct
 	return PICOS2KHZ(var->pixclock) * 1000 / (htotal * vtotal);
 }
 
+static int viafb_pixbits(struct fb_var_screeninfo *var)
+{
+	return var->red.length +
+	       var->green.length +
+	       var->blue.length;
+}
+
 static int viafb_check_var(struct fb_var_screeninfo *var,
 	struct fb_info *info)
 {
-	int depth, refresh;
+	int depth, refresh, pixfmt;
 	struct viafb_par *ppar = info->par;
 	u32 line;
 
@@ -206,25 +213,32 @@ static int viafb_check_var(struct fb_var
 		return -EINVAL;
 	}
 
-	depth = fb_get_color_depth(var, &info->fix);
-	if (!depth)
-		depth = var->bits_per_pixel;
+	depth = var->bits_per_pixel;
 
-	if (depth < 0 || depth > 32)
+	if (depth < 0 || depth > 32) {
 		return -EINVAL;
-	else if (!depth)
-		depth = 24;
-	else if (depth == 15 && viafb_dual_fb && ppar->iga_path == IGA1)
-		depth = 15;
-	else if (depth == 30)
-		depth = 30;
-	else if (depth <= 8)
+	} else if (depth < 15) {
 		depth = 8;
-	else if (depth <= 16)
-		depth = 16;
-	else
+	} else if (depth < 24) {
+		pixfmt = viafb_pixbits(var);
+		if (depth <= 15)
+			depth = 15;
+		else if (pixfmt == 15)
+			depth = 15;
+		else
+			depth = 16;
+
+		if (depth == 15 && !(viafb_dual_fb && ppar->iga_path == IGA1))
+			depth = 16;
+	} else if (depth < 30) {
 		depth = 24;
-
+	} else {
+		pixfmt = viafb_pixbits(var);
+		if (pixfmt >= 30)
+			depth = 30;
+		else
+			depth = 24;
+	}
 	viafb_fill_var_color_info(var, depth);
 	if (var->xres_virtual < var->xres)
 		var->xres_virtual = var->xres;
