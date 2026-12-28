Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445822;
	b=1Drx0/clU0Nf+NA4m8AMi+Y+iRWOaqo9Kw/8u16y1nnWsWZbD1iI7I/pYuSZGrYXYszG
	 2S3VaTDQqFWNN65gV4+Cz+qmktQyrgYY5Xt36j0ziYQfLSq7sHKLTIKgZPynPSuQMgO4i
	 IYdhWr9gZf7IsHBU9GVrrf4hp1MPwLPxY2jEaxrqGSXdYAMzs+67kWIHwxbctSNLspRgI
	 IpNgFmSZEmlfRhVWqFX6I2RTtuRe6AT0fayAgoYJ9HBN3710FI4o8qelg74ymWkmkJ/n8
	 e2TJosERGbqiy7D8Cu6hKn9n20eASFA7BPcmhFp9c08vqKvGan+sZVFnH/GvYBIMDIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=587ahsgUWTMxU/K4B/GHxP8oUbOXdRxwr856pBTE65E=;
	b=oqmVW6828srwyHGi9ibKTGMCaRzXuFhDgDeg3/nKdrIR6fx8k0rrp+SKP3QlozE8y/+l
	 h2jyGpFpZE0DtI7+R67KdlMX4oTGsS/S9LPa8cQYHxwKK5kTeN4TSDYTAtO0hGAqiWM0O
	 pdr/qFmx+wwfKtFL/3N4XQUntbrniGRgtt7SesYmvhbsvfWv6U7XWvSyUgUO75V+sotgh
	 MiATFiWxR0WgZmdKdUL1NbPyZyPXlxMHhz24NMeNV9LhYyf7Gz4bj6IvR1Lz8Wwxxaqz7
	 mwB38Jawzvwcj1gw/Xo16OCxCI1wIUMg/3VF+BSL3nvBZCggyh94dzYRV3aJYLHOsoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pSjC/DjO";
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8389606A682
	for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 08:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8389606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSjC/DjO
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f23caebb97so3324758b3a.3
        for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 00:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445821; x=1799050621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=587ahsgUWTMxU/K4B/GHxP8oUbOXdRxwr856pBTE65E=;
        b=pSjC/DjOMCSE2zMSsw9XFqriJABHIqH6Z1AZSEYp4gHwrQ+oFLOsve7HUXvUtJyuAU
         dt1lUoOZdsNQ+ktsoZwD6eB4ZqVh7RCkTk3Q3vL8scG0enfXJHqpSA0N3vT7RIKkW2M6
         XF1v22vMWI26MqjcPsXZOcLoNu4BcuImOmfPhxhYORVdqsdInNvVRxCj62rBzqZoriSe
         gGItdWjKMz35SZyy3DJSmbSJq8doivybAvDE/MHWJ0SkjxGpw6jOEqqsA2YMRgyO9Wc8
         pVK0CyL1MLuwKqNu4oMXRJwcPQBqw+xurz39e4+fsnijgiefBuNVZXW4od2+RBnTGzk7
         5oEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445821; x=1799050621;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=587ahsgUWTMxU/K4B/GHxP8oUbOXdRxwr856pBTE65E=;
        b=M06ddRS9vCigFjx61BGmok9R2fwkOcyYEaAhDMLGGQ6myZhmWwO8rp4S9bJ8YRnmGP
         2lv00moq/u7OHjYyOO2TJHBbdnccK09+CDX/oKERkISrdpW9rfitMIsylR9aCBrn/qSZ
         I6IUGpfWfAC3jN1snHdgeRIemwaW5OEfQ/SQw6Bt7rcEGiC78gQmf2fEWwTwsMNqTRXW
         yLAU+77Bp7h8oUHai7VgJE0X9fWOCEQomJSd9LU7yOaIaAlNgbmEDpoxgM/Y21SQuZE+
         FqGJEsmPmsn95KLKabkjIfb/d8uLve5e5tLjf9ua2iYE3l/V2p63hnhfOhHVh/JPcFL3
         XWIA==
X-Forwarded-Encrypted: i=1; AL+hErFvmvtRXPpnyvNez22Ec4gWclyOTFbVCLyRiH+FJNudCAHR6vH00u9GcelMq8iI3wEYjZh7qbdlzS/wwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHghr1gPZZPGO+9CcpEyxxQiFaHpysRuLyXoYLmNxl2fwfSsfZV
	eds1vM6UYJD9YRL2LqLTAnSq7QISs5QLurYdtbie+YjhTYyn5lw6drhl
