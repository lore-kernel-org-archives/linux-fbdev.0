Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223385;
	b=d8FnG8LQjxyxQcQkoLdyVG8iHWHrfR8jRcsTCnASWmasyrXP408ZoQCjepskfX95x1ku
	 2xd5Piop73paVp7HHjt5ZDtZWEr3/wXnjFZ4Talv/ql0HhoL5F5MZITximsLTSf0DrsmI
	 whKQkA5Lv+Y2MuANOX+xdT2Qv3pehqkkC3pFLY05APJjiIL8OgqWMkPDQc4RzrOCjojoC
	 D6Ec3nhtL29hODoBu8TDk37SH9bRl1Terl89vQp1NPJU0e9yMqGBvMWNzO00YY7M/HAkT
	 P2EoH03LS4Fue98l3/iPbD0YgKvLutQWP81WMpJLvOb1DHxKaXzwV/uIC49Ozcuq7tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bVTD+T8SpgsAmfE9FN1khh7oFaHbJF70Gj+FVNO7QNc=;
	b=nDxSa0/UI0SoJ8O7mbBcBGwFWwrlF0D4b+NFKweTuTyMlWD+vpx0UfC2fcDDWbgzdIq0
	 x4MIleIq/YIrrqBQhUycBw+D1ID2xcl5S4yHjn6qCLETT1UA1T40Jyd+azaKHHYdaCepH
	 mUt/oannPPSnmtpo1BvY89AiLf3LkXTi5clJXoiiuq3DI0aPG2N6Qll8PjSDOsM6ZtYWc
	 Z34Bfz7MjiZgL8f8JCA77w+l+MUAERv0mpUzMkcdgaMwJpC1T/NC5R+k2c2NQX5cIECkz
	 8r5ITADsY5wSND8pIe4V4QgiAaoSRmQ5oFYH11BkNc8u8bc+6r+Vjrp52YKjC2TbwIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bkgkTZNF;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C72606A330
	for <linux-fbdev@vger.kernel.org>; Wed,  2 Dec 2026 14:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C72606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bkgkTZNF
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0918f9e6cso45468935ad.1
        for <linux-fbdev@vger.kernel.org>; Wed, 02 Dec 2026 06:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796223384; x=1796828184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bVTD+T8SpgsAmfE9FN1khh7oFaHbJF70Gj+FVNO7QNc=;
        b=bkgkTZNFSX+uIdZc2IsPZ+BhTDKMyTPk0UOP8A6zK+sVGiGOBIje+thtEvwYDL4K/s
         D4T9PDIo96GQhMBPqv0C/e9LM4iNJV0PYXtLKXIpSxZYuPXOcaTrOSE2PQ0B47Qzu0za
         rc/CDb2ZFYnUHItOeCasK/E3rq+7b6jdRExk6Ezue0JYJjGFTValQIqp1kHL/xUxeaKy
         wmWRtch2xGolPq0f/2QpTBjUrMq//0I13hwpO3W47JAuMLftR07bsAAJLaM5EFPl7TA+
         5HdOl8yMPPLS9Zn+hW93MXuS6f2rrQa7L39YaNT4/qv5O2H2Lb5APfZ4YP7EfW5/YEeD
         tw3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223384; x=1796828184;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVTD+T8SpgsAmfE9FN1khh7oFaHbJF70Gj+FVNO7QNc=;
        b=IYfjZ6mzeKql0IUyDyNqXnE2HZ6SMtOj9cw/zw29tlS8zeSzd48oCuHrFvuu+BJZVx
         sIpvASbH0jsGvbwR9g2yP2drJorBaSrm+jHSwNM2c79rx3erorzAFaft2qhJkhwH59TB
         5/7BSXThcDGr1ZUc+ZTVHJcLJNsoXfm953JgZkT6/Bu4BPZ3hXtqKvD1roOT+9A73Giq
         ZoXM3kcpOgLdvPzXvWF4FoLscbDG98AUCIUvD31Br5fCUdW9dqjlHGps2gdPJfEFJg9U
         fBBO3+rH2QG1kcWtjfqmpK51aVFA2Mad6W3GjTIBEIhvhJ9fT9AiQMB9xbwhnFrhOSyJ
         JN3A==
