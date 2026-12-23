Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052521;
	b=XNrNg3f3A2fwoAhiqEOBuZPvke1agXsbpNSa667hwjoG95XYFZ44m+Wvhpl2X5G2JCPt
	 AvqRsNSJMr2S/kw+OH+ShGUHxWYYxAI7fhW8Rd2gdDfamFI9Se3D/RszMifTHZBqaV7DJ
	 f6uNIdTZaxYtCvOHU3ocD88r6/bFqzMY2tzO9KrUvpxa7Ee1hN0Xe1NcX43ni2b0kUBY1
	 W7S5zNyNF4FA7UjlWWRYh6abJfsJ5JSMC03fdVqjzFxeDUOFlTqm8MWbwZfCfHavetY9+
	 OdULINWUvcaB5TXGzmK63UxURbyam/97lWWsUzk4clClGW2xfFgcHjoaeJ2FW1UMcoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nTjYOoq5v4gv7lczArKkpaCztpC1CnBKSYCXwTH4hRE=;
	b=0947HSBw5UZzBhMdrhn/9TgXBdbUd693mroNxsdo47xFQ+Q5luTq+IEdfPIGG7gpQQlN
	 Bqtx6kAHu55XAVK5MUpEOg9wbV5iBoYb1DCuN0+91Z/Lmqeqg7ljHFIdFfRZ5sYbEV2kW
	 VUbqVJCidS0SNpnPhF0gqgF136ZG+kius9pOj4ZQr91IQbpABwVKiYPe0a+T1Lfbi1mn3
	 rhVLnvrMj4o/ZtP9j8HWCu4+8Q8tQemOgxgPFpdYJRIBDbiftWwId291f164pZXafAtNr
	 M3nEfMjw4kjElPkDjiaNQoMarO4yEAw3/4HedWSypfFK4FE+tU3Lpvrnj7Uno8ylnIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lm9ADjBb;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7EA0606A31A
	for <linux-fbdev@vger.kernel.org>; Wed, 23 Dec 2026 19:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7EA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lm9ADjBb
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3bb70a29d57so1638671a91.0
        for <linux-fbdev@vger.kernel.org>; Wed, 23 Dec 2026 11:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798052520; x=1798657320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTjYOoq5v4gv7lczArKkpaCztpC1CnBKSYCXwTH4hRE=;
        b=lm9ADjBbTx+g/ipXsUFth9j55yKkJCSYhjZBgYhVg9pWPExPdkSnEeHvOZeaI+H2uP
         alLX6HhbBRTFTlefhVJrdrS0+HJZVJ+jfTLnN4mYbKgZlVjHD9n/UVY0tJ2TzP5/ILjv
         pQkekvc7PUVHgo3N1kEF+NtDcANaZc36OobACNP58dE10WYJRgzilypFYoWf7gCp2mrM
         QuTgGj9GohAOhMZy6DLziXRk34wy1S5D44kVrFaJ3c9HoFi0X6ACMTU9seGogd1CVzRT
         E+4GbaxGY4dmEaHVOXJTZWy5DU5zCGOm7Qt/eVh0f471T/sBJ6fvyBSpa1PwWVUP9Wfu
         kP8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052520; x=1798657320;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTjYOoq5v4gv7lczArKkpaCztpC1CnBKSYCXwTH4hRE=;
        b=Ge/JbeB2d1uZ0mqVAwYWa6nnTYGcwOaSTKtwx3Q0veQPbhVoF16Hae496RtU24sIZ4
         6MMKeIrNdxvNeZ0yBw9vy11661VT50/q3RGaGriaQEne+Eesm8r6f+OO4/W8mrLgghYO
         LdDw/WRr2pxf1AFZjMkPMbOOrc3z6QWxpPzNgHTpjVdJ9fQewDpAa2eWA9njwTpu4OME
         gkZVVQS/+xjOy67939tT8miX/3jdvYNiDoRJ8PvrRO+e1reYuQtwRDeyQpdt0Jfegrp0
         8OR7bxBTe3EWqbYmFCHwgeAD3PoxfBMCxBi/4MaECCPdbfBXGVrYqSKNQSNJcsl0N7Pz
         9+3g==
