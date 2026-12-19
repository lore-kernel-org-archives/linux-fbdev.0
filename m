Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638984;
	b=uowNuQAxSaBt2CC5+TtLzW/59Yav+P1XN2I5qBD7vHAdFtsRxTFrA1KTotoX9eI7nAtQ
	 G0iK5DDHU9MEJshjmWkKnjq9NTAANW7vAASuwKTUAV9AWo8IWyYoqSKIGmXjABWv/iHfO
	 ABb7fhb3kFpw+Vu5bQzQt10h0TkSOhi/ZU/PamIO+bi7Wh2OlrIGOFlpr+dGaLgnigH9p
	 xvMz6XKO6ROSF7pwYj12QkqLWIno5FsCXTzIoIIqrJ/QTWzv27fqyKpAA7jGv7ySYNTbt
	 L2j9bIioV4d3XO5iCZeJJk7Gjc1Vfx9PsdmXscPlg2m8ZEk1RkijGBBwKCEFxJvD+mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C8x2crPRzkqvwGYpHzp/tVrfoZCw+435kvYfh60zBQI=;
	b=egbT6Ks2xc5GLdG08yQ6QWUmz0CTGnOJGXB8spoVVYyhUX0jgFbEVGi3Z+zYXAowesAs
	 G6TjtsvKm8lJGqbe1QfwiqF1/z5qU1E9nQjOiQ3LheK5y1es8J4rde/9tc0rM7nlE238w
	 kLYSbdnl3pNVepEBWGdgyA+LUX/2YHpfAQjorShAqXiL+fpNZwWXIRVrKapk8CMocQj3l
	 /al8Y61Vjy7WEnh+PPqY0cjARlAwWdiwrjge61TUsvHvLK8BESea1678pGfL+GmGz4Edi
	 3d/RUhGLA/vfAdH8AspJ5YCyEPK8/1ZJIfJGy/2T9dVf4DeJzBqm3aIHcxMmUSdCoBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3lYwjy2;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337E4606A339
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 00:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337E4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3lYwjy2
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3301150c88.1
        for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 16:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638983; x=1798243783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C8x2crPRzkqvwGYpHzp/tVrfoZCw+435kvYfh60zBQI=;
        b=b3lYwjy245nFizZq61LeHIoGDMEEXu1zZg4k8iDLPj97HnCjTg/msvBCdjWM8TTicF
         rNRg8t6H6I6k59rsAF1yhkMSea9BxnQ9F08PlmC7YVcvJ83LnbjgApn64KYBDssLL4eU
         /MDDf5yg5FP9rGLywDSYtmLqk/wRhA+COxi+X6a6uKgsGFy79svR/FhE0HdOa7YLtAHH
         eD0uT7jTka8CBPIUBUQP5JacH2VcLLQRjt2Is2+AXpRA3vTAVFlk24/Dy8Ua/TNAknwR
         e4hxOBVx+O5+XU99YhiYt3HAJ0idaglSZ7frWS2JvD1+X+5uJJKPulQFniTY7GYHseZU
         8hiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638983; x=1798243783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C8x2crPRzkqvwGYpHzp/tVrfoZCw+435kvYfh60zBQI=;
        b=meQ3Kyl1t2usdHU+hTSpCWXvu6aDYpSUX+uNAOaxuzTojO4gkRdw47kTSkt8pkwadN
         th0yBUIz23rlk3rvbBwbEpq8cspQLs5C/1gsaBKh8wH9U9gkAH1QQ6jXNVyLvQ0xeXF8
         seMVfKH825VBDCOT3l9i+xSlWt8vYje5Ghe/pMXThKUug3ChKeRv9It++iRYtOcE67vI
         ODCi6IFCU9SHJJEgbFTybqxsnEzYSPJwZqQQPbqn/Anyuc3Jbb4+zNgK+HY2y6LMPvOF
         dVrXqgO3zYPGwdscanh2hzIjhV+pdoDIHKPMg3JVY62+oOxRq61tWyfgepmijBzKdO8s
         SiCA==
X-Gm-Message-State: AB4q+uG24ZIZu+aRyS+/meTuJgn5u2i47dYom+uaDJ4l20HWBoJQKx2+
	Hd6qT+dWQvPDWfcjCg+QzWM0JErpGVhPhZ+6QJE+Gx3beptqsGGR66OF
