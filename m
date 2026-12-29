Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562223;
	b=IvHra6KWaQn9HHcNQUvSwYheiwbP5fQB9t7uB/vM2lqyer4RttdOju9+iHoFv6P1Bj4S
	 HigKjaxDZDgPvnVTSMQqNOwg0wMjtHeZJrwgFSr/go9fldWvgEJk18cJjslzBw/kAgdF0
	 vvjlHci5/eR7WA0dgbgASRukh6x3b0Of69YOzbZ0bnWfBvatmzGQZhqHZqFnlv9sbaMD0
	 Vt5Jg0QCbAVT6K5reMqb94NOUGB17tyQDZsPm0vIA2vxwMsCKGoXkmixXeXszWZXSffvg
	 xTVnj4jbAInz6mQ2Dyr7JqpFYHflI15yBOzdHXnCkjSouY55NNi+qjDH7jF0kY5aOGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MMMdgqkFzyeHrDOu0zxH6Qptvtd5S1EYDhGi4ByUQoo=;
	b=cOy/Tlstar+4wLfZGWCTzCmHTQS/khj2Ug+9ItF7crDMqZb4mYxf/rAJ1mGZ4vN6SPJi
	 C9l8gt7eVSU+Yo4fpwyfF32XPteGZGE3vkGCnhlCkAfCQuHqaU/I1h4h3Jz9bVAU4GxX5
	 9V28D+pux6DhEWVYFjvoxPEy65c35OiZlPo7JR8eIGjRt+rlwv7whYv6/nGUy8TQApwDV
	 TubI2rWExpdOZxuoaO8ACB32dJXKs7bOJz4VGOvU7eE4KKwYS41ZrgTC0NWpPlG2GXQQQ
	 eC/nJNy+PQxjG9xuNnY6Y+23mVe0a5Ql+lEzWPp3XiR3JyZJlKkYdyy30G/2c7+MHSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0n33LFM;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2779E606A31F
	for <linux-fbdev@vger.kernel.org>; Tue, 29 Dec 2026 16:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2779E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0n33LFM
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f775b08c86so35479995ad.0
        for <linux-fbdev@vger.kernel.org>; Tue, 29 Dec 2026 08:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562221; x=1799167021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MMMdgqkFzyeHrDOu0zxH6Qptvtd5S1EYDhGi4ByUQoo=;
        b=z0n33LFMZX99go0oIUYeAsTpGF+d9+U2GVOhLp1GcHDfEzVyjMav6+OZoeyrZsgXzp
         hs9TViK7SrSQ7F9jK6IqA/8/2Wqr2xefrb3nbjRQqc6iViZ+14x6FRlJXodVqNy/Exbm
         X0H0HfVhsbL5FZQYyGFElRxdQ2FozYn718lQCJuGFXxvqSfbKi2Jo57yG0Cb7kelm52O
         yDF7JXtwA5VG6VVCM4/C+D0RH2acYmlQO4GM3ddhxMoCpUkZamBXx82Z8x4EfGYTT905
         X22Q6xzsatwMEC7v+XRlGHwKJmG+V83jeSLDjZJ61f2mgODMG2Bs58L+TCoG38FsYvUe
         w6Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562221; x=1799167021;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MMMdgqkFzyeHrDOu0zxH6Qptvtd5S1EYDhGi4ByUQoo=;
        b=OztX4TkIMg7iuemPiQyr4HYbYnsON2PeTVRY0VNUlFwcl0+BkGE0UDCZd6zfeDun1O
         3wiM9KC69reBjlw5Ya7EG0HYnBILDQKb9xoauRGfAhuIlhYarwgpW+quQ8U0+xGK74hg
         ZVq8b46f1/rNu0jcvakqAzIcNqiHWc53+wbmpvxnN8tKxVRHrRBYA1RkLd+ScY5Hmo3O
         ibS9dzEcxmcIIfwMPzAUwjXat8ApsQHptSg9YnalOquW6BQ1QsY62JA8bZGe5+7HMHx6
         IhM+klTylaMH2NYrEB2Ps4w5PKRFuXo+Bip9oc+72pZUMr0HRt8iIZ+0MYPTLjO/wfOE
         c8Xw==
X-Forwarded-Encrypted: i=1; AL+hErEAcfvmQKu0n9q4206vJEl7WNNd5tFo8TVstxXsZglMoBJpDUwnRsSLyB68MyXBaldi+bucsG+M+rTV/w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFbTgFr7miLma+HwE0Dr0QhaVjLkDrMNnzIz1gAT+fWotcXxRVN
	kqAqSk6vVvfQYyU+9TzWEEUIftChpcvmcMemTr+IG9/dRFGRfbiv45KK