X-Gm-Message-State: AB4q+uG71WvhIRabPTa+V4uh/QPWe8moEcVSCX+7xGwnMLUDxRDZJl7R
	dPbQT0A7dEvFY/fS78Pe1V7sw8jpcnpWYSrOgPkcWPi6e/zWb/UTuhw5
X-Gm-Gg: AZFdTZfctwVCrwqjIa/CR49GqoOPik1HXZLNuIbOTtiNSnQI84ejkq2J0UqIYVwCssO
	jIpvzEoSCMRmPmLKf1T/cnbDfj3ogzWnLCrfYKHQvTtzD8EtHcmPeIZXs6KF63Ao5wNAXx4RlLD
	0Y1IJbga4PGVfox0eUs2w/duhrwVvfF2w0+7nUdItynLXmD0+tBYD10H5djazslCRmqvQxQrhaM
	97etfdVTbAxDw65/Ytzyaw1w/tU8Za4HHQI2COWJlEU9Y13AwRXRbQGZDHL8mJDEo4S8zLa+uOy
	wRlI96mW26mA3L2ZaTTxc95PmNbz6dcndn2BQ3DRghO8ZEPFUHGlGI/4ooWQuysolRxZ6TdhiTV
	wEu9+LuUlIjVckyzudUHkYPqgG7IV5Uc/gYe10Yr6jf3RT/7aritMge5quLhEI9dPXvC3sIxABI
	/cJBuO/KB+NSte/7eTNUmTXCxxQeKjyYVNH9WiLRUDNo1AwMm+HGNzUS2ZEyEXwEwyUgOKAmze9
	q2kgN01oJNwpuah2CjaJaLnSzasAWzDITqgrx+tztV9D2HMtGo84FB5+rwrfAOUFZwP0odu9YbV
	jiZaayTSZOUOcV1/FExp3wIIr+ImYZ2P49UQKvAZoi+sy9IIuNHpWcYfIIambAB5OMow+FgkIWk
	zU2mv
X-Received: by 2002:a05:6300:218d:b0:42f:2fca:38c4 with SMTP id adf61e73a8af0-430de5e70a0mr6276380637.70.1798052520062;
        Wed, 23 Dec 2026 11:02:00 -0800 (PST)
Received: from MacBook-Air ([2401:4900:1c07:41b9:9d44:6cc3:4457:3955])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143aa9sm12182019a12.13.2026.12.23.11.01.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 11:01:59 -0800 (PST)
From: Damian <contribd@gmail.com>
To: sudipm.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com,
	gregkh@linuxfoundation.org
Cc: linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Damian <contribd@gmail.com>
Subject: [PATCH] staging: sm750fb: Document drawing engine operations and return values
Date: Thu, 24 Dec 2026 00:30:11 +0530
Message-ID: <20261223190011.77151-1-contribd@gmail.com>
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
Content-Transfer-Encoding: 8bit

The kernel-doc comments for sm750_hw_copyarea() and
sm750_hw_imageblit() lack short descriptions and return value
documentation in both sm750_accel.c and sm750_accel.h.

Add short descriptions and document the return values for successful
operations and drawing engine timeouts.

This resolves eight distinct warnings reported by scripts/kernel-doc
-Wall. No functional changes.

Signed-off-by: Damian <contribd@gmail.com>
---
 drivers/staging/sm750fb/sm750_accel.c | 8 ++++++--
 drivers/staging/sm750fb/sm750_accel.h | 8 ++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/staging/sm750fb/sm750_accel.c b/drivers/staging/sm750fb/sm750_accel.c