X-Forwarded-Encrypted: i=1; AL+hErG7vqchCWIaiGOKfomqnxDVfpdKDr+9FTvERQB5CbUt/niCJ7SK418EWRqpD9luth2Q8GhLjKq+ioUJKA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9I2HBRRg0Ox5TgeqiAwcu7d+WJN9FH+kqRPZIdScNjokBnkQM5
	3y51EWifa40OhryWd1PANwV3LwyxVdpAwGyPQgDczDfKF1/8afU6furS
X-Gm-Gg: AZFdTZeINFbabjZsJAyT5Yw2OFs2XnqI7xmD6UwHQ2/JSsgjtlcftd0Ztkqz6z23645
	vpj0NojoPDa6pvcqq5MXj1yizkr/hrORtW5uV2w7dcCKhICcB+8UprAYqePtcJ2SB5f72QrzAEl
	lp7mE9Nl2f6TPdzkyCYknZSF7YTTq5CDS0yfWNlegJp0VafocKGoWtOS+Uj9jfZT+xP4cnYKN9l
	fbHf+3Yb6eYlJV/jDB9ES/+PJ8zdJyp9ood9beuRFSr9z3ueoGglINkDw6qJTL+bHkCMwwCBIUs
	rPwisSlnXVlx4NfrxpRajF5MtnU+CDsRb6PfgzP79uF3zZNMw2CCocs0wgUHHytsQIyYaOml1cU
	dcXWNpvizu6uQnD0UADU9gYSYa2/Etriwkrl94IYMDXHwKrua+iXimRCpxgdnzXhE3D1R3F/96O
	AVm2MRrqfH4KlXiYosn+AgqPE+t4h56NUVRUZeQEIoBLm7Wmoks/GB91Ew+IWRWuh5dwLeBcxBS
	qUuiTJU2dw1xn8y+3aZhhbX2VB9JDwNHan+piVM+zJTHvGyRHLgHztsnMJCtiFvel1/C+A/ht6w
	syZmqqQnadqCuxyk/7zydO2c4dGdDoQRdzIiRMfzz7qgqm4Y+DVqNw==
X-Received: by 2002:a17:90b:498c:b0:3b3:8b61:c44a with SMTP id 98e67ed59e1d1-3b41c7d5c1cmr34303085a91.4.1796223383712;
        Wed, 02 Dec 2026 06:56:23 -0800 (PST)
Received: from localhost.localdomain ([106.213.82.148])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4dfbe54a2sm44813958a91.17.2026.12.02.06.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:56:23 -0800 (PST)
From: himanshu bakshi <himanshu.bakshi478@gmail.com>
To: sudip.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com,
	gregkh@linuxfoundation.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org
Cc: himanshu.bakshi478@gmail.com
Subject: [PATCH v1] staging: sm750fb: add hardware-accelerated color imageblit support
Date: Wed,  2 Dec 2026 20:25:43 +0530
Message-ID: <20261202145543.121935-1-himanshu.bakshi478@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>

Add a hardware-accelerated function for color imageblit and dispatch
imageblit operations to the monochrome or color implementation based
on the source image depth.

Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
---
 drivers/staging/sm750fb/sm750.c       |  33 ++++--
 drivers/staging/sm750fb/sm750.h       |   9 +-
 drivers/staging/sm750fb/sm750_accel.c | 153 +++++++++++++++++++++++++-
 drivers/staging/sm750fb/sm750_accel.h |   8 +-
 4 files changed, 180 insertions(+), 23 deletions(-)