X-Gm-Gg: AZFdTZfoO9YuiB+zCMBTgrAukzSmWAcbbT15xIQaN9AO9pKYrU3yyXRWgBTq8fXNMiT
	7zd5brfjxz1vgE6JhKvtloNpxlAoivtFjsIF3ViDCqMf8fxWjillFux7QkCHwj8i2fS824hMrvB
	RVyZuLElEIQNyLlrquSddsx7L9AN6wT5ltSuxvdMicRaXEaZReoR4JBx0aGGQpX0j+YO0zaKv2D
	WDF9uE63EoJ0qEwbLGKsPudpvXWFccYUyARN2bnRupQWjBJOCKywuo8uIEwp3E9T9Hz5/q/TBEc
	tBwBVVZBMzmW8UqiJ25rjmYHp2UVgTYGEOylNBBlysghbfwmbD7JqZpQRWp1Zwx3K/8sGNyGQ6n
	31HiBXn0Vl7lftH+ifTCbplYzmpeu1R8OD5UP4V4JSDEJyPwHsXSz6j222qGsYezAfZFB+1W+Hn
	td73Cf6HOIc/kkP+WtIS7uSIvIvv9E1F1dHCFru8jWMBqgwPre/HLkOr6c+I9FxWXbx3PphKiX4
	I2ejLdtkOYECq7XmbudM7Aj74YSumm8+VtSFGtEZNL5xLRJ+VhYocE3kiKuXWUmUhSzb0AAcx6/
	sDYt+bDGP596ldWhrArhmVw4GMDzE0ogf8Yf0KtIQlO2e2w7oBDggJGmxhVrgUc+m2kJPJV9gw1
	8LtihlY09v5D7k/rXdbJV+RRdSyEjCgjJh3t/i0Ixo4B98zkmYz9R+E/1CJeqYENWmPtil5ESM0
	IvWD9RiJ/jSYkiszGmurQ=
X-Received: by 2002:a17:903:9cc:b0:2f7:3e9b:c618 with SMTP id d9443c01a7336-2f77237aea9mr228605675ad.14.1798562221197;
        Tue, 29 Dec 2026 08:37:01 -0800 (PST)
Received: from prim-reaper ([2405:201:4014:50a5:7421:b53f:4be7:fcb6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm212571785ad.73.2026.12.29.08.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:37:00 -0800 (PST)
From: Tegan Jain <teganjain527@gmail.com>
To: andy@kernel.org,
	gregkh@linuxfoundation.org
Cc: dri-devel@lists.freedesktop.org,
	linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org,
	Tegan Jain <teganjain527@gmail.com>
Subject: [PATCH v2] staging: fbtft: fb_ra8875: fix newlines in dev_err() messages
Date: Tue, 29 Dec 2026 22:06:30 +0530
Message-ID: <20261229163630.17610-1-teganjain527@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Fix two missing backslashes and one missing newline in dev_err() messages.
Reduce an extra exclamation point in one of the messages.

Signed-off-by: Tegan Jain <teganjain527@gmail.com>
---
Changes in v2:
 - End sentences with a full stop.
 - Drop one of two exclamation marks in an error message.

v1: https://lore.kernel.org/linux-staging/20261223195533.698589-1-teganjain527@gmail.com/

 drivers/staging/fbtft/fb_ra8875.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/fbtft/fb_ra8875.c b/drivers/staging/fbtft/fb_ra8875.c
index 0ab1de6647d0..341d7a164ae5 100644
--- a/drivers/staging/fbtft/fb_ra8875.c
+++ b/drivers/staging/fbtft/fb_ra8875.c
@@ -143,7 +143,7 @@ static int init_display(struct fbtft_par *par)
 		write_reg(par, 0x1E, 0x00);
 		write_reg(par, 0x1F, 0x01);
 	} else {
-		dev_err(par->info->device, "display size is not supported!!");
+		dev_err(par->info->device, "display size is not supported!\n");
 		return -1;
 	}
 
@@ -204,7 +204,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 	ret = par->fbtftops.write(par, par->buf, 2);
 	if (ret < 0) {
 		va_end(args);
-		dev_err(par->info->device, "write() failed and returned %dn",
+		dev_err(par->info->device, "write() failed and returned %d\n",
 			ret);
 		return;
 	}
@@ -223,7 +223,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 		if (ret < 0) {
 			va_end(args);
 			dev_err(par->info->device,
-				"write() failed and returned %dn", ret);
+				"write() failed and returned %d\n", ret);
 			return;
 		}
 	}

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.98.0

