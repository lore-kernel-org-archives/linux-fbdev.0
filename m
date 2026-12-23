Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027981;
	b=k3lFGdK8uxNaQ65+zR5yucPa6N4Z9RJvmwgSbbO0+7KgvogJskdyCeU1VUWgXt3w+ViY
	 x+AyQ1Ar0y5tDH7GmfdK611AouhPTq3d86oHtk5Vlq8qTr6uPwlNOChYjx8qd/Dm0ElZE
	 5wjvKlGJhCGLDZ0Bg/FYA8D0e5BFo5xxsziLXxIeOsSDw1G94y1rAMzYhJ8MTJIlu/Ebe
	 sv9wWKPx/g1nW3tHUq4ixx63usbOoFyYkDqlswd0ztniNMybPo5Hw9e2RZmzr+WqK82hd
	 zY27e8wp0OY/bYHzQSRw3DcQXVs/L99uS3DVs05RSiIpOpz+4W7KeVbv3KT5nmXwo8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XTL5ssr4ajGKjSVwtjUM1mdT5CIFrCA3GhZrR/Cvreo=;
	b=peTdVabEmbm7Fq7YYmUvfW0vNCtBc3zw6PfUGa9ja+UtjJhTGg3DKYlcyujoL2dsFxNd
	 OB9U+8fegOLt1ItpxlfRvUEA3vuhOFRcApWMLrx4p7LR8yFL2am0b6O6ofZE5YmWfx9RJ
	 UsyIn5XHUku84y/mBMkeRY2N3VBmr9Fvohl9NslxA/9LyHl9G7ViaeI2qUyA05tJPqrOs
	 adie3id1GK1BFq5ncBx7jPPpr7Si72zBWEm5lIqLl9jC2vpzmQPy25HgI2xHFb+Z2ZK8X
	 tdUziLQ9gG6CcxxjOFlngM2rxOgaEm43Mgv+61fXIH2BTTusTJ4Je1pk3IT+/xteesA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOHzwMGo;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C49606A31A
	for <linux-fbdev@vger.kernel.org>; Wed, 23 Dec 2026 12:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C49606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOHzwMGo
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ee4098b973so1106260f8f.2
        for <linux-fbdev@vger.kernel.org>; Wed, 23 Dec 2026 04:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027980; x=1798632780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XTL5ssr4ajGKjSVwtjUM1mdT5CIFrCA3GhZrR/Cvreo=;
        b=gOHzwMGoGaSuMuKGi8TtV3/X7uJEDVxCNKxPT/gCMe/xn+YLAFYf7b4zc5Wkww23ca
         y998378180O6ovpwkanxL2riCls1cCYkhBhpKYq/x9Vshsfc2aoBgljCvNUiAbBbr1ac
         8kxxHbYNa5FeKG8uQUJSyYiXLtoi99qgnzOxfdANO75Pc5E7lEm2rUeYHry6MvbWvwrK
         XXPoj6RsNO5Ocfso3iGCxMkt2rWv/8ukWWPhPV8A66WvlcoKDQ1YC2VHub053DX7+dDw
         HFYndtnjqcu6AJIrtBnD9DdeH0LOaXj3kgl7BKO2zGAn/Sow9SEQw9S7NtR02Gz8HDDF
         mj2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027980; x=1798632780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTL5ssr4ajGKjSVwtjUM1mdT5CIFrCA3GhZrR/Cvreo=;
        b=wjHN8hcbLMYDgAWirgVao3zPgvNTYtLe40Wq/Q9b4JnhxaRxo9djzZhaSma+SSEaYK
         CplpYIFNDaeHULFkmLr+XdKaVhgMJPrkJtjwjvlNVhALPCjbAhEdrAIAveXVlhr0Ck+3
         oX3hRF2w+9Fq7JMirwbgDo780j6m7qajnLE1J5xVT6YAeEjjbk+ZprCfas61ufGrwF5j
         9ILcOmuBXakiLoXinuaWPzjnyWd6lBA/EILgPWTJRiq4M03r0HYBEDHAGuwr9t9V7L98
         SYgLukhASkX0oqt+ZXbUe0LB4wrpxp4i+GgnZfLUtK3Zjgki1eYd0wsduirKwcH9R+mY
         RacA==
X-Gm-Message-State: AB4q+uGhAmh1Aph/s8qUVdbZNfcv2eZRHaVBlDbz1MyfqYCG+5pJQO+S
	wKm/6/rvayrbWvfS3CPOsQi7gmqL+noCtl0c/rkCeG1l85jExYCKmz5F