X-Gm-Gg: AZFdTZdkjscmaA+nXcP+1HOa6X9I8LEBfOWPvmjG4BV8HibxL3FQtskST6veeDbRiko
	PolEcjBWcAB8tQrou/CquKTd2NeVH6NhLPBvjVZMQbAqDVJRzwDMYokoJvv4HuPCCAlGjXGw1Hk
	BNFVfg0op36H5pE4WujFUU1jgFErhW/j4SLxtORzR/cPjweLqB4eMUqWGOMFqlIWoii4FmGu9MF
	6ehZUB4qQRnYuvFIMCQdVCGi6HbVJ0gO0cI9RmC8wj6IdbkVxDNyCPFpGwdSQATMSDLyWzQIbgI
	jGt0+kXti9y0l7qU5GGDRekdIUdn9lD+dXXvop9pU2Je2Ny3QTZiO5OHyAllcjOLWgcapMtarH8
	3j3RhMWjUSIdenFbU4ubCiBSeMOfA/+Rm5D06dEtisHWyuWkYVdA70w7LH5N6Mv46Lx2gm/vp6J
	g28MXO2S3TbE8/T5T0f1dWwsrubeVz1tI0N/LGZIIcyubhCl52rkSTXG0JfZ6/nqHhWPSpR22sc
	ILFX9m6TOFYyyV6EUa7zn4xz0hsfOZRUlTQAz+xN++Eh5ibuZ05K8TzO77esom0zMqnXcz60xuO
	anaYJtyoDnJ4lt2qBOqSa3qy4KAXp+fQVCdCnPy/WufPT17eoRNdxSBZAO9maxMNCs9eyTaxHyt
	PfHrotAP0R1gzxR3hSWAsYqjFi6r8ZjgirB5tXYZDNBRm+W+MYE1NytkqHgUUj5wngZ39rG8jxx
	MzMxw+wKPQ6YtiTxB6L+HWcg==
X-Received: by 2002:a05:6a00:2190:b0:89e:37b0:d1bc with SMTP id d2e1a72fcca58-8f274e02541mr14747651b3a.28.1798445820861;
        Mon, 28 Dec 2026 00:17:00 -0800 (PST)
Received: from james-kubuntu.localdomain (n58-110-95-24.mas4.nsw.optusnet.com.au. [58.110.95.24])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm20096019b3a.37.2026.12.28.00.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:17:00 -0800 (PST)
Sender: James Poulos <jamespoulos113@gmail.com>
From: James Poulos <supernitsuasnowpee@gmail.com>
To: deller@gmx.de
Cc: tzimmermann@suse.de,
	linux-fbdev@vger.kernel.org,
	linux-omap@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	James Poulos <supernitsuasnowpee@gmail.com>
Subject: [PATCH] fbdev: omapfb: Request memory regions for DISPC, DSS and VENC
Date: Mon, 28 Dec 2026 19:16:52 +1100
Message-ID: <20261228081652.222726-1-supernitsuasnowpee@gmail.com>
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

The DISPC, DSS and VENC drivers map their registers with devm_ioremap()
without requesting the memory regions first. The ranges are therefore
not marked as busy in /proc/iomem, and a conflicting driver that maps
the same registers is not detected.

Use devm_platform_ioremap_resource(), which requests the region before
mapping it. The mappings were already device-managed, so their lifetime
does not change. The component framework releases them on unbind, which
allows the regions to be requested again on a later bind.

The register ranges of these blocks do not overlap in the omap3, omap4,
omap5, dra7 and am437x device trees. The omapdrm driver already uses the
same helper for the same blocks.

Remove the DSSERR() messages, as the helper reports errors itself.

This addresses part of the "Request memory regions in all fbdev drivers"
item in Documentation/gpu/todo.rst.

The code and this changelog were generated with Claude Code (Claude Opus
5.6), which was prompted with the text of that TODO item. Compile-tested
only, on x86 with COMPILE_TEST. Not tested on OMAP hardware.

Signed-off-by: James Poulos <supernitsuasnowpee@gmail.com>
---
 drivers/video/fbdev/omap2/omapfb/dss/dispc.c | 16 +++-------------
 drivers/video/fbdev/omap2/omapfb/dss/dss.c   | 16 +++-------------
 drivers/video/fbdev/omap2/omapfb/dss/venc.c  | 16 +++-------------
 3 files changed, 9 insertions(+), 39 deletions(-)

