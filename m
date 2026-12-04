Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364763;
	b=xD+/tnh/UjDW1qhfmiDyHaKNRw5LMPprPvj6urHqpe+iwCyh/f+lRsC2zU9KcSY52qOl
	 Zo1oaSkH/wZ7z5VYGEbU/EnWMOSaxfJoKcjLRDgkYhszpzcobO5bF6kteFF61sDm4tI0t
	 jG5Kz9dW28s1x3tBHxGqpVC3Csj7Tglk82/lIuNbSFl9Pxgv127j48/ys5rLSDcDMmOjl
	 ZYmyeRo0VCPsYT1CcpQ1tjHNcQ7NUDMKXLJbSYm/DaUuUhuCgTym1a9+pAZuEn6cyxVgO
	 +7lxLaejg+4JrldaR8z7xMfnuidbsDJuBAsJBs0tMGC82x1yZI9a0MCqJ63egFwRK3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c7Dqt+t4/ptxbiquQNWHPDEMa7wJaLJ7c3MDJnItJTQ=;
	b=0W6yiEVVezAvt1IarBU+itHMkotwzFmOorkzWhoJVR5qzpi7lahRrFAy+Ch6Pgl2x4n0
	 N+vnj/EjTFyM7rPL9UJgBH0vXZcFHOrdHLXAX7R1FSJCnEWY0GMood5kCJ+0eO/WkLWi3
	 uA6nqjtbCxwyy57EaBXXGUTi3/iBcvIFzH5QzxDuS+U3kH1UGRDFafQO2dwiNic1cxLDx
	 1rwFeoXn/ehf+wBYxDDxufRNGSC3HgwAA709RfGNZ+JwuZWuFxewyMtp0Ibhp/07yWpVs
	 yDw26pfhCDBNjxHkhNm1Qi9DLFt+ZYuX7HfI/scnyh/xKKSNNHk5TqBay1j0Ryy2Ahw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8XeDQtf;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C59606A322
	for <linux-fbdev@vger.kernel.org>; Fri,  4 Dec 2026 06:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8C59606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8XeDQtf
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae2fb3fe2fso4858001fa.2
        for <linux-fbdev@vger.kernel.org>; Thu, 03 Dec 2026 22:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364761; x=1796969561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c7Dqt+t4/ptxbiquQNWHPDEMa7wJaLJ7c3MDJnItJTQ=;
        b=W8XeDQtfsQsuefIZkGy6aj7OlYGSRXHj/Om52K8T6nXadnAHaZrhMwFzjIHVyYhIuq
         IYCjb8fnax2WhyoSFuUuFSfaNsd3ycz2Z4+c0k/tI2yRDkFrURkWRanOGTGB175MQlJ5
         9NeFuqnHsKndQbROgAfv4kKEJM+zyeWpAZkwBy0WZKsji5rFXhEVPQaTqLXDZav2EirO
         LPogJvirRzamWPO/Z5UjLDZwL0tmBOTE33jbiH5+Mj57KOdwFpOyxUum5nI95/uAgHne
         ocSbDsrsqG0GNkES0gIpNHa+R1j5lhOkyiCGO7lZWm5wgTAKPrw3YCnGTmt9pJE0UuP/
         zTJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364761; x=1796969561;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c7Dqt+t4/ptxbiquQNWHPDEMa7wJaLJ7c3MDJnItJTQ=;
        b=xhvh3vdKTSc30TUo1vbiWgxZxt2CZCWqfts3d0n0/trp6fIY8P94qfgyxvfKCgH0aF
         vPM84yqo+5ZQa6Tk2aJJ9Ujz6wBQ8QjNpuTwNTZYwh3HbGhStF05Wl9huHY6TDF2KdqH
         YMtzFzlRh9or6HSgmC7ls1h9RYuVaEzgkFH/zUzzXpYbuiIVBS7qCmj4AC1ZVzqAf3z4
         JiD60hh1ZbS3emrq2PRxezf0VcOmizEGYefJjMoOeEJwj3Dnj9JrmBeM6nkgxI6E4T82
         ESW9s5TDXnqdElMgK+2o6z60dE9PnPjaVrnO2CRG0skXMUc1suP95Kd6MSe0ShKqWTMk
         Jo4g==
X-Forwarded-Encrypted: i=1; AL+hErGkMnAhukuRi7qYTo+kWqcGwxRWC2Kiv9mCqI16p7GasLwZn9edAq7GNSU609/KVq+k/k26/cTGuFQc0g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+1Ex07nWfwLI6/2m8SxtaxUrRz8ZjxL7xMhabCKkA9+r050b8j
	1zR7Y/oWw6WmI5hZ0LoIXaEmU9r/sq8/4YCIdzZ8vlyieHZmePWZkoGY
X-Gm-Gg: AZFdTZd7XOv6b82589Hb9wjRnPBtVeJGvhGvDNxamPiTji9+urfvyeySkoA3GCmIbqr
	saaPR92i3V+CJhSG627SwRNR2YBYDlWFOLAvijfikHFYlmeHTREmQLksGZfuXOGYc6wkC3BWAYd
	HkbHj0+TGCqIw2cX0cs11sLmxhPgAmFBB7A+CZLJ5ywiEiQ/0abjqA/l1dX69qwIQlIAm44JYuT
	ESHGcNQpimyPsKO861UZKJdIMKCp566NjR55ETiYMTf/Xkh5X/gQPXqRtMFWCPmIdjn76gKAefi
	doA/Aszm9g57vEG2EmBqm3+KfRXtsOG0uEXtfKSGt5FJ2ZJZP4W/1NNMAjE/LQn5U/S3EjINNxF
	Hb+VoFZ1EgMU8cCyJgu87Gkex1L7Br8ii7vBoVDpnVkbyiTl5ZOGZY0ddgXmy4/b9h0oa1XyXRT
	t26hC6r5wUxwIwvIpe2/9PNgK/d9LocNHliA60OUplbtB3bVvZsURSf+lZjY5T1B+7O7J5L5vcG
	b+bsODL0coP276LSBlmWI87D6JY2GjEpKwD+hAfThQ/FN065Zlo8OQwcOitlKnYIFa7EgqsGYF+
	IqGigUXo0Y+THggwWKl38mmXwpkKMTRwlTPW3nRoKnTiDRvXRNjuejvJpMm/LkmN5m36NBZBrk3
	qsO/zfpZSeA==
