Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261057;
	b=CWoEXHeizrPpTRlKIl3fbag9qf6yXJlXjaXTUYXwPs3V3S9xWVPoQ8H4MG0nuFbsVyMw
	 fNycneeUvn60bPOT7/PseJsm0P6pjWixKKHyzM05eev5k6LzBaFW6NhoRgnqxhf84GJgD
	 lyBopGeiTl4WxsiDVvD9W8pVf49bPmSetd/3ob4rclQbtZBPw5hjmfAjhjBs+7N4pEw3J
	 XeitoeyEhJw3ex9Ir2wg/i0dfT5aT/Fp65vMoVVt4wm+LCm/L5o7WtDA26wljStzOLkJ/
	 TflEXLb2usBfHm4ZUtunkTiPwntVVPBztCyyGKEUb6Ojg2TvxI9CKYU/8O15+w0Iv4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gMPzYOwlFYRXesDMhC8wRwkqZ521Fmk7nQALxLoQ/9o=;
	b=wBzTj4gla/KOud6XJ97Z0SRTvM5+4X/aWfP2VrvjFuj63vGfAy0ShLBxL6tZ+PWqJv6v
	 cgghN4hEIQnwGq2In+vt3s0pYqgUvB+HusHZPuUlkQq3rxookud0pXymdQ24vD0Ewr5Lb
	 /yBNvGJCcV4kKa3jDJ3j4vlP3sJVsYOtmgdigFVhhl/TsSsMSXR5VlTEbPSZDf5aiVHLc
	 rYiuXTT1NUwh4515OfgPVSBhcZAo01+ln9vANxFl7M3Tnbme5JqEL8ZAuiVFobX/qPsKi
	 CJNdBt98b+ZcIJ/d7Fxi+hiAbrf67nB3rNqmyPbkF0BXTBCHa//YNq9tRGQ/evqFazg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OBE7PXP;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9157606A33E
	for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 15:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9157606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OBE7PXP
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c52640e8b95so642176766b.1
        for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 07:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261055; x=1797865855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gMPzYOwlFYRXesDMhC8wRwkqZ521Fmk7nQALxLoQ/9o=;
        b=0OBE7PXPZRc9GMKNqTvwTJpLkB27LOlUjfvHwaJOIP+tVkap1OzR5FzLjDkstehGZb
         z4KxYkFmcTQUy6BDsnYvzE4zUABt7b2ehCZxVixTNYyNe6gcedSWGJ66qPn5axjYKgg4
         JLr/0liUijurjX6Wo/FqVHFVD22JdfVz6RQ064jkq+yFAZvliP6b+5GUpYrGPpRKRTSA
         nDvEwIMQfURBnU7nXLiAmSahavRLKeWmRqUeAs+aj+6g8iqGV7nVvJRF5R9cHtrbZMm5
         Nq/YEvLR5IV00OXMZHwaZY4jslNMg/E3CxICsP3oCngyJBNgh6Ion+X//LBQSf9L/zUa
         H2qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261055; x=1797865855;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gMPzYOwlFYRXesDMhC8wRwkqZ521Fmk7nQALxLoQ/9o=;
        b=OE8r2Oq4tbTE6WiNFsnwcsbAp0aCKHQDqoonNUse3MOqgVXlfbRnxFFej1yQbhTOTc
         hezwSleXR4qYUfJWJEHCat5WhaJ04kTuDxibwWbHPuqKbZiBI2zZzRT87vuFZymkunCt
         lrdf+0dmdtnVV7Eu/t6sOn2uUA4/MCkl2oygqnUbZE8Np9YCg2N//TA83UAqX64BNslE
         JwRWrD3XIh4IY5P5zzBumXse0P/2QKlq6k2XeCcWlPIQxroXl/6n4eqhBFovjgXnI3IB
         i9cZ9H5cLYzGTR5w7w5qhalGi6QUEsml5ojz2h9+KjADw2tt561Hz8gLTFWwWvkcfz+t
         oAEg==
X-Forwarded-Encrypted: i=1; AL+hErHVL0jIq6ip7wJ2jmquIsaHKdheYDNbVYvPbjP/CWaboWZcOAxhkmJMGTpYaCALcPdugb9QbOfip5Ly7w==@vger.kernel.org
X-Gm-Message-State: AB4q+uE62d3XfCprpjgbz6yzJkpvSRfIiUGvA4FJoBXPQY4zOQ0RAsJm
	XcBpIc7MUkIJ4ImoQ2l53P9/LaoBCaKPoFJCvsA7sc2qzI+7y/h7iMv6