diff --git a/drivers/video/fbdev/omap2/omapfb/dss/dispc.c b/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
index cbe3cc545131..3c2c0c3423f3 100644
--- a/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
+++ b/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
@@ -3902,7 +3902,6 @@ static int dispc_bind(struct device *dev, struct device *master, void *data)
 	struct platform_device *pdev = to_platform_device(dev);
 	u32 rev;
 	int r = 0;
-	struct resource *dispc_mem;
 	struct device_node *np = pdev->dev.of_node;
 
 	dispc.pdev = pdev;
@@ -3913,18 +3912,9 @@ static int dispc_bind(struct device *dev, struct device *master, void *data)
 	if (!dispc.feat)
 		return -ENODEV;
 
-	dispc_mem = platform_get_resource(dispc.pdev, IORESOURCE_MEM, 0);
-	if (!dispc_mem) {
-		DSSERR("can't get IORESOURCE_MEM DISPC\n");
-		return -EINVAL;
-	}
-
-	dispc.base = devm_ioremap(&pdev->dev, dispc_mem->start,
-				  resource_size(dispc_mem));
-	if (!dispc.base) {
-		DSSERR("can't ioremap DISPC\n");
-		return -ENOMEM;
-	}
+	dispc.base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(dispc.base))
+		return PTR_ERR(dispc.base);
 
 	dispc.irq = platform_get_irq(dispc.pdev, 0);
 	if (dispc.irq < 0) {
diff --git a/drivers/video/fbdev/omap2/omapfb/dss/dss.c b/drivers/video/fbdev/omap2/omapfb/dss/dss.c
index 3624a7fbdca8..172298a3cff2 100644
--- a/drivers/video/fbdev/omap2/omapfb/dss/dss.c
+++ b/drivers/video/fbdev/omap2/omapfb/dss/dss.c
@@ -1066,7 +1066,6 @@ static int dss_video_pll_probe(struct platform_device *pdev)
 static int dss_bind(struct device *dev)
 {
 	struct platform_device *pdev = to_platform_device(dev);
-	struct resource *dss_mem;
 	u32 rev;
 	int r;
 
@@ -1076,18 +1075,9 @@ static int dss_bind(struct device *dev)
 	if (!dss.feat)
 		return -ENODEV;
 
-	dss_mem = platform_get_resource(dss.pdev, IORESOURCE_MEM, 0);
-	if (!dss_mem) {
-		DSSERR("can't get IORESOURCE_MEM DSS\n");
-		return -EINVAL;
-	}
-
-	dss.base = devm_ioremap(&pdev->dev, dss_mem->start,
-				resource_size(dss_mem));
-	if (!dss.base) {
-		DSSERR("can't ioremap DSS\n");
-		return -ENOMEM;
-	}
+	dss.base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(dss.base))
+		return PTR_ERR(dss.base);
 
 	r = dss_get_clocks();
 	if (r)
diff --git a/drivers/video/fbdev/omap2/omapfb/dss/venc.c b/drivers/video/fbdev/omap2/omapfb/dss/venc.c
index ed283029ad95..c9082689cd44 100644
--- a/drivers/video/fbdev/omap2/omapfb/dss/venc.c
+++ b/drivers/video/fbdev/omap2/omapfb/dss/venc.c
@@ -806,7 +806,6 @@ static int venc_bind(struct device *dev, struct device *master, void *data)
 {
 	struct platform_device *pdev = to_platform_device(dev);
 	u8 rev_id;
-	struct resource *venc_mem;
 	int r;
 
 	venc.pdev = pdev;
@@ -815,18 +814,9 @@ static int venc_bind(struct device *dev, struct device *master, void *data)
 
 	venc.wss_data = 0;
 
-	venc_mem = platform_get_resource(venc.pdev, IORESOURCE_MEM, 0);
-	if (!venc_mem) {
-		DSSERR("can't get IORESOURCE_MEM VENC\n");
-		return -EINVAL;
-	}
-
-	venc.base = devm_ioremap(&pdev->dev, venc_mem->start,
-				 resource_size(venc_mem));
-	if (!venc.base) {
-		DSSERR("can't ioremap VENC\n");
-		return -ENOMEM;
-	}
+	venc.base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(venc.base))
+		return PTR_ERR(venc.base);
 
 	r = venc_get_clocks(pdev);
 	if (r)
-- 
2.53.0