X-Gm-Gg: AZFdTZcAyX4a4KERaFTJG9Re99+0a31e+TM96DgUdJ79mclu8UtDmJskN/ry90ze4jI
	oMyZRGHxiCR3co2E3Lg1CTJuiV7ZRtOdfKTWuD3UorypcPq7MXgYHAkH590Vh+rBNDwYGxJzgQz
	31cAsox0yLkl7Y5XR+hZKYU7sQiFPvvetNQotKEpgcfuPYOLuDMvP3SJSODovu5l2yMIIPW1NlR
	bAPQ7b0jMiUgIxCLTZiEtbNZWqm+wc2R70Sim/rn5gwD4l36br2/Mcfjvlu1m2XFtMKSNI/GhvL
	HAr95bH8suvoHSoum0otnILuBOODk38Fnrm+rBmXx9Ug5UHNTsH1fFqfcEw65hgnd2dWP9BJWTE
	+PiHv4ADf6v0E5Pb5iGhkyq3gbt9ArHrF1QEu+bL5sXa61WJFd2M8/mlGKibGfX6xLmSyWcoBYB
	CmVKRySO/aJw8B34EpOyijYKlm4M6qU8x2icBSCNsNRAmrasDJbc0nt1ef5aWhHU6qjzwTRRR/q
	wwN0YLvOa975jew7XVmDvkrJQeUZAxFFW+VOwt+fzUVRtMEsFQhyTGJL5qgjVzcB16OP8310CmI
	EqRniAk/bUmtkxiub2PECWNQ7XoxdBZvxZN5p8sAMJzPTHyKR+U0dtv/3K5ryyf4E4m+tX3k4mL
	t46gm5dshQfU=
X-Received: by 2002:a05:7023:c9e2:10b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c14ef97258mr354479c88.17.1797638983034;
        Fri, 18 Dec 2026 16:09:43 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac0:1000:dd7::198:ee])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm602382c88.9.2026.12.18.16.09.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:09:42 -0800 (PST)
From: Clemens Zangl <clemens.zangl@gmail.com>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Clemens Zangl <clemens.zangl@gmail.com>
Subject: [PATCH 1/2] fbdev: tdfxfb: Keep the strap bits when booting a card
Date: Sat, 19 Dec 2026 09:09:23 +0900
Message-ID: <20261219000924.53230-2-clemens.zangl@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261219000924.53230-1-clemens.zangl@gmail.com>
References: <20261219000924.53230-1-clemens.zangl@gmail.com>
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

The number and size of the memory chips in DRAMINIT0, the memory type in
DRAMINIT1 (SDRAM or SGRAM) and the PCI configuration in MISCINIT1 are
configured using physical resistors on the PCB (straps) and latched at
power-on.

The OEM config table of the BIOS is generic and does not provide the
board's hardware memory configuration. On a Voodoo Banshee with 16 MiB of
SGRAM, the table has DRAMINIT0 = 0x001798e9, while the memory strap bits
are set in the register after power-on.

Writing the values from the BIOS config table as-is clears these bits,
and do_lfb_size() then reports 8 MiB instead of 16 MiB. Comparing
DRAMINIT0 with the table directly also fails for a card whose straps are
set, so such a card is booted again even though its BIOS already ran.

Keep the strap bits when booting, and ignore them when checking whether
the card was already booted.

Reference: 3dfx Napalm (VSA-100) Datasheet Rev. 1.12, Section 4,
Table 4.1 (Configuration Strapping: strapInfo0, pp. 50-51):
  - dramInit0[26]    (Number Chipsets) <- strapInfo0[5] (VMI_HD5)
  - dramInit0[29:27] (Device Size)     <- strapInfo0[15,14,6]
                                          (TV_DATA3, TV_DATA2, VMI_HD6)
  - dramInit1[30]    (SGRAM/SDRAM)     <- strapInfo0[10] (VMI_HA2)
  - miscInit1[28:24] (PCI DEVSEL, BIOS size, 66 MHz, AGP, device type)
                                       <- strapInfo0[4:0] (VMI_HD[4:0])

