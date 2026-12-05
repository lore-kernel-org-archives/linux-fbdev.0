Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431897;
	b=r3GdcLPAfGorByrs2pmB7lF72z9RItA1PguhJtxUl6SnacnuRjcScSM6zann7XVcKbCJ
	 Roz2q7AGuznLl8phqeFCXX9dNPE34vCkkHKZgdIPvKaCIf9HaoEbiXguNRGj8DODoaweC
	 OaMhky+nr3iV4z/RAjoe0Si0Uqpg+jzRzAPjzZoBiypObYlNgbcLnQHxTWN0Uh44Jz5Mm
	 htjdAW69teTHJqTCgPGxqzSuiLgiTsW/lC73BoHdn5OGBng+Z35kYceb8y/ucEAEIhkPu
	 KjdpuOSgw0z036oOzz7ajv7xqgnNBdbTfj6BMEb25iu+BvRwWMzsTt6nvEWHzLLqS1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9NxOPNTQIxvE2eMRd+LDzm7B5Kw7jG3bmhQ0dLcXWV8=;
	b=gVJyPaovSHumzm3o/yIArQFyN1Ds/svzQ0hV7Y3apWroLwcnaNjlSkpBUPi6oW7HjqNc
	 e49yXJT8hIp9GKZRPqjnSMkFTPpzw3YNpzQliX5HLt8m3YLXnaPm6W/QUsPjKAinX3y1R
	 tcgKKvEHwRMCYtz8REudoHEuf4sHb6pElO/zzeaZ7k7QeRaXUGkFsYkeAvgejujDQx02U
	 zzcDxsVd63LFB2WGXwEhLu8ALGhcc/5kHHA+AXLrkLffWOBbzNwmM0oVAaoKd8P2KlHyw
	 qkZGE0X9H3k8ZtmNSnnT3OQK6GCGXU9T63kBpdO8Q3/c7DQnMiDqt1rtb4I2BQkgAKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OCfU/EPd";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47261606A32D
	for <linux-fbdev@vger.kernel.org>; Sat,  5 Dec 2026 00:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47261606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCfU/EPd
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso14002125e9.3
        for <linux-fbdev@vger.kernel.org>; Fri, 04 Dec 2026 16:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431896; x=1797036696; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9NxOPNTQIxvE2eMRd+LDzm7B5Kw7jG3bmhQ0dLcXWV8=;
        b=OCfU/EPdxM2y6uxIApihO4dwIvWIkf14KciS+X3Dru57D385KLe3nxaj/zri+AxrgV
         TCfkpPhIt/iPqOpOO4UkCi54fEA0hXXz+xgoeK96+efXlmURXJysQ4OBObwfHZMcoMze
         WyHuF2OV52fiYhyclP/AwAwF9g+ihwkoP6OOhwOt84ed7duiOanIBl7mrz+ZnaT1kjw5
         ZBWl1ECKiuh8fOv9xeggiq6Sjn2FZtG5zVumPjWGQifBha+qKuXuUwCL7maIhM3JTiOn
         NFQ2qAiRy36t4sKRKxvyKWta1UnGhQQcko/a/w7IBCimy+tIiX92nitcUK8gPoUTd0na
         fxkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431896; x=1797036696;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9NxOPNTQIxvE2eMRd+LDzm7B5Kw7jG3bmhQ0dLcXWV8=;
        b=ahZADvwzsZ3W2JdbI2UUQKQyB7TPdmecRddtxWulYdN2P9yzoefEf5MGvRBn6Nu9lq
         6NrqfRc0TcZJ2IXNxPmODgcIao5/u11/odXaOfkoup9hJEOMnhy4k7ZEpMGCNoeWjTUT
         Up7E0HzDowKV1HXCVKmZ5MnZDELJ1geCIxMSoIE/ILcrsOFQn88ALj5sFQwAqVLXsFT+
         u/4JRMUobaoCF301/g00GjI6wHry7be4fNSxzg7HHbEiRMvSW0As/znvB4XXBt5FZ/qk
         uLnX5mr0WUcsc9mPj/YqXcTLG1TI/7yc+OmsUEICwIxPKf+2NrvhGR/3JgGaOkt367uC
         B/Fg==
X-Forwarded-Encrypted: i=1; AL+hErHJpofRgbZxHjuql7lNDROS+CBVnjCbNcfGKJREsmp4vw31He8eAgduG5frKi+2N6lvd+O+9ETeYmROUQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/I6l93gKQaJwWh8ce2qMwhcE4C5ySgkoOQdNyj+Cp5nxhLFP88
	Xea19bGrBzbJ0Zm0vpx5iGvOkURGnBHBtr4gXPIUeXXIWjYT6fARMf9T
