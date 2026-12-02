Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199188;
	b=nxGZU0qwtu8BzN3l4s9a2ewH9tM1nRI8MszMftZcMd77qpv5jFGTeSfKp9lYazDHkrp8
	 Aj1m9PIAfJnP3zjfVGWLcpr4lcjJOIfH/7zUYRh2tiaCG5jJc69lphWWBDj51i/cmtyRA
	 0N6wonI4GDOFAH62BdsMaPp8wNtK2iJisf8+FQMqS143w+5Lv/Bhc3SC2WhWNV5KI4dc9
	 SkOp9MPBrHT7ZF3rJ7KTQoxNyBKpmKLarPkbjyAqvjhm7ZFgAohMQrfRZa0qoHM6nTou5
	 D6Eeb5mBit/6DSspcmELhr6+JRLPzorx3llsXGgfy5ML3c3xrezIk55kmvWXdLHC9Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x2x5IDv++3Y83cK6jRY79K2de7S4aD3xKEVLyPlFjeA=;
	b=bSnjBYj/y9PczIoeG6V/rYyO3//N0gDoPw2Lo287uYQpC67n+3+XYm06rhmAuuSNhZ8R
	 Ve/S082tk7HRvvp2tR99SAw65hoi6fUjGeII/4gaxHiWxbp4IfyXrcn+6LJLKckw4f8Sz
	 uW3AvXA9f0iHOZydwziDvQkaUl4SRX0wYDfYtQCKN8PRpiMdDEImpcbjcB+8Pof7Jhzc5
	 z37cb5T6iuumCSWF+PhtNZ7Z9h1VpyOLCuUJ9omtNU/68MCcfAXtHOWZJQRWKq4MCvsfo
	 Pym0oW+FwD4weBx6KkcH2J/ByM2aOVj3NCiLVv+aSbOWZ3dmIG8lC1Fn2koPIgaKxjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O/mEFsHS";
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D56606A32D
	for <linux-fbdev@vger.kernel.org>; Wed,  2 Dec 2026 08:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D56606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O/mEFsHS
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a070755c8cso6103369b3a.0
        for <linux-fbdev@vger.kernel.org>; Wed, 02 Dec 2026 00:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199187; x=1796803987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x2x5IDv++3Y83cK6jRY79K2de7S4aD3xKEVLyPlFjeA=;
        b=O/mEFsHSqgRYeh2/6++QK4qZ4bbKloY1a5rL0rAWOHS253SWgQeOhugne9pc6S9ObO
         M7nZNL+d/X63uoYiVcIGSD18lBaRfYSLO2J8YHVnI0a4KVhZ8mma6wAiUyzQtS9U7H7u
         hWwBtXRNJZdeGA3INsKPRuhsEvxxM0oS7z3uiZBH+KxP/0nqfESlb/ZzEkcXLYBFNQHn
         IELroqYmrmqv6KGUDzrfriMu2v/IGH09atQVphF5bWBBKRyPVITv9309yXPwSslpCxYE
         bJpbCY/ebN8Z3thEi/TUoPVgLkQsDka+T//jjHz47r4TKwnmKgplHv1QoWdA5UZ+kUOP
         3h3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199187; x=1796803987;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x2x5IDv++3Y83cK6jRY79K2de7S4aD3xKEVLyPlFjeA=;
        b=tKmWo/LzGSjJ86Xv6b9fr6ROtdrLMY1//n42j4AI42oVslHA4c7UxJPJy+ePHFiv3N
         Nqw/vkRwF8LO3XRTNKfcOR0fyouLH6s0vL1b1+cqYa360+3XrcW8uvC5j1wRmmAvVAXe
         KruBOca9vnuX+vn8tC6KJj1sIdQkx3Pd3ajGgnWywiNZHFNEFLiYxOsKSc7ITUmEFUW6
         MynoKDUIeMYq409Ps6nQD13dntHbsEC6tSZJghHkaz3qR7zDGMTKrw6mWAsD+4lSY3TW
         o+43FlWF5+DHdzkgIoyKcLSbYWWv/82xH7Uf8ahwHnskQHknwo0io3BlZok6PCi5/vnM
         Mruw==
X-Forwarded-Encrypted: i=1; AL+hErH97W+9Y4BU6D3LQ1lt9m+H2HukTHimm032H9OkMVm08kPm/YGiLxMQb9pulRVH6nO2RpGSqe/BIg6d/A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+XLlWJrNIU5XsitfzFBp8EP5I4XHzIzcYmQFIR0/EBPFfgyAI0
	J36xg7+QuXCZhWudo8mL3vbe7NFxxW2oWMm819b+EXRnatRS4jm48I4u