The datasheet is for Napalm (VSA-100) as no Banshee datasheet is
available, but testing on a real Voodoo Banshee confirms the strap
layout is identical and the board comes up with the full 16 MiB of SGRAM.

Signed-off-by: Clemens Zangl <clemens.zangl@gmail.com>
---
 drivers/video/fbdev/tdfxfb.c | 29 +++++++++++++++++++++++++----
 include/video/tdfx.h         |  1 +
 2 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/video/fbdev/tdfxfb.c b/drivers/video/fbdev/tdfxfb.c
index 2819875..997fb2b 100644
--- a/drivers/video/fbdev/tdfxfb.c
+++ b/drivers/video/fbdev/tdfxfb.c
@@ -415,6 +415,19 @@ out:
 	return false;
 }
 
+/*
+ * Bits that are latched from the board's strapping resistors at power
+ * on. The BIOS config table doesn't hold them, so booting must not
+ * clear them: do_lfb_size() works out the memory size from the DRAM ones.
+ */
+#define DRAMINIT0_STRAPS	(DRAMINIT0_SGRAM_NUM | DRAMINIT0_SGRAM_TYPE_MASK)
+#define DRAMINIT1_STRAPS	DRAMINIT1_MEM_SDRAM
+
+static u32 tdfx_keep_straps(u32 val, u32 cur, u32 straps)
+{
+	return (val & ~straps) | (cur & straps);
+}
+
 /*
  * Try to work out if the card was booted or not, just checks if
  * one of the dram config registers matches what is in the config
@@ -437,8 +450,11 @@ static int tdfxfb_hw_init(struct fb_info *info, struct pci_dev *pdev)
 	if (!have_cfg)
 		return 0;
 
+	draminit0 = tdfx_inl(par, DRAMINIT0);
+
 	/* Card is, probably, already configured. */
-	if (tdfx_inl(par, DRAMINIT0) == le32_to_cpu(cfg.draminit0))
+	if ((draminit0 & ~DRAMINIT0_STRAPS) ==
+	    (le32_to_cpu(cfg.draminit0) & ~DRAMINIT0_STRAPS))
 		return 0;
 
 	dev_info(&pdev->dev,
@@ -446,9 +462,14 @@ static int tdfxfb_hw_init(struct fb_info *info, struct pci_dev *pdev)
 
 	mempll = le32_to_cpu(cfg.pllctrl1);
 	gfxpll = le32_to_cpu(cfg.pllctrl2);
-	draminit0 = le32_to_cpu(cfg.draminit0);
-	draminit1 = le32_to_cpu(cfg.draminit1);
-	miscinit1 = le32_to_cpu(cfg.miscinit1);
+	draminit0 = tdfx_keep_straps(le32_to_cpu(cfg.draminit0), draminit0,
+				     DRAMINIT0_STRAPS);
+	draminit1 = tdfx_keep_straps(le32_to_cpu(cfg.draminit1),
+				     tdfx_inl(par, DRAMINIT1),
+				     DRAMINIT1_STRAPS);
+	miscinit1 = tdfx_keep_straps(le32_to_cpu(cfg.miscinit1),
+				     tdfx_inl(par, MISCINIT1),
+				     MISCINIT1_PCI_STRAPS);
 	dram_mode = le32_to_cpu(cfg.sgrammode);
 	tdfx_outl(par, PCIINIT0, le32_to_cpu(cfg.pciinit0));
 	tdfx_outl(par, AGPINIT, le32_to_cpu(cfg.agpinit0));
diff --git a/include/video/tdfx.h b/include/video/tdfx.h
index 6144633..d6669b9 100644
--- a/include/video/tdfx.h
+++ b/include/video/tdfx.h
@@ -104,6 +104,7 @@
 #define DRAMINIT0_SGRAM_TYPE_MASK       (BIT(27) | BIT(28) | BIT(29))
 #define DRAMINIT0_SGRAM_TYPE_SHIFT      27
 #define DRAMINIT1_MEM_SDRAM		BIT(30)
+#define MISCINIT1_PCI_STRAPS		GENMASK(28, 24)
 #define VGAINIT0_VGA_DISABLE		BIT(0)
 #define VGAINIT0_EXT_TIMING		BIT(1)
 #define VGAINIT0_8BIT_DAC		BIT(2)
-- 
2.56.0
