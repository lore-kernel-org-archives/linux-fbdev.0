Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431899;
	b=xS1dvcejtxXFNpu2CdAuLNFjTKkW3ZPq6yaoIUjrwTpJVMnVVdcU3NMxy9E/gXnCI+GH
	 ArfEazNSyeUrZ6b0f+ERpUYoOv3dcVf/xHQLcUvzjs/UmyndJ2CSm8+7VeTW7e/hb09Ga
	 zX/LcLgmOiG+pe0XuTGyASiDzuq8vYv/CxsmhdKFNHWxLQobIHUoZXfwezX4rV4HmPaig
	 iQjSuwt3qr04lOwsKrLvRVoGS0mBQ7U/O0/9dA4h0QLIC1PxmOnJhT+qEUoA2BUSgneRX
	 kofXSu0i3UQiItHln34JFXigIxyr0vzzbhPrf70cc1MscmZhZRhJ5QS9m+gqyybAC/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MGwwbOT7YTrh6MJNaWOzVU8UCnkZNq6P3AHqrzXOneY=;
	b=hlAjGCygc2fVcamRYvwQiJlz5VOyDwzz6I8OAWlTpYgmQbMgr6R6l32pkhqW9AieOGtM
	 2utWRcWDCnJK04U2loYO7gr0B8CeRejXba//XvqAdP1nFa7mPPHZDdtHP3QAcXuznmmg2
	 nByPUnkDjAN4Dvb0cIXntPtgVxtBrcQTWP3WHQJO4amjuzM/YEqHrgF6hpkvZa6967Sj7
	 aaI35x8GOs8mkgl6e3WrC+DxrGTsLk+Q+bQkhgyehuei4GRcCow6adPY6DoAYVfUxSzfv
	 jONy2RCSEh3yxclHpyxJrW8XQFZn/BDC56aBGzWc2yfYdkfOiOovLpXCjZzU5mnkNUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G/mAHPEK";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB4C606A336
	for <linux-fbdev@vger.kernel.org>; Sat,  5 Dec 2026 00:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB4C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G/mAHPEK
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3edaso986517f8f.1
        for <linux-fbdev@vger.kernel.org>; Fri, 04 Dec 2026 16:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431898; x=1797036698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MGwwbOT7YTrh6MJNaWOzVU8UCnkZNq6P3AHqrzXOneY=;
        b=G/mAHPEKQGdG/vueNeNlzqDgbJr5K6RuPLWl4akMXkWcfXK7lqJkl6wYQgQLJjzahS
         72Va6yDC3dQ7bot5lwiIqjL4t43L+hYhX049pTLN5GX6VcSupriuDa7Q2BOUOjGka40l
         xNhquIbAPmW6k1YvHLrd1vkij3CDXOH38oGtimIXVUZGg0aB4XvIQebeYrdojmBplVE7
         HaTRjEdcqswySsPRIcrMQAktETBcmepqYC1hqnoV0bSlzQir+eIlAI/eY8fOwWHqanzp
         8lEJMX39hqmrSlpbSgzLcZnA5zId/VMLI0zPGTrycbw8zcau0xyW+PFD7Ca2OaA4wo+e
         uJjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431898; x=1797036698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MGwwbOT7YTrh6MJNaWOzVU8UCnkZNq6P3AHqrzXOneY=;
        b=xnaDNb/1e+JT9cFn0k81ONH9Lu+a0hynm1CQZzTwySSjLG8OZi6JMzD0AGOlnGVlvY
         V7AKpmM8o9kDhykAH8wKTWzo9m+6yeTas6/WqT1bpwKn5pCXp6nG/xpsLzI70GoocyQU
         nuDyrGTqb0CjWI9y0kiGj3xNrY7gS6KrpKLflYHtGhoxtNYqsbUh+SgxxB3o8I3w4AnP
         EkBRpMgyl6/oN5G2eUW0eTnuF2O0KUS8FkroO4quifEdvJjnmFPBOv9CF6jvI99zTZyl
         zyx8RuK2JqGInyuMV7ao16nS4hzhq++idIfw/U4Vp+6Otw/TAtZZ4/ui2ZvdZ0o1lWeE
         RAWA==
