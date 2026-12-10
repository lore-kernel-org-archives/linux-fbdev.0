Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944874;
	b=t8fEGtBKh/tnn0trB10siW4EXdGe33Hwx854rn6W3DRf6axVwJMqWGwHrRsZ04vw7JPW
	 ZwkjRsM6q2Zbef2RbDTKwIUNZFSmsVGBF6WsQYzsyaD6RcAyKFGJ6sEwOaObzybwpL1k4
	 oc3sodpJFWXXDHrVnWUg62KtL7lHOd02WAuDr3NPOYLx2Tp27FKNdRRTED2lzHitz3vSW
	 z/ZUPTY4D04pk/i+giRHYDaboR7qTFhXKfThUh//rgOSqieQ0fcMb10+tw6Aq6tehJPPF
	 ZieGapmxCxZtRaQ7P76puQUXdWbRZXhJb37hIeW6a7dtOIaioEGgdmpXcayAxwMZSZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=hzPu6z5eJz5pD9c6zWYyTd5c5UF5lOZIuVSXmTtUkcI=;
	b=lMAAwylGDUXy002qvbn9/PJVX8d49IsD/XKCeyypaig9rQxtGMsT3HX1V2j1ftMuIjRu
	 fguLpazeVVESy43JmZiHBDIFaI91nc0kR8qrOjUOZ6vAdDPqPrwNVbU3qqMZCFGLb8bzj
	 aEmAvDQywmlxjYnQEdvbc63SmZv9lDAj8XKi/wImTpCE/hL7wCtINa6L8+Ge8PNjc2Ev0
	 /FGSTP+b1CdYgUQBI5RHGb5ARq/Ad99kzujiOD5Bz0KTaYmpjc/UT0RMmoarUWNmryItX
	 JfgnO2cKBXfbQj1GcdCuzt9jOQptxZlasjUNAdADq9544/TDrrIaVCb7oA9XRxvdwyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJIFdw6S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8360F606A325
	for <linux-fbdev@vger.kernel.org>; Thu, 10 Dec 2026 23:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJIFdw6S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 711C11F0092B;
	Thu, 10 Dec 2026 23:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944874;
	bh=hzPu6z5eJz5pD9c6zWYyTd5c5UF5lOZIuVSXmTtUkcI=;
	h=From:To:Cc:Subject:Date;
	b=SJIFdw6SE6FWSn5k1fCX0cvWgT7tYJgytKM/xaobTfOaeE+/ypzZhIDvL7EcStyE2
	 aglrnSSQBFc7FnQApnCReD9dQ6KOJ32gJOkbGkmMeLbX46JtqUhy2doH6p74vNRHiq
	 ZfdsuKZ9UmJSb8hCJ3674MHEWrIe1xs4hL7Ji7txBkHnQK9beKMhEPDrtzopqQ7fYu
	 NcRlrSLOSE9J+KrxYoP5N9uyHU8acJzDbDhBSjngy+MUSr6eTD0zdLb43n4wbFQGl6
	 8G3ROxibUnQz9ZmS5JLMItOUHwdXo6svNbNd1nZg3nMlCENChvt6WrzQhmjrAfdCfV
	 E6/9DEcMpQkXg==
From: Thorsten Blum <blum@kernel.org>
To: Lee Jones <lee@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Helge Deller <deller@gmx.de>,
	Pavel Machek <pavel@suse.cz>,
	Andrew Morton <akpm@linux-foundation.org>,
	Richard Purdie <rpurdie@linux.intel.com>
Cc: Daniel Dadap <ddadap@nvidia.com>,
	Thorsten Blum <blum@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org
Subject: [PATCH] backlight: Reject negative max_brightness in backlight_device_register()
Date: Fri, 11 Dec 2026 00:20:22 +0100
Message-ID: <20261210232022.88014-2-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2513; i=blum@kernel.org; h=from:subject; bh=xwPeVc+dXj0WmXMBz2kOKkr5QaYWRrhmSu38wSRsQpY=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNnSxtukT78Vll4lP1Gy127+As1JD5jiWJxf8Cn6RLQuC LE411PTUcrCIMbFICumyPJg1o8ZvqU1lZtMInbCzGFlAhnCwMUpABM5z8/IsF1nm/fh9Sr6T5ld L3+I2XFu6o32bVnbPusdsTi8tmHZYj5Ghv/qh/uma9lOuD9Juur2gh9KF8+JfNRUvxjiXnJJ+J/ /Qz4A
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

backlight_device_set_brightness() compares an unsigned long brightness
against the signed max_brightness. A negative max_brightness value would
be converted to a large unsigned value, allowing invalid brightness
values to pass the range check.

Reject negative max_brightness values in backlight_device_register()
before allocating the backlight device and log the invalid value. Also
document that the value must be non-negative.

Fixes: 9a2c61a921a8 ("backlight: Catch invalid input in sysfs attributes")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 drivers/video/backlight/backlight.c | 9 ++++++++-
 include/linux/backlight.h           | 6 +++---
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/video/backlight/backlight.c b/drivers/video/backlight/backlight.c
index fc9bb303e8c5..db3a4a0ce119 100644
--- a/drivers/video/backlight/backlight.c
+++ b/drivers/video/backlight/backlight.c
@@ -371,6 +371,12 @@ struct backlight_device *backlight_device_register(const char *name,
 
 	pr_debug("backlight_device_register: name=%s\n", name);
 
+	if (props && props->max_brightness < 0) {
+		dev_err(parent, "%s: invalid negative max_brightness: %d\n",
+			name, props->max_brightness);
+		return ERR_PTR(-EINVAL);
+	}
+
 	new_bd = kzalloc_obj(struct backlight_device);
 	if (!new_bd)
 		return ERR_PTR(-ENOMEM);
@@ -522,7 +528,8 @@ static int devm_backlight_device_match(struct device *dev, void *res,
  *
  * RETURNS:
  *
- * struct backlight on success, or an ERR_PTR on error
+ * A backlight device on success, or an ERR_PTR on error.
+ * Returns ERR_PTR(-EINVAL) if @props has a negative max_brightness.
  */
 struct backlight_device *devm_backlight_device_register(struct device *dev,
 	const char *name, struct device *parent, void *devdata,
diff --git a/include/linux/backlight.h b/include/linux/backlight.h
index f29a9ef1052e..1e5b89a7d360 100644
--- a/include/linux/backlight.h
+++ b/include/linux/backlight.h
@@ -176,9 +176,9 @@ struct backlight_properties {
 	/**
 	 * @max_brightness: The maximum brightness value.
 	 *
-	 * This value must be set in the backlight_properties passed to
-	 * devm_backlight_device_register() and shall not be modified by the
-	 * driver after registration.
+	 * This value must be non-negative and must be set in the
+	 * backlight_properties passed to devm_backlight_device_register().
+	 * It shall not be modified by the driver after registration.
 	 */
 	int max_brightness;
 