X-Gm-Gg: AZFdTZcLgXZkJi2pxoXeU3/2nsNPrZvS1n3xo/USIUiFyZbtgZbpa13EJi/eVWCgKMV
	FiBTW0JcV8qwCtjB/rsfKA9/jQ8Sn0bsd9IDFExAu9/zNkMgfg4OGJGemQ+J4cQKdlJU/jHXf+5
	qX+z6oabibQ1WbkNjWfg788x4ufjH3KsNyfsTyTNDjHK7jWJ3X709fR0e22eB4+U/KtaISc2ygU
	BfsR5Hlcv109QqoGpB7Rt4V6WIhtc75qQOkWYbj+8BFXj0J/4XQw22QdAVRfv19YSF6hMcJm2n8
	QlWAnaPNgj8ukoRsyjBNphsSTGph7g/u475iaVUdVwxJaAeJFKLcfOFdJ0HzSY7VoBw+UbBYTkT
	TNWMgUKDR6pGILoxunIvHjSRV453gSuHJzd0mfixKRXcueOfpxFOQ9k6/n419UTY9D/dc8BEDGr
	1TE5Ryw7k4XF6Gbb/vnh4LdxP///ZzymkXQJiVMr2pHndHNuBQedNEOE0zWLquaTniuZmd0kBOJ
	nARVJBBOLhXhLRmi+l5ffmXDoD4dPbGGnPZv5RU/YWDV4OumkkrY+v2VRJ1dzOy1bF0zg4hHBsG
	LsTBJ+WKnLKoaENYpLRoNfR+yUyrgjuSNhXWHZkb7WAXqGrNP1Wd8kL3A9kRRTXgGx673TdDQHt
	7C3+8rp/kbpW/AbsrTMqSSoy0Yr4XWd1fRseWHw77RyXHYbqL0DNw1IDPkZv83gsAYyxfWRYO8/
	NcQ5o=
X-Received: by 2002:a05:600c:1da2:b0:4bb:8701:a2df with SMTP id 5b1f17b1804b1-4bbeb895a79mr69866565e9.17.1796431895485;
        Fri, 04 Dec 2026 16:51:35 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:34 -0800 (PST)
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
Subject: [PATCH v2 3/6] backlight: aw99706: Enable the chip before reading its ID
Date: Sat,  5 Dec 2026 01:51:15 +0100
Message-ID: <20261205005118.884885-4-lukapanio@gmail.com>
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

The chip ID is read before the HWEN GPIO is requested, so the check only
passes if the chip was already enabled, e.g. by the bootloader. Request
and assert HWEN first, and de-assert it again if probe fails afterwards
so the chip is not left powered.

Fixes: 147b38a5ad06 ("backlight: aw99706: Add support for Awinic AW99706 backlight")
Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 drivers/video/backlight/aw99706.c | 33 ++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/drivers/video/backlight/aw99706.c b/drivers/video/backlight/aw99706.c
index 43f82c83f91a..c6b0d0122ad6 100644
--- a/drivers/video/backlight/aw99706.c
+++ b/drivers/video/backlight/aw99706.c
@@ -389,11 +389,6 @@ static int aw99706_probe(struct i2c_client *client)
 		return dev_err_probe(dev, PTR_ERR(aw->regmap),
 				     "Failed to init regmap\n");
 
-	ret = aw99706_chip_id_read(aw);
-	if (ret != AW99706_ID)
-		return dev_err_probe(dev, -ENODEV,
-				     "Unknown chip id 0x%02x\n", ret);
-
 	aw99706_dt_parse(aw, &props);
 
 	aw->hwen_gpio = devm_gpiod_get(aw->dev, "enable", GPIOD_OUT_LOW);
@@ -401,23 +396,39 @@ static int aw99706_probe(struct i2c_client *client)
 		return dev_err_probe(dev, PTR_ERR(aw->hwen_gpio),
 				     "Failed to get enable gpio\n");
 
+	gpiod_set_value_cansleep(aw->hwen_gpio, 1);
+
+	ret = aw99706_chip_id_read(aw);
+	if (ret != AW99706_ID) {
+		ret = dev_err_probe(dev, -ENODEV, "Unknown chip id 0x%02x\n",
+				    ret);
+		goto err_power_off;
+	}
+
 	ret = aw99706_hw_init(aw);
-	if (ret < 0)
-		return dev_err_probe(dev, ret,
-				     "Failed to initialize the chip\n");
+	if (ret < 0) {
+		dev_err_probe(dev, ret, "Failed to initialize the chip\n");
+		goto err_power_off;
+	}
 
 	props.type = BACKLIGHT_RAW;
 	props.scale = BACKLIGHT_SCALE_LINEAR;
 
 	bl_dev = devm_backlight_device_register(dev, "aw99706-backlight", dev,
 						aw, &aw99706_bl_ops, &props);
-	if (IS_ERR(bl_dev))
-		return dev_err_probe(dev, PTR_ERR(bl_dev),
-				     "Failed to register backlight!\n");
+	if (IS_ERR(bl_dev)) {
+		ret = dev_err_probe(dev, PTR_ERR(bl_dev),
+				    "Failed to register backlight!\n");
+		goto err_power_off;
+	}
 
 	aw->bl_dev = bl_dev;
 
 	return 0;
+
+err_power_off:
+	gpiod_set_value_cansleep(aw->hwen_gpio, 0);
+	return ret;
 }
 
 static void aw99706_remove(struct i2c_client *client)
-- 
2.55.0