X-Forwarded-Encrypted: i=1; AL+hErH6i9Q3hhuUUXUxO2hjXBdeeEsGaLKc45lB1HOjVF8bjR7HxwjUs0VXvRUSTTOGbqgOyHneM8THq+PoGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFvOF8d5wbULxGQIPdJzj6Sxsv5acHT4aTLAneqqvMbRJ2fhPMQ
	OtA0yBK8e0PfEIwRRttTVbjH1T+3pNpVmJmM/K2LTSaCNPRWx3nxQ6T+
X-Gm-Gg: AZFdTZdnvGzln60f1/iydAWoVt4/DeLuew5L18ET6q1cFyjCMZM/Y2iZuTiLR52BmaI
	a5UWlKUXu5+6wMzUDLuW8AtPk5oI8GsZL9NYSAd6+Xhgq4uIiNglPahODOBMPp1xIkoG+Ykxo4m
	s862tZWJUZFPWWDManoN115moy6RlJaXUheMwiFm7HVAvC8UnXJ62WTaiCU0cSrHgWOAsU7T8sr
	JHE7uoNK1PCrC5mNvHtGwcqOi23m1ZHXdlIEn+pe7gD8z5YYDku2YuZL1+mc9j/LwYOcCOv/ZLb
	6T/2X5pvWAXBWB6v15lzlh4Tm2DpLrjgwfbCNu1Yirv0p29BomXdFyNOCuojN0d8gFjLfnfy9h5
	Z9z4LfbNbjEiaYbnPkrk+JVjxgw4c4S2CLR5dEziPulIN+GxhMIeLyYIh8+zpZEhbLsRqppMeXe
	LAoAvGv47F4F6XyZOhUiPcrkTMIDbOycDfT+J24FlgcKvf62MZZmCndw7u4wVX6yYNhb5Fwdd2S
	6Aq1lqJxGY58E7jW10oCBWu7Mn0fGEh9D791+lK50rMXKOpxZnXWfBv+F+ch3Ib1NFE5M9bmVD1
	KU0++w4dbh2HJLBGWIjAjQSOG8HnEONlikJVHq3sgLIAc8SQsyNnC0/3DglOoUITC76UM/Iha24
	gxpzzRPW78yy5Lx7v2CVbkrr2SfjB3LjGFIAh/RdA8m7bL+Cngtbm15Yo0ToxUl0wCWSrCYZeXt
	nKsYA=
X-Received: by 2002:a05:6000:144f:b0:492:aff5:da4d with SMTP id ffacd0b85a97d-4cf48b3d190mr15042937f8f.7.1796431897698;
        Fri, 04 Dec 2026 16:51:37 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:37 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 4/6] backlight: aw99706: Introduce per-chip data
Date: Sat,  5 Dec 2026 01:51:16 +0100
Message-ID: <20261205005118.884885-5-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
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

Move the chip specific details (register map, DT properties, chip ID,
brightness and enable register layout, maximum brightness) into a chip
data structure selected by the match tables. This prepares the driver
to support other Awinic backlight controllers with a different register
layout.

Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 drivers/video/backlight/aw99706.c | 205 ++++++++++++++++++++----------
 1 file changed, 140 insertions(+), 65 deletions(-)

diff --git a/drivers/video/backlight/aw99706.c b/drivers/video/backlight/aw99706.c
index c6b0d0122ad6..db12ee1c979d 100644
--- a/drivers/video/backlight/aw99706.c
+++ b/drivers/video/backlight/aw99706.c
@@ -10,7 +10,6 @@
  */
 
 #include <linux/backlight.h>
-#include <linux/bitfield.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
 #include <linux/i2c.h>
@@ -36,10 +35,8 @@
 
 #define AW99706_CFG3_REG			0x03
 #define AW99706_CFG4_REG			0x04
-#define AW99706_BRT_MSB_MASK			GENMASK(3, 0)
 
 #define AW99706_CFG5_REG			0x05
