Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509358;
	b=HWbdBdV2ZYqkmCTlO3aJrJPgWRxDXbMMedOIpU8QSrsUB6Tz+Ml0NveV4caoaK1Vw2pC
	 Mr+doHMXWpFgvBp5h2eH9hgfyL91Ff4kwVRPMwG4ZY8YHrr0husbID2dIJuRPDbRUu194
	 tUdqYqT6D4QgEYD/LojmRx6IGC1uCtfRWs2FGGp0gqDcCJWWycdvwEjhZWcHjxhQ678h1
	 TQyi6i63nyjFcnYlZvs3NxRHzqp3ndwiEDqhhKwt1NXZKeMe7gtNncZ2TFUWDGJ/XkG05
	 g6wWn8yQoNeSuyQJ+lOkyL4wrMoDZt6/puIAovkRcj5tTKh53m1ctf6qva3BgR/4bqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509358;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=13EXopFi3w0XrrmJVkwuTSCadvk27+kUqA2MYlcO2tU=;
	b=dCdDVwT8ird60aNqs96BSdbK6gJHF/ykzXzecDsUt9yeXxhHfapWAVb+rOsK17DBmxOB
	 M/sGMnVBBIFIyyewJKS+3z1jBtfybYIhqck3FdIIp2k3oKf+3pXxfhd8wv1gyL44d9/UR
	 88RD5UPQQAdd/4X5Vi7mWEr5rzU9dQkIpzJvc49WRdf41/YJEUOqwvlWxV2EWF7UOiTob
	 xfNAug3J32ZlYhTcHU01OU8UBZ/R0gNNrzLjf7wnyT9wFwEPxK3V/vEbp6Xr+VYAHv2DD
	 i3xJWvJPJ0gv7u9Gz0eln9ug974Eit2ZeySMu48S602uOReArnsmiuy1Cha/SRcjOiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=d0UDhvhz;
	arc=none smtp.remote-ip=80.75.33.7
Received: from smtpout07.a1.net (smtpout07.a1.net [80.75.33.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A72606A33A;
	Sat,  5 Dec 2026 22:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A72606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=d0UDhvhz
Received: from [192.168.0.2] (unknown [100.64.120.221])
	by smtpout07.a1.net (Postfix) with ESMTPA id 4jhjXp56sdzGrqnr;
	Sat,  5 Dec 2026 23:22:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796509354;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=13EXopFi3w0XrrmJVkwuTSCadvk27+kUqA2MYlcO2tU=;
	b=d0UDhvhzvDeaUUbWdobRzGCY0IRoOI+/h0CQ11HuD1uCEDAhn4y1vB/cJV9wNNMsTLz6Ec
	p+JUUa15a7Gxj8Ir73Jt5cKO2RQVD0RVGWk8VD6aFKVfc4QD6J3jk9Ir6kd827SLI1XK0Q
	RR+sB4ZACqauDPTB27yRVjDGYdyhOAJN1fjlk062cb3Avj746z49uHOR3k327WbnhEiEAS
	3m5i9FoinwcIa3NFRkcQPTecIX6g/VRjHhYfxI1Bti/3VmCzi3vRBqNnVPTk46/mNlJxpB
	peVCwluFUWQLfukWyAxeLlx3oEhzXBn7tp2ujBLqPT5XcXxHWhASLt+yfbOAiHSVR37UoA
	SXWA5l3KIaU9yFBjJznkR/L/1TOQHhWyu/q0s5Xlt09QeHy0E1ouGsGIXdobkwSQwtuVfu
	mAlpK8/zZ+pPqmDs1j5xCEku9CDHXhgHCjot4t0vK4jo2YcA/V2HxKnmVUP50oF9SS5Frl
	safSOCFyeqf+no9/4lnev9lpreenIG1EaIBBZC4r9ck8EXXsN/mB+5TRg2Hb3eoJFjlYu2
	/Zs6qO4hgR7QYEy5OOT+8tN/461MpYb3gOgMmMRA/rjiPsHdIob1c1t6+8SFbqUuHvH5XM
	/Svrt4v0YBamC9hwfzCq3eb691bdoQOIMSbZhP7kqasstwUDZHNK8=
Message-ID: <ee9fe3dd-623f-44ac-be13-4eebf811bf5a@a1.net>
Date: Sat, 5 Dec 2026 23:22:18 +0100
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
Subject: [PATCH 04/08] viafb: fix broken depth selection
To: FlorianSchandinat@gmx.de, linux-kernel@vger.kernel.org,
 linux-fbdev@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Level: **

Motivation: get X/fbdev working
BUG: x.org's fbdev won't switch modes successfully,
due to a broken depth selection logic using fb_get_color_depth().
This replaces it with a saner one.

Signed-off-by: Johann Klammer <klammerj@a1.net>
---
diff '--color=auto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/viafbdev.c linux-7.3.0-gentoo.work/drivers/video/fbdev/via/viafbdev.c
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/viafbdev.c	2026-12-05 21:06:25.716339069 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/viafbdev.c	2026-12-05 21:23:05.684366305 +0100
@@ -182,10 +182,17 @@ static inline int get_var_refresh(struct
 	return PICOS2KHZ(var->pixclock) * 1000 / (htotal * vtotal);
 }
 
+static int viafb_pixbits(struct fb_var_screeninfo *var)
+{
+	return var->red.length +
+	var->green.length +
+	var->blue.length;
+}
+
 static int viafb_check_var(struct fb_var_screeninfo *var,
 	struct fb_info *info)
 {
-	int depth, refresh;
+	int depth, refresh, pixfmt;
 	struct viafb_par *ppar = info->par;
 	u32 line;
 
@@ -205,25 +212,31 @@ static int viafb_check_var(struct fb_var
 		return -EINVAL;
 	}
 
-	depth = fb_get_color_depth(var, &info->fix);
-	if (!depth)
-		depth = var->bits_per_pixel;
+	depth = var->bits_per_pixel;
 
 	if (depth < 0 || depth > 32)
 		return -EINVAL;
-	else if (!depth)
-		depth = 24;
-	else if (depth == 15 && viafb_dual_fb && ppar->iga_path == IGA1)
-		depth = 15;
-	else if (depth == 30)
-		depth = 30;
-	else if (depth <= 8)
+	else if(depth < 15)
 		depth = 8;
-	else if (depth <= 16)
-		depth = 16;
-	else
+	else if(depth < 24) {
+		pixfmt = viafb_pixbits(var);
+		if(depth <= 15) depth = 15;
+		else
+			if(pixfmt == 15)
+				depth = 15;
+			else
+				depth = 16;
+		if(depth == 15 && !(viafb_dual_fb && ppar->iga_path == IGA1))
+			depth = 16;
+	} else if(depth<30)
 		depth = 24;
-
+	else {
+		pixfmt = viafb_pixbits(var);
+		if(pixfmt >= 30)
+			depth = 30;
+		else
+			depth = 24;
+	}
 	viafb_fill_var_color_info(var, depth);
 	if (var->xres_virtual < var->xres)
 		var->xres_virtual = var->xres;
