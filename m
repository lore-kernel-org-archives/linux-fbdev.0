Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870324;
	b=t3OygtQj2iOvWlhfAz1ffWo4/fpFIUSFof9jjn30zPfDimoBLbfIWf1sw3vEWgKY0O2P
	 pkdU0CDMPjRbSiLxd9oZs33FnA2i/BDMQwz1fKPQUpuvYh1jihBGWOTS1kNuTTrMDub47
	 4gssBh3SE6y1dMKEHjBLTfFQfboiNHV45LAEc/tDK3ewvQqCbseuFp6Q8YtD6ybHMzID1
	 aYJX2eJ955UvZ6IOS13RixHGQlBfKotjVn6ciGmxnE4f86TbA9l6ZlOnKDvEd0zTyk9Zk
	 dKJD7cYzOrI2frT7XdWfA/TKzQKm+XYtnJH6GkOoR/XYhRNNXQI71QkX8cgwQ5cL9pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870324;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=sVQjgh+yeUlt+/Dqh5GWi3LyQ/A71rftMktgLQ2TFoc=;
	b=QJbGqsLCb9vWIvynehUKUcEDi4kNBxuBAzcsjE08NNc28mZIffpr+lfwo0zRqj4awg50
	 N6AhZajAaxLGh5ggCEkaYKoDQ8pLoJ5zIany8xUkyd4/yt+PQawY5ydhenb5ECe5jxtJO
	 bDt1nGXK70+zu6n2KzsJ/jV0BrIRppg/66ReLIUVj5DqssBeqLXlqWDLDuNXYNSQ3ExKH
	 zD+iMT+2eHfn6oCJCBHIcGVfeN3GfeBvxGlyFsQPaSCxt+1+hAeMmHtbOH8ucoXBeNOhe
	 hLkn6QAG8rlC2+rGlDaHkn33yYoF7bTqOcjETgVxL6KVtgLN+dNqOsdcdyh8NbCRDJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=i8oS6iDT;
	arc=none smtp.remote-ip=80.75.33.3
Received: from smtpout03.a1.net (smtpout03.a1.net [80.75.33.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E26606A31A;
	Thu, 10 Dec 2026 02:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=i8oS6iDT
Received: from [192.168.0.2] (unknown [100.72.70.23])
	by smtpout03.a1.net (Postfix) with ESMTPA id 4jlH2S2HLrzGrqnn;
	Thu, 10 Dec 2026 03:38:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796870320;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=sVQjgh+yeUlt+/Dqh5GWi3LyQ/A71rftMktgLQ2TFoc=;
	b=i8oS6iDT1dKQx8tci5wneJzhjPfkbC6zdVhcaqCvt0Fxhz3DnyvUB8yHBg+Cmc0u3O491L
	HEj6zoPEOeaTeiGOqKN7EOVPhn4gTFuhe9yYp/0LBdfBgX0ljmCRUAO+Lz3EvNyBQBozwy
	sIAFEMBN54tfLXiGSDLpOENx7rxFbbX98IrU5pdTOdJ8RsVvf5TXafxiJ1td6PY93179uX
	B/NTFwhcJ73MX084Y6YfitITRxE4X1Yu7oxGn0ml0UZ9lKDmhKtqUbSHO2TGCdnNYKrhfJ
	/4XVtDmDLKJQR/tSXcewkMMQafXzmnouBYVUVvI59MkLgUzNBmZkybwtt1lhvtQckSXd8n
	p1k/zLV3jHHx94nOS/StGTm0mJsKoBfM8J0zTkT48hj5Zc5QIPJZzDujMRNNplTs9JdsHt
	q9kpsXXvtmnYter1e7ls8l6eovzavBzAroQZfhLal+GCY4kJ0jMmKgSEtVOM8GtKaSPZrr
	hgbzENaDmzhNpdk8fzdNCfhmeBXdzBnCipJYPJEzEu5A3y/jtWZIAdfF0bqZGMFYTcHzeb
	63DWmtawNGsb0GAHGtGEwTHoJQo9LmeJVqfuBfJceEO7q1bsqhdwDFsQu3YZlR3INObswv
	ciSFmIuS2msPO59aT1cuOPqd9n6lrjivgOC+q6ZxwWs8vKDHYmxiY=
Message-ID: <3d717dc6-5d84-471f-b368-44dc1332f3e8@a1.net>
Date: Thu, 10 Dec 2026 03:38:20 +0100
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