-#define AW99706_BRT_LSB_MASK			GENMASK(7, 0)
 
 #define AW99706_CFG6_REG			0x06
 #define AW99706_RAMP_CTL_MASK			GENMASK(7, 6)
@@ -83,6 +80,9 @@ struct aw99706_dt_prop {
 	int (*lookup)(const struct aw99706_dt_prop *prop, u32 dt_val, u8 *val);
 	const u32 * const lookup_tbl;
 	u8 tbl_size;
+	u32 min;
+	u32 max;
+	u32 step;
 	u8 reg;
 	u8 mask;
 	u32 def_val;
@@ -109,56 +109,63 @@ static int aw99706_dt_property_lookup(const struct aw99706_dt_prop *prop,
 	return i == prop->tbl_size ? -EINVAL : 0;
 }
 
-#define MIN_ILED_MAX	5000
-#define MAX_ILED_MAX	50000
-#define STEP_ILED_MAX	500
-
-static int
-aw99706_dt_property_iled_max_convert(const struct aw99706_dt_prop *prop,
+static int aw99706_dt_property_range(const struct aw99706_dt_prop *prop,
 				     u32 dt_val, u8 *val)
 {
-	if (dt_val > MAX_ILED_MAX || dt_val < MIN_ILED_MAX)
+	if (dt_val > prop->max || dt_val < prop->min)
 		return -EINVAL;
 
-	if ((dt_val - MIN_ILED_MAX) % STEP_ILED_MAX)
+	if ((dt_val - prop->min) % prop->step)
 		return -EINVAL;
 
-	*val = (dt_val - MIN_ILED_MAX) / STEP_ILED_MAX;
+	*val = (dt_val - prop->min) / prop->step;
 
 	return 0;
 }
 
 static const struct aw99706_dt_prop aw99706_dt_props[] = {
 	{
-		"awinic,dim-mode", aw99706_dt_property_lookup,
-		NULL, 0,
-		AW99706_CFG0_REG, AW99706_DIM_MODE_MASK, 1,
+		.name = "awinic,dim-mode",
+		.lookup = aw99706_dt_property_lookup,
+		.reg = AW99706_CFG0_REG, .mask = AW99706_DIM_MODE_MASK,
+		.def_val = 1,
 	},
 	{
-		"awinic,sw-freq-hz", aw99706_dt_property_lookup,
-		aw99706_sw_freq_tbl, ARRAY_SIZE(aw99706_sw_freq_tbl),
-		AW99706_CFG1_REG, AW99706_SW_FREQ_MASK, 750000,
+		.name = "awinic,sw-freq-hz",
+		.lookup = aw99706_dt_property_lookup,
+		.lookup_tbl = aw99706_sw_freq_tbl,
+		.tbl_size = ARRAY_SIZE(aw99706_sw_freq_tbl),
+		.reg = AW99706_CFG1_REG, .mask = AW99706_SW_FREQ_MASK,
+		.def_val = 750000,
 	},
 	{
-		"awinic,sw-ilmt-microamp", aw99706_dt_property_lookup,
-		aw99706_sw_ilmt_tbl, ARRAY_SIZE(aw99706_sw_ilmt_tbl),
-		AW99706_CFG1_REG, AW99706_SW_ILMT_MASK, 3000000,
+		.name = "awinic,sw-ilmt-microamp",
+		.lookup = aw99706_dt_property_lookup,
+		.lookup_tbl = aw99706_sw_ilmt_tbl,
+		.tbl_size = ARRAY_SIZE(aw99706_sw_ilmt_tbl),
+		.reg = AW99706_CFG1_REG, .mask = AW99706_SW_ILMT_MASK,
+		.def_val = 3000000,
 	},
 	{
-		"awinic,iled-max-microamp", aw99706_dt_property_iled_max_convert,
-		NULL, 0,
-		AW99706_CFG2_REG, AW99706_ILED_MAX_MASK, 20000,
-
+		.name = "awinic,iled-max-microamp",
+		.lookup = aw99706_dt_property_range,
+		.min = 5000, .max = 50000, .step = 500,
+		.reg = AW99706_CFG2_REG, .mask = AW99706_ILED_MAX_MASK,
+		.def_val = 20000,
 	},
 	{
-		"awinic,uvlo-thres-microvolt", aw99706_dt_property_lookup,
-		aw99706_ulvo_thres_tbl, ARRAY_SIZE(aw99706_ulvo_thres_tbl),
-		AW99706_CFG2_REG, AW99706_UVLOSEL_MASK, 2200000,
+		.name = "awinic,uvlo-thres-microvolt",
+		.lookup = aw99706_dt_property_lookup,
+		.lookup_tbl = aw99706_ulvo_thres_tbl,
+		.tbl_size = ARRAY_SIZE(aw99706_ulvo_thres_tbl),
+		.reg = AW99706_CFG2_REG, .mask = AW99706_UVLOSEL_MASK,
+		.def_val = 2200000,
 	},
 	{
-		"awinic,ramp-ctl", aw99706_dt_property_lookup,
-		NULL, 0,
-		AW99706_CFG6_REG, AW99706_RAMP_CTL_MASK, 2,
+		.name = "awinic,ramp-ctl",
+		.lookup = aw99706_dt_property_lookup,
+		.reg = AW99706_CFG6_REG, .mask = AW99706_RAMP_CTL_MASK,
+		.def_val = 2,
 	}
 };
 
@@ -168,13 +175,34 @@ struct reg_init_data {
 	u8 val;
 };
 
+#define AW99706_MAX_INIT_REGS	8
+
+struct aw99706_chip_data {
+	const char *bl_name;
+	const struct regmap_config *regmap_config;
+	const struct aw99706_dt_prop *dt_props;
+	u8 num_dt_props;
+	u8 id_reg;
+	u8 id;
+	u32 max_brightness;
+	u8 brt_msb_reg;
+	u8 brt_lsb_reg;
+	u8 brt_lsb_bits;
+	bool brt_lsb_first;
+	u8 en_reg;
+	u8 en_mask;
+	u8 en_val;
+};
+
 struct aw99706_device {
 	struct i2c_client *client;
 	struct device *dev;
+	const struct aw99706_chip_data *chip;
 	struct regmap *regmap;
 	struct backlight_device *bl_dev;
 	struct gpio_desc *hwen_gpio;
-	struct reg_init_data init_tbl[ARRAY_SIZE(aw99706_dt_props)];
+	struct reg_init_data init_tbl[AW99706_MAX_INIT_REGS];
+	unsigned int num_init;
 	bool bl_enable;
 };
 
@@ -239,16 +267,29 @@ static inline int aw99706_i2c_update_bits(struct aw99706_device *aw, u8 reg,
 	return regmap_update_bits(aw->regmap, reg, mask, val);
 }
 
+static void aw99706_add_init(struct aw99706_device *aw, u8 reg, u8 mask,
+			     u8 val)
+{
+	if (WARN_ON(aw->num_init >= ARRAY_SIZE(aw->init_tbl)))
+		return;
+
+	aw->init_tbl[aw->num_init].reg = reg;
+	aw->init_tbl[aw->num_init].mask = mask;
+	aw->init_tbl[aw->num_init].val = val;
+	aw->num_init++;
+}
+
 static void aw99706_dt_parse(struct aw99706_device *aw,
 			     struct backlight_properties *bl_props)
 {
+	const struct aw99706_chip_data *chip = aw->chip;
 	const struct aw99706_dt_prop *prop;
-	u32 dt_val;
+	u32 dt_val, max_brt, brt;
 	int ret, i;
 	u8 val;
 
-	for (i = 0; i < ARRAY_SIZE(aw99706_dt_props); i++) {
-		prop = &aw99706_dt_props[i];
+	for (i = 0; i < chip->num_dt_props; i++) {
+		prop = &chip->dt_props[i];
 		ret = device_property_read_u32(aw->dev, prop->name, &dt_val);
 		if (ret < 0)
 			dt_val = prop->def_val;
@@ -260,23 +301,23 @@ static void aw99706_dt_parse(struct aw99706_device *aw,
 			prop->lookup(prop, prop->def_val, &val);
 		}
 
-		aw->init_tbl[i].reg = prop->reg;
-		aw->init_tbl[i].mask = prop->mask;
-		aw->init_tbl[i].val = val << __ffs(prop->mask);
+		aw99706_add_init(aw, prop->reg, prop->mask,
+				 val << __ffs(prop->mask));
 	}
 
-	bl_props->brightness = AW99706_MAX_BRT_LVL >> 1;
-	bl_props->max_brightness = AW99706_MAX_BRT_LVL;
-	device_property_read_u32(aw->dev, "default-brightness",
-				 &bl_props->brightness);
-	device_property_read_u32(aw->dev, "max-brightness",
-				 &bl_props->max_brightness);
+	brt = chip->max_brightness >> 1;
+	max_brt = chip->max_brightness;
+	device_property_read_u32(aw->dev, "default-brightness", &brt);
+	device_property_read_u32(aw->dev, "max-brightness", &max_brt);
+
+	if (max_brt > chip->max_brightness)
+		max_brt = chip->max_brightness;
 
-	if (bl_props->max_brightness > AW99706_MAX_BRT_LVL)
-		bl_props->max_brightness = AW99706_MAX_BRT_LVL;
+	if (brt > max_brt)
+		brt = max_brt;
 
-	if (bl_props->brightness > bl_props->max_brightness)
-		bl_props->brightness = bl_props->max_brightness;
+	bl_props->brightness = brt;
+	bl_props->max_brightness = max_brt;
 }
 
 static int aw99706_hw_init(struct aw99706_device *aw)
@@ -285,7 +326,7 @@ static int aw99706_hw_init(struct aw99706_device *aw)
 
 	gpiod_set_value_cansleep(aw->hwen_gpio, 1);
 
-	for (i = 0; i < ARRAY_SIZE(aw->init_tbl); i++) {
+	for (i = 0; i < aw->num_init; i++) {
 		ret = aw99706_i2c_update_bits(aw, aw->init_tbl[i].reg,
 					      aw->init_tbl[i].mask,
 					      aw->init_tbl[i].val);
@@ -300,30 +341,45 @@ static int aw99706_hw_init(struct aw99706_device *aw)
 
 static int aw99706_bl_enable(struct aw99706_device *aw, bool en)
 {
+	const struct aw99706_chip_data *chip = aw->chip;
 	int ret;
-	u8 val;
 
-	val = FIELD_PREP(AW99706_BACKLIGHT_EN_MASK, en);
-	ret = aw99706_i2c_update_bits(aw, AW99706_CFGD_REG,
-				      AW99706_BACKLIGHT_EN_MASK, val);
+	ret = aw99706_i2c_update_bits(aw, chip->en_reg, chip->en_mask,
+				      en ? chip->en_val : 0);
 	if (ret)
 		dev_err(aw->dev, "Failed to enable backlight!\n");
 
 	return ret;
 }
 
-static int aw99706_update_brightness(struct aw99706_device *aw, u32 brt_lvl)
+static int aw99706_write_brightness(struct aw99706_device *aw, u32 brt_lvl)
 {
-	bool bl_enable_now = !!brt_lvl;
+	const struct aw99706_chip_data *chip = aw->chip;
+	u8 lsb = brt_lvl & GENMASK(chip->brt_lsb_bits - 1, 0);
+	u8 msb = brt_lvl >> chip->brt_lsb_bits;
 	int ret;
 
-	ret = aw99706_i2c_write(aw, AW99706_CFG4_REG,
-				(brt_lvl >> 8) & AW99706_BRT_MSB_MASK);
+	if (chip->brt_lsb_first) {
+		ret = aw99706_i2c_write(aw, chip->brt_lsb_reg, lsb);
+		if (ret < 0)
+			return ret;
+
+		return aw99706_i2c_write(aw, chip->brt_msb_reg, msb);
+	}
+
+	ret = aw99706_i2c_write(aw, chip->brt_msb_reg, msb);
 	if (ret < 0)
 		return ret;
 
-	ret = aw99706_i2c_write(aw, AW99706_CFG5_REG,
-				brt_lvl & AW99706_BRT_LSB_MASK);
+	return aw99706_i2c_write(aw, chip->brt_lsb_reg, lsb);
+}
+
+static int aw99706_update_brightness(struct aw99706_device *aw, u32 brt_lvl)
+{
+	bool bl_enable_now = !!brt_lvl;
+	int ret;
+
+	ret = aw99706_write_brightness(aw, brt_lvl);
 	if (ret < 0)
 		return ret;
 
@@ -361,7 +417,7 @@ static int aw99706_chip_id_read(struct aw99706_device *aw)
 	int ret;
 	unsigned int val;
 
-	ret = aw99706_i2c_read(aw, AW99706_CHIPID_REG, &val);
+	ret = aw99706_i2c_read(aw, aw->chip->id_reg, &val);
 	if (ret < 0)
 		return ret;
 
@@ -382,9 +438,12 @@ static int aw99706_probe(struct i2c_client *client)
 
 	aw->client = client;
 	aw->dev = dev;
+	aw->chip = i2c_get_match_data(client);
+	if (!aw->chip)
+		return -ENODEV;
 	i2c_set_clientdata(client, aw);
 
-	aw->regmap = devm_regmap_init_i2c(client, &aw99706_regmap_config);
+	aw->regmap = devm_regmap_init_i2c(client, aw->chip->regmap_config);
 	if (IS_ERR(aw->regmap))
 		return dev_err_probe(dev, PTR_ERR(aw->regmap),
 				     "Failed to init regmap\n");
@@ -399,7 +458,7 @@ static int aw99706_probe(struct i2c_client *client)
 	gpiod_set_value_cansleep(aw->hwen_gpio, 1);
 
 	ret = aw99706_chip_id_read(aw);
-	if (ret != AW99706_ID) {
+	if (ret != aw->chip->id) {
 		ret = dev_err_probe(dev, -ENODEV, "Unknown chip id 0x%02x\n",
 				    ret);
 		goto err_power_off;
@@ -414,7 +473,7 @@ static int aw99706_probe(struct i2c_client *client)
 	props.type = BACKLIGHT_RAW;
 	props.scale = BACKLIGHT_SCALE_LINEAR;
 
-	bl_dev = devm_backlight_device_register(dev, "aw99706-backlight", dev,
+	bl_dev = devm_backlight_device_register(dev, aw->chip->bl_name, dev,
 						aw, &aw99706_bl_ops, &props);
 	if (IS_ERR(bl_dev)) {
 		ret = dev_err_probe(dev, PTR_ERR(bl_dev),
@@ -458,14 +517,30 @@ static int aw99706_resume(struct device *dev)
 
 static DEFINE_SIMPLE_DEV_PM_OPS(aw99706_pm_ops, aw99706_suspend, aw99706_resume);
 
+static const struct aw99706_chip_data aw99706_chip = {
+	.bl_name = "aw99706-backlight",
+	.regmap_config = &aw99706_regmap_config,
+	.dt_props = aw99706_dt_props,
+	.num_dt_props = ARRAY_SIZE(aw99706_dt_props),
+	.id_reg = AW99706_CHIPID_REG,
+	.id = AW99706_ID,
+	.max_brightness = AW99706_MAX_BRT_LVL,
+	.brt_msb_reg = AW99706_CFG4_REG,
+	.brt_lsb_reg = AW99706_CFG5_REG,
+	.brt_lsb_bits = 8,
+	.en_reg = AW99706_CFGD_REG,
+	.en_mask = AW99706_BACKLIGHT_EN_MASK,
+	.en_val = AW99706_BACKLIGHT_EN_MASK,
+};
+
 static const struct i2c_device_id aw99706_ids[] = {
-	{ .name = "aw99706" },
+	{ .name = "aw99706", .driver_data = (kernel_ulong_t)&aw99706_chip },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, aw99706_ids);
 
 static const struct of_device_id aw99706_match_table[] = {
-	{ .compatible = "awinic,aw99706", },
+	{ .compatible = "awinic,aw99706", .data = &aw99706_chip },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, aw99706_match_table);
-- 
2.55.0