X-Gm-Gg: AZFdTZcSpG5petwmHt+shi6wCnRsckKxGFtjegmVDnfdKKGINLyXuRJIdRdtu+Rhyj4
	7faT1zBmiDKlgrxJJUQRGYgXx5LDDkIT/ojNrnIMOpepPKSpl9P2X7q7BGI6au8h6i8LOY9IFjE
	0I2ADgmVGWyL/vF3naT5DI2/2oj4vvXlogfvH40yvbvw0DqKmtS5IOV+mVuAYONYV45teY5wV1q
	9oZyXAfgGasgXAImRGcWp4HQRYHOSYeKL8WFRD0iZSYkOD7Lhm6/I6KTSo0EvMFDrhCcUB/t+tD
	x0c/Z96OV1LVz6nUmjZ/avkJt9nrs6y6wsFqUCIYTfOPPptzL7PTEw6Cj+IGPitlU8f3z7HrOH8
	OI+2TJBheZV7F5QrkrwkDnMWmwzFEQy8QCAyspWgQZu1CDoggpetAyoVwagP/HpgmOzl9+qeFSk
	OxSuOnSWTCXKzTuc/HE8GeS1JrbgST1Krq+8bn4IW4GOxeUbcgOSbEYZLzkMeH8dPYBA6rGP67m
	8O+jJEUotAtofrdQc62FlCckJ79ryh+MXdKKYKOxer6OmbwnaMPTeRmuIWClD2a5/xxIjQPB1pv
	0BWlQBynsnZVq02pzstxjTQNWzP7HCefAkvvYlwEFtYDq3OWnX3i5xAgHF4/b96TNE/Xp25/hfu
	IdSoVcf12IQ==
X-Received: by 2002:a17:906:c113:b0:c55:8349:bceb with SMTP id a640c23a62f3a-c55f38649cbmr460085066b.12.1797261054434;
        Mon, 14 Dec 2026 07:10:54 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b68c3sm190639066b.55.2026.12.14.07.10.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:10:53 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Helge Deller <deller@gmx.de>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5] video: backlight: lm3533: Support getting LED sources from DT
Date: Mon, 14 Dec 2026 17:10:34 +0200
Message-ID: <20261214151034.46226-1-clamor95@gmail.com>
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

Changes in v5:
- platform devices's dev passed to lm3533_bl_setup() for DT parsing
- adjusted format specifier for led_strings[i]
---
 drivers/video/backlight/lm3533_bl.c | 46 +++++++++++++++++++++++++++--
 1 file changed, 44 insertions(+), 2 deletions(-)

diff --git a/drivers/video/backlight/lm3533_bl.c b/drivers/video/backlight/lm3533_bl.c
index fd6e7f4f1f61c..022424e89edca 100644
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
@@ -233,9 +235,13 @@ static const struct attribute_group *lm3533_bl_attribute_groups[] = {
 	NULL,
 };
 
-static int lm3533_bl_setup(struct lm3533_bl *bl)
+static int lm3533_bl_setup(struct device *dev, struct lm3533_bl *bl)
 {
 	int ctrlbank = lm3533_bl_get_ctrlbank_id(bl);
+	u32 led_strings[LM3533_HVCTRLBANK_COUNT] = { };
+	u32 output_cfg_val = 0;
+	u32 output_cfg_mask = 0;
+	int num_leds;
 	int ret;
 
 	ret = regmap_assign_bits(bl->regmap, LM3533_REG_CTRLBANK_AB_BCONF,
@@ -243,6 +249,42 @@ static int lm3533_bl_setup(struct lm3533_bl *bl)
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
+					     "HVLED index exceeds maximum 1: %u\n",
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
@@ -320,7 +362,7 @@ static int lm3533_bl_probe(struct platform_device *pdev)
 
 	device_property_read_u32(&pdev->dev, "ti,pwm-config-mask", &bl->pwm);
 
-	ret = lm3533_bl_setup(bl);
+	ret = lm3533_bl_setup(&pdev->dev, bl);
 	if (ret)
 		return ret;
 
-- 
2.53.0