X-Gm-Gg: AZFdTZetFQiTGfc/2WVxzOnCaYooSYnpR0xcR4Nb1i/0wPk10xDRIyfBUMG+Nr9OBJj
	hk4COQGybEiDjjuWSJpAs64QbT8ZyZuMJcrDV2wKQDCSyMU5goLvKqA9sW1Xz9GiYlcmk6NW8NL
	2EdzHCbuMIcgYO0nrQAaASzja38wEW4xWRps/rANfi914uHXYH2DEO1s3Lhzf5gYLv7APPDXkXu
	5Jz+nNb7H4voLBmQ5wK3zbwZP3P6568LRdNGz/hgVqyrGB8tIuMF2LU7JhSHWpPwfM5siH2ZU8/
	c1YFPYlmHNeEoHBrCEyOPuL8qP6Zpqn+dOthEjn9raKqojLimbjI7NcDX2aDyy+r9RJllV0tuhL
	x0YeaBv9yG3fOYwUgfJhynZV5OFSXt22lU11jYoE5lqBq9mvajHjAjnNsfuBLgzvfIlliyyppUl
	NBsnNHi2k0T+78ZyKSBeGrdStYHiANeCH8iciy7pql9wPt1UrKzlGA6nHtI8qM2kZF+lcXwJTXl
	gBgdkOVL/su0TEcDAXpMsnaynL6GAyDeg9UKUuac9mwU/mPX8GS0FYzNrZizL2kzMl1YDu6SAeM
	3pcqdaK8OWdaUBphF/xUc9ncKrANA2hkQrAWFalGICsUJHV/jby5MIHMurfZNR05sZVt3FngIwS
	ftGOi5LXy1TnVcK3jwXxKni5xiJM/LUd6nSUuDV5LxWIPLcVXZsvl3g==
X-Received: by 2002:a05:6000:26ca:b0:4ef:a2fa:44ec with SMTP id ffacd0b85a97d-4f00e0e0c94mr10075548f8f.39.1798027979514;
        Wed, 23 Dec 2026 04:12:59 -0800 (PST)
Received: from lorenzcoder.home (217-149-162-234.nat.highway.telekom.at. [217.149.162.234])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm29102994f8f.30.2026.12.23.04.12.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:12:59 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] fbdev: sh_mobile_lcdcfb: request and release MMIO region
Date: Wed, 23 Dec 2026 13:12:54 +0100
Message-ID: <20261223121254.99896-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

sh_mobile_lcdc_probe() maps the controller's register region with
ioremap() but never calls request_mem_region() beforehand, so nothing
prevents another driver from mapping the same physical memory range
at the same time. sh_mobile_lcdc_remove() correspondingly calls
iounmap() without a matching release_mem_region().

Add the missing request_mem_region()/release_mem_region() pair around
the existing ioremap()/iounmap() calls, following the pattern used by
other platform-device framebuffer drivers in this subsystem.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 drivers/video/fbdev/sh_mobile_lcdcfb.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/video/fbdev/sh_mobile_lcdcfb.c b/drivers/video/fbdev/sh_mobile_lcdcfb.c
index a8ef7c5993..bca308a3a6 100644
--- a/drivers/video/fbdev/sh_mobile_lcdcfb.c
+++ b/drivers/video/fbdev/sh_mobile_lcdcfb.c
@@ -2300,9 +2300,12 @@ static void sh_mobile_lcdc_remove(struct platform_device *pdev)
 		clk_put(priv->dot_clk);
 	}
 
-	if (priv->base)
+	if (priv->base) {
+		struct resource *res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 		iounmap(priv->base);
-
+		if (res)
+			release_mem_region(res->start, resource_size(res));
+	}
 	if (priv->irq)
 		free_irq(priv->irq, priv);
 	kfree(priv);
@@ -2586,7 +2589,11 @@ static int sh_mobile_lcdc_probe(struct platform_device *pdev)
 	/* for dual channel LCDC (MAIN + SUB) force shared format setting */
 	if (num_channels == 2)
 		priv->forced_fourcc = pdata->ch[0].fourcc;
-
+	if (!request_mem_region(res->start, resource_size(res), dev_name(&pdev->dev))) {
+		dev_err(&pdev->dev, "unable to request mem region\n");
+		error = -EBUSY;
+		goto err1;
+	}
 	priv->base = ioremap(res->start, resource_size(res));
 	if (!priv->base) {
 		error = -ENOMEM;
-- 
2.53.0