X-Received: by 2002:a05:6512:3d27:b0:5bf:dc47:e4c5 with SMTP id 2adb3069b0e04-5c3861ce618mr215346e87.28.1796364760654;
        Thu, 03 Dec 2026 22:12:40 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a4e46dsm343876e87.27.2026.12.03.22.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:12:40 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Helge Deller <deller@gmx.de>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] video: backlight: lm3533: Support getting LED sources from DT
Date: Fri,  4 Dec 2026 08:12:28 +0200
Message-ID: <20261204061228.29205-1-clamor95@gmail.com>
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

Add support for the standard `led-sources` device tree property to
configure the mapping between control banks and physical high-voltage LED
(HVLED) outputs.

Reviewed-by: Daniel Thompson (RISCstar) <danielt@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
This was part of the original LM3533 controller DT/OF conversion patchset,
but it appears to have been accidentally separated during the final iteration.
Therefore, I am sending it as a follow-up.

Changes in v2:
- leds: switch to macros in regmap_update_bits() calls to apply 0xff mask
  since regmap writes may cause unwanted writing.

Changes in v3:
- leds part moved into a separate patchset
- switched to dev_err_probe()
- for loop moved out of if condition

Changes in v4:
- all code consolidated in lm3533_bl_setup()
- adjusted error messages
---
 drivers/video/backlight/lm3533_bl.c | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/drivers/video/backlight/lm3533_bl.c b/drivers/video/backlight/lm3533_bl.c
index fd6e7f4f1f61c..2d9558a4642b9 100644
--- a/drivers/video/backlight/lm3533_bl.c
+++ b/drivers/video/backlight/lm3533_bl.c
@@ -7,6 +7,7 @@
  * Author: Johan Hovold <jhovold@gmail.com>
  */
 
+#include <linux/bits.h>
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/platform_device.h>
@@ -21,6 +22,7 @@
 #define LM3533_HVCTRLBANK_COUNT		2
 #define LM3533_BL_MAX_BRIGHTNESS	255
 
+#define LM3533_REG_OUTPUT_CONF1		0x10
 #define LM3533_REG_CTRLBANK_AB_BCONF	0x1a
 #define   CTRLBANK_AB_BCONF_ALS(n)	BIT(2 * (n))
 #define   CTRLBANK_AB_BCONF_MODE(n)	BIT(2 * (n) + 1)
@@ -235,7 +237,12 @@ static const struct attribute_group *lm3533_bl_attribute_groups[] = {
 
 static int lm3533_bl_setup(struct lm3533_bl *bl)
 {
+	struct device *dev = bl->cb.dev;
 	int ctrlbank = lm3533_bl_get_ctrlbank_id(bl);
+	u32 led_strings[LM3533_HVCTRLBANK_COUNT] = { };
+	u32 output_cfg_val = 0;
+	u32 output_cfg_mask = 0;
+	int num_leds;
 	int ret;
 
 	ret = regmap_assign_bits(bl->regmap, LM3533_REG_CTRLBANK_AB_BCONF,
@@ -243,6 +250,42 @@ static int lm3533_bl_setup(struct lm3533_bl *bl)
 	if (ret)
 		return ret;
 
+	/*
+	 * If led-sources property is not set then either this Control Bank uses
+	 * its default HVLED or is not linked to any HVLED at all.
+	 */
+	num_leds = device_property_count_u32(dev, "led-sources");
+	if (num_leds > LM3533_HVCTRLBANK_COUNT)
+		return dev_err_probe(dev, -EINVAL,
+				     "number of LED sources %d exceeds maximum %d\n",
+				     num_leds, LM3533_HVCTRLBANK_COUNT);
+
+	if (num_leds < 0)
+		num_leds = 0;
+
+	if (num_leds > 0) {
+		ret = device_property_read_u32_array(dev, "led-sources", led_strings, num_leds);
+		if (ret)
+			return dev_err_probe(dev, ret, "failed to get led-sources\n");
+	}
+
+	for (int i = 0; i < num_leds; i++) {
+		if (led_strings[i] >= LM3533_HVCTRLBANK_COUNT)
+			return dev_err_probe(dev, -EINVAL,
+					     "HVLED index exceeds maximum 1: %d\n",
+					     led_strings[i]);
+
+		output_cfg_val |= ctrlbank << led_strings[i];
+		output_cfg_mask |= BIT(led_strings[i]);
+	}
+
+	if (num_leds) {
+		ret = regmap_update_bits(bl->regmap, LM3533_REG_OUTPUT_CONF1,
+					 output_cfg_mask, output_cfg_val);
+		if (ret)
+			return ret;
+	}
+
 	ret = lm3533_ctrlbank_set_max_current(&bl->cb, bl->max_current);
 	if (ret)
 		return ret;
-- 
2.53.0