index bac9a209899..493ca375ee7 100644
--- a/drivers/staging/sm750fb/sm750_accel.c
+++ b/drivers/staging/sm750fb/sm750_accel.c
@@ -117,7 +117,7 @@ int sm750_hw_fillrect(struct lynx_accel *accel,
 }
 
 /**
- * sm750_hw_copyarea
+ * sm750_hw_copyarea() - Copy a rectangle within the framebuffer
  * @accel: Acceleration device data
  * @source_base: Address of source: offset in frame buffer
  * @source_pitch: Pitch value of source surface in BYTE
@@ -131,6 +131,8 @@ int sm750_hw_fillrect(struct lynx_accel *accel,
  * @width: width of rectangle in pixel value
  * @height: height of rectangle in pixel value
  * @rop2: ROP value
+ *
+ * Return: 0 on success or -ETIMEDOUT if the drawing engine stays busy.
  */
 int sm750_hw_copyarea(struct lynx_accel *accel,
 		      unsigned int source_base, unsigned int source_pitch,
@@ -285,7 +287,7 @@ static unsigned int de_get_transparency(struct lynx_accel *accel)
 }
 
 /**
- * sm750_hw_imageblit
+ * sm750_hw_imageblit() - Draw a monochrome bitmap in the framebuffer
  * @accel: Acceleration device data
  * @src_buf: pointer to start of source buffer in system memory
  * @start_bit: Mono data can start at any bit in a byte, this value should be
@@ -300,6 +302,8 @@ static unsigned int de_get_transparency(struct lynx_accel *accel)
  * @fg_color: Foreground color (corresponding to a 1 in the monochrome data
  * @bg_color: Background color (corresponding to a 0 in the monochrome data
  * @rop2: ROP value
+ *
+ * Return: 0 on success or -ETIMEDOUT if the drawing engine stays busy.
  */
 int sm750_hw_imageblit(struct lynx_accel *accel, const char *src_buf,
 		       u32 start_bit, u32 dest_base, u32 dest_pitch,
diff --git a/drivers/staging/sm750fb/sm750_accel.h b/drivers/staging/sm750fb/sm750_accel.h
index a0fda56d955..cd3e3b8204c 100644
--- a/drivers/staging/sm750fb/sm750_accel.h
+++ b/drivers/staging/sm750fb/sm750_accel.h
@@ -195,7 +195,7 @@ int sm750_hw_fillrect(struct lynx_accel *accel,
 		      u32 color, u32 rop);
 
 /**
- * sm750_hw_copyarea
+ * sm750_hw_copyarea() - Copy a rectangle within the framebuffer
  * @accel: Acceleration device data
  * @source_base: Address of source: offset in frame buffer
  * @source_pitch: Pitch value of source surface in BYTE
@@ -209,6 +209,8 @@ int sm750_hw_fillrect(struct lynx_accel *accel,
  * @width: width of rectangle in pixel value
  * @height: height of rectangle in pixel value
  * @rop2: ROP value
+ *
+ * Return: 0 on success or -ETIMEDOUT if the drawing engine stays busy.
  */
 int sm750_hw_copyarea(struct lynx_accel *accel,
 		      unsigned int source_base, unsigned int source_pitch,
@@ -219,7 +221,7 @@ int sm750_hw_copyarea(struct lynx_accel *accel,
 		      unsigned int rop2);
 
 /**
- * sm750_hw_imageblit
+ * sm750_hw_imageblit() - Draw a monochrome bitmap in the framebuffer
  * @accel: Acceleration device data
  * @src_buf: pointer to start of source buffer in system memory
  * @start_bit: Mono data can start at any bit in a byte, this value should be
@@ -234,6 +236,8 @@ int sm750_hw_copyarea(struct lynx_accel *accel,
  * @fg_color: Foreground color (corresponding to a 1 in the monochrome data)
  * @bg_color: Background color (corresponding to a 0 in the monochrome data)
  * @rop2: ROP value
+ *
+ * Return: 0 on success or -ETIMEDOUT if the drawing engine stays busy.
  */
 int sm750_hw_imageblit(struct lynx_accel *accel, const char *src_buf,
 		       u32 start_bit, u32 dest_base, u32 dest_pitch,
-- 
2.56.1