diff --git a/drivers/staging/sm750fb/sm750.c b/drivers/staging/sm750fb/sm750.c
index 21e310274330..e54ed7e474eb 100644
--- a/drivers/staging/sm750fb/sm750.c
+++ b/drivers/staging/sm750fb/sm750.c
@@ -228,12 +228,6 @@ static void lynxfb_ops_imageblit(struct fb_info *info,
 	pitch = info->fix.line_length;
 	bpp = info->var.bits_per_pixel >> 3;
 
-	/* TODO: Implement hardware acceleration for image->depth > 1 */
-	if (image->depth != 1) {
-		cfb_imageblit(info, image);
-		return;
-	}
-
 	if (info->fix.visual == FB_VISUAL_TRUECOLOR ||
 	    info->fix.visual == FB_VISUAL_DIRECTCOLOR) {
 		fgcol = ((u32 *)info->pseudo_palette)[image->fg_color];
@@ -243,6 +237,17 @@ static void lynxfb_ops_imageblit(struct fb_info *info,
 		bgcol = image->bg_color;
 	}
 
+	switch (image->depth) {
+	case 1:
+	case 8:
+	case 16:
+	case 24:
+	case 32:
+		break;
+	default:
+		cfb_imageblit(info, image);
+		return;
+	}
 	/*
 	 * If not use spin_lock, system will die if user load driver
 	 * and immediately unload driver frequently (dual)
@@ -252,11 +257,17 @@ static void lynxfb_ops_imageblit(struct fb_info *info,
 	spin_lock(&sm750_dev->slock);
 
 	sm750_dev->accel.de_imageblit(&sm750_dev->accel,
-				      image->data, 0,
-				      base, pitch, bpp,
-				      image->dx, image->dy,
-				      image->width, image->height,
-				      fgcol, bgcol, HW_ROP2_COPY);
+				image->data,
+				0,
+				base, pitch,
+				image->depth == 1 ? 0 :
+				image->depth >> 3,
+				bpp,
+				image->dx, image->dy,
+				image->width, image->height,
+				fgcol, bgcol,
+				HW_ROP2_COPY);
+
 	spin_unlock(&sm750_dev->slock);
 }
 
diff --git a/drivers/staging/sm750fb/sm750.h b/drivers/staging/sm750fb/sm750.h
index fd1cf9eb5797..3c97e3034ed1 100644
--- a/drivers/staging/sm750fb/sm750.h
+++ b/drivers/staging/sm750fb/sm750.h
@@ -63,10 +63,11 @@ struct lynx_accel {
 			   u32 width, u32 height,
 			   u32 rop2);
 
-	int (*de_imageblit)(struct lynx_accel *accel, const char *p_srcbuf,
-			    u32 start_bit, u32 d_base, u32 d_pitch,
-			    u32 byte_per_pixel, u32 dx, u32 dy, u32 width,
-			    u32 height, u32 f_color, u32 b_color, u32 rop2);
+	int (*de_imageblit)(struct lynx_accel *accel, const char *src_buf,
+			    u32 start_bit, u32 dest_base, u32 dest_pitch,
+			    u32 src_byte_per_pixel, u32 byte_per_pixel,
+			    u32 dx, u32 dy, u32 width, u32 height,
+			    u32 fg_color, u32 bg_color, u32 rop2);
 
 };
 
diff --git a/drivers/staging/sm750fb/sm750_accel.c b/drivers/staging/sm750fb/sm750_accel.c
index bac9a209899c..b0474e8bce83 100644
--- a/drivers/staging/sm750fb/sm750_accel.c
+++ b/drivers/staging/sm750fb/sm750_accel.c
@@ -285,7 +285,7 @@ static unsigned int de_get_transparency(struct lynx_accel *accel)
 }
 
 /**
- * sm750_hw_imageblit
+ * sm750_hw_imageblit_mono
  * @accel: Acceleration device data
  * @src_buf: pointer to start of source buffer in system memory
  * @start_bit: Mono data can start at any bit in a byte, this value should be
@@ -301,10 +301,10 @@ static unsigned int de_get_transparency(struct lynx_accel *accel)
  * @bg_color: Background color (corresponding to a 0 in the monochrome data
  * @rop2: ROP value
  */
-int sm750_hw_imageblit(struct lynx_accel *accel, const char *src_buf,
-		       u32 start_bit, u32 dest_base, u32 dest_pitch,
-		       u32 byte_per_pixel, u32 dx, u32 dy, u32 width,
-		       u32 height, u32 fg_color, u32 bg_color, u32 rop2)
+static int sm750_hw_imageblit_mono(struct lynx_accel *accel, const char *src_buf,
+				   u32 start_bit, u32 dest_base, u32 dest_pitch,
+				   u32 byte_per_pixel, u32 dx, u32 dy, u32 width,
+				   u32 height, u32 fg_color, u32 bg_color, u32 rop2)
 {
 	unsigned int bytes_per_scan;
 	unsigned int words_per_scan;
@@ -399,3 +399,146 @@ int sm750_hw_imageblit(struct lynx_accel *accel, const char *src_buf,
 	return 0;
 }
 
+/*
+ * sm750_hw_imageblit_color
+ * @accel: Acceleration device data
+ * @src_buf: pointer to start of source buffer in system memory
+ * @dest_base: Address of destination: offset in frame buffer
+ * @dest_pitch: Pitch value of destination surface in BYTE
+ * @src_byte_per_pixel: Color depth of source surface
+ * @byte_per_pixel: Color depth of destination surface
+ * @dx: Starting x coordinate of destination surface
+ * @dy: Starting y coordinate of destination surface
+ * @width: width of rectangle in pixel value
+ * @height: height of rectangle in pixel value
+ * @rop2: ROP value
+ */
+static int sm750_hw_imageblit_color(struct lynx_accel *accel, const char *src_buf,
+				    u32 dest_base, u32 dest_pitch, u32 src_byte_per_pixel,
+				    u32 byte_per_pixel, u32 dx, u32 dy, u32 width,
+				    u32 height, u32 rop2)
+{
+	unsigned int bytes_per_scan;
+	unsigned int words_per_scan;
+	unsigned int bytes_remain;
+	unsigned int de_ctrl;
+	unsigned char remain[4] = {};
+	int i, j;
+	int ret;
+
+	bytes_per_scan = width * src_byte_per_pixel;
+	words_per_scan = bytes_per_scan & ~3;
+	bytes_remain = bytes_per_scan & 3;
+
+	ret = accel->de_wait();
+	if (ret)
+		return ret;
+
+	/*
+	 * 2D Source Base.
+	 * Use 0 for HOST Blt.
+	 */
+	write_dpr(accel, DE_WINDOW_SOURCE_BASE, 0);
+
+	/* 2D Destination Base.
+	 * It is an address offset (128 bit aligned)
+	 * from the beginning of frame buffer.
+	 */
+	write_dpr(accel, DE_WINDOW_DESTINATION_BASE, dest_base);
+
+	/*
+	 * Program pitch (distance between the 1st points of two adjacent
+	 * lines). Note that input pitch is BYTE value, but the 2D Pitch
+	 * register uses pixel values. Need Byte to pixel conversion.
+	 */
+	write_dpr(accel, DE_PITCH,
+		  ((dest_pitch / byte_per_pixel << DE_PITCH_DESTINATION_SHIFT) &
+		   DE_PITCH_DESTINATION_MASK) |
+		  (dest_pitch / byte_per_pixel & DE_PITCH_SOURCE_MASK)); /* dpr10 */
+
+	/*
+	 * Screen Window width in Pixels.
+	 * 2D engine uses this value to calculate the linear address
+	 * in frame buffer for a given point.
+	 */
+	write_dpr(accel, DE_WINDOW_WIDTH,
+		  ((dest_pitch / byte_per_pixel << DE_WINDOW_WIDTH_DST_SHIFT) &
+		   DE_WINDOW_WIDTH_DST_MASK) |
+		  (dest_pitch / byte_per_pixel & DE_WINDOW_WIDTH_SRC_MASK));
+
+	 /*
+	  * X_K1 is only relevant when
+	  * the source is a packed monochrome bitmap.
+	  */
+	write_dpr(accel, DE_SOURCE, 0); /* dpr00 */
+
+	write_dpr(accel, DE_DESTINATION,
+		  ((dx << DE_DESTINATION_X_SHIFT) & DE_DESTINATION_X_MASK) |
+		  (dy & DE_DESTINATION_Y_MASK)); /* dpr04 */
+
+	write_dpr(accel, DE_DIMENSION,
+		  ((width << DE_DIMENSION_X_SHIFT) & DE_DIMENSION_X_MASK) |
+		  (height & DE_DIMENSION_Y_ET_MASK)); /* dpr08 */
+
+	de_ctrl = (rop2 & DE_CONTROL_ROP_MASK) |
+		DE_CONTROL_ROP_SELECT | DE_CONTROL_COMMAND_HOST_WRITE |
+		DE_CONTROL_STATUS;
+
+	write_dpr(accel, DE_CONTROL, de_ctrl | de_get_transparency(accel));
+
+	/* Write COLOR data (line by line) to 2D Engine data port */
+	for (i = 0; i < height; i++) {
+		/* For each line, send the data in chunks of 4 bytes */
+		for (j = 0; j < (words_per_scan / 4); j++)
+			write_dp_port(accel, *(unsigned int *)(src_buf + (j * 4)));
+
+		if (bytes_remain) {
+			memcpy(remain, src_buf + words_per_scan,
+			       bytes_remain);
+			write_dp_port(accel, *(unsigned int *)remain);
+		}
+
+		src_buf += bytes_per_scan;
+	}
+
+	return 0;
+}
+
+/*
+ * sm750_hw_imageblit
+ * @accel: Acceleration device data
+ * @src_buf: pointer to start of source buffer in system memory
+ * @start_bit: Mono data can start at any bit in a byte, this value should be
+ *	      0 to 7
+ * @dest_base: Address of destination: offset in frame buffer
+ * @dest_pitch: Pitch value of destination surface in BYTE
+ * @src_byte_per_pixel: Pitch value of source surface in BYTE. (0 for mono.
+ * @byte_per_pixel: Color depth of destination surface
+ * @dx: Starting x coordinate of destination surface
+ * @dy: Starting y coordinate of destination surface
+ * @width: width of rectangle in pixel value
+ * @height: height of rectangle in pixel value
+ * @fg_color: Foreground color (corresponding to a 1 in the monochrome data
+ * @bg_color: Background color (corresponding to a 0 in the monochrome data
+ * @rop2: ROP value
+ */
+int sm750_hw_imageblit(struct lynx_accel *accel, const char *src_buf,
+		       u32 start_bit, u32 dest_base, u32 dest_pitch,
+		       u32 src_byte_per_pixel, u32 byte_per_pixel,
+		       u32 dx, u32 dy, u32 width, u32 height,
+		       u32 fg_color, u32 bg_color, u32 rop2)
+{
+	if (src_byte_per_pixel)
+		return sm750_hw_imageblit_color(accel, src_buf,
+						dest_base, dest_pitch,
+						src_byte_per_pixel,
+						byte_per_pixel,
+						dx, dy, width, height,
+						rop2);
+
+	return sm750_hw_imageblit_mono(accel, src_buf, start_bit,
+				       dest_base, dest_pitch,
+				       byte_per_pixel,
+				       dx, dy, width, height,
+				       fg_color, bg_color, rop2);
+}
diff --git a/drivers/staging/sm750fb/sm750_accel.h b/drivers/staging/sm750fb/sm750_accel.h
index 6db54c6526dc..bfb8ec00c9b5 100644
--- a/drivers/staging/sm750fb/sm750_accel.h
+++ b/drivers/staging/sm750fb/sm750_accel.h
@@ -223,9 +223,10 @@ int sm750_hw_copyarea(struct lynx_accel *accel,
  * @accel: Acceleration device data
  * @src_buf: pointer to start of source buffer in system memory
  * @start_bit: Mono data can start at any bit in a byte, this value should be
- *>-----      0 to 7
+ *            0 to 7
  * @dest_base: Address of destination: offset in frame buffer
  * @dest_pitch: Pitch value of destination surface in BYTE
+ * @src_byte_per_pixel: Pitch value of source surface in BYTE. (0 for mono.
  * @byte_per_pixel: Color depth of destination surface
  * @dx: Starting x coordinate of destination surface
  * @dy: Starting y coordinate of destination surface
@@ -237,7 +238,8 @@ int sm750_hw_copyarea(struct lynx_accel *accel,
  */
 int sm750_hw_imageblit(struct lynx_accel *accel, const char *src_buf,
 		       u32 start_bit, u32 dest_base, u32 dest_pitch,
-		       u32 byte_per_pixel, u32 dx, u32 dy, u32 width,
-		       u32 height, u32 fg_color, u32 bg_color, u32 rop2);
+		       u32 src_byte_per_pixel, u32 byte_per_pixel,
+		       u32 dx, u32 dy, u32 width, u32 height,
+		       u32 fg_color, u32 bg_color, u32 rop2);
 
 #endif
-- 
2.56.0