X-Gm-Gg: AZFdTZfmQKIJ9mrWied57voq+QN4pW/nb4QsIxnfzQgD8a814XiYbPvugPvhHZkVYuQ
	LYdKElUDiKI46WKONoBwOu+w2ULbCxxPU+yL5ItR3kAbpV29tawTbsiUwiFmSnsPBqSUNXdmH3b
	Lh4W+7kS3a9SwiZTW/7kHPPZ/YPOJ4kCzmKgMaewCxb3RlT7+Krg9qGyePROFOB3aCi3/6pKJ9b
	Si4+KDlQS8Awx6cW/WexcmQ8BktzOwjivgyrMMIVdS3GUSZ+fKO+1JJag01dVVRkM1IiKbCvOQz
	TOXaFRUoLTHrzKnw/xJjZey8rgrUdJkPadKypGZREHK5TXzyT1fcETnM7hZ+gg2plx9PKoldfQx
	hTTKTkVImGfsgAsZphZ7gjdJJq5jM8/nmmrV0wWb/ZjcZHKgpcAjmxoOWI+0qPnULbLsrej/NjA
	w+C9wkx3Fhd/8PO0I9ghpUV2L1cyj4llxiMYTG1TbPHAznFTsZKUQtTG/tYxinMfMvQ9/mdA1Oe
	5ra1fQjW2jDMbgKunx70jn6XhHbHEc47FHkZX+FFmMxHaq40EiiHUnF7S+DytxUF1zd216uw1rZ
	ZdELmJXVzZo+nMyL9f+T79JNZCNToWy6zAg6EnIpAA4JjRgIYo9dvx1YcbXPfuP3ce9B1FCZftf
	w2zLS5HcGxVJnfxIMTloVXVrZmJLUHcLZivmrsJu2uLrMbOtHOQRIvuQGuH5lkPfbAzXJbJpwUi
	6ht3NtlUPsYH4H1ubEWslUWiP4rlG9x66p8Tkg
X-Received: by 2002:a17:90b:388c:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3b41c975320mr41068214a91.52.1796199186594;
        Wed, 02 Dec 2026 00:13:06 -0800 (PST)
Received: from localhost.localdomain (c-67-170-60-64.hsd1.wa.comcast.net. [67.170.60.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65002888a91.16.2026.12.02.00.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:13:06 -0800 (PST)
From: Gabriel Changamire <gaberashawn@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Dan Carpenter <error27@gmail.com>,
	Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>,
	linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gabriel Changamire <gaberashawn@gmail.com>
Subject: [PATCH v2] staging: sm750fb: clean up sm750_hw_imageblit() kernel-doc comment
Date: Wed,  2 Dec 2026 08:12:48 +0000
Message-ID: <20261202081249.9303-1-gaberashawn@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The @start_bit description contains a stray ">-----" artifact -- a
literal copy of an editor tab marker -- that leaves the continuation
line "0 to 7" garbled. The @fg_color and @bg_color descriptions are
also missing their closing parentheses.

Replace the artifact with a plain indented continuation line and close
the parentheses. Comment change only; no functional change.

Signed-off-by: Gabriel Changamire <gaberashawn@gmail.com>
Acked-by: Dan Carpenter <error27@gmail.com>
---
Changes in v2:
- Resend as a standalone patch; patch 2/2 of v1 (removal of unused
  ddk750_reg.h definitions) was dropped after review.
- Collect Acked-by from Dan Carpenter.
- Rebase onto current staging-testing.

v1: https://lore.kernel.org/all/20260913040140.4517-1-gaberashawn@gmail.com/

 drivers/staging/sm750fb/sm750_accel.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/sm750fb/sm750_accel.h b/drivers/staging/sm750fb/sm750_accel.h
index 6db54c6526dc..a0fda56d955e 100644
--- a/drivers/staging/sm750fb/sm750_accel.h
+++ b/drivers/staging/sm750fb/sm750_accel.h
@@ -223,7 +223,7 @@ int sm750_hw_copyarea(struct lynx_accel *accel,
  * @accel: Acceleration device data
  * @src_buf: pointer to start of source buffer in system memory
  * @start_bit: Mono data can start at any bit in a byte, this value should be
- *>-----      0 to 7
+ *             0 to 7
  * @dest_base: Address of destination: offset in frame buffer
  * @dest_pitch: Pitch value of destination surface in BYTE
  * @byte_per_pixel: Color depth of destination surface
@@ -231,8 +231,8 @@ int sm750_hw_copyarea(struct lynx_accel *accel,
  * @dy: Starting y coordinate of destination surface
  * @width: width of rectangle in pixel value
  * @height: height of rectangle in pixel value
- * @fg_color: Foreground color (corresponding to a 1 in the monochrome data
- * @bg_color: Background color (corresponding to a 0 in the monochrome data
+ * @fg_color: Foreground color (corresponding to a 1 in the monochrome data)
+ * @bg_color: Background color (corresponding to a 0 in the monochrome data)
  * @rop2: ROP value
  */
 int sm750_hw_imageblit(struct lynx_accel *accel, const char *src_buf,
-- 
2.47.3

