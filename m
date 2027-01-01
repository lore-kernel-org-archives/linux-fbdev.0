Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829907;
	b=NptnV5GZh6PQ6zM7yFf2QZHl28Nco/c+cHP6NPRKNOyc8DLRz+wx1RUkQ9l9kEV4X6IB
	 cC1PaMfMVzwO7wWzsdan9exae4nZCSINiJ4q60Rg29BAsNgURJFNKQMGJVj0aw1meo4LX
	 EJVjaUC0xCr7z8KRWdQZkyi48pQpO5lIUTDxWJRFv1W3Qav438ZxnD2j5D8nlHc1WN0vY
	 NxkqFDVCnVcERkQKkOOe8KipzgkcfVq8BhsXNvGyeLXyznCN1W9tiuOvWBkybxmurXlST
	 a2Z01IdYUqZtGkFlxd4nZZX5QiLKQXua2MlliHLSAronJ1Bpoxlz4kQhfuOzw0Vo0OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eZVxr6lkdhc0mF2I1tGzSHUXy0Uazapu6PWsiAW/DAg=;
	b=hEu7TGhWyG9VPCbsqL4IrLcLsNyb1f6bSG/PGw0PiRq2KBjkzg0WkUPQdCJBqEFjIa8M
	 M7ceXAoFENYIoO2usC40FT8qnT2F0gSyMr3v38yIw7OQuSLFMUgtblNl9Eu/ujKKauQ4N
	 INEQtrcKIjOjNPjSz04FlF47wAFySWwiGjLEdXKIQFSWgtxzWbOsjR0O9uLXX9p7hgmEA
	 VEe9C7dSxRd/ZnqiUd1Bv/+p3uEVHW3MfY+0MsQNCZ/v8Au59pFxMZrz4v6h6QsJaYLVc
	 pwoaFquUnwIMUuTm4DF9L8yvetvO4WI4JhMlP8+NxZfq2vWjBRUkS0T2yPIUAp3SC6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EwiEx2j6;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDF0606A683
	for <linux-fbdev@vger.kernel.org>; Fri,  1 Jan 2027 18:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CDF0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EwiEx2j6
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so76248985e9.1
        for <linux-fbdev@vger.kernel.org>; Fri, 01 Jan 2027 10:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798829906; x=1799434706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZVxr6lkdhc0mF2I1tGzSHUXy0Uazapu6PWsiAW/DAg=;
        b=EwiEx2j6w16t5n5CPvtBFmIRj2d+DYnl8HfbU+yNvbunS1D43f1oDy4TIoo/Q1u6mS
         dz5560YH6DONIm77iQkqd3HB7KyCNpLQCRupSsUclQBsf3xQmvpdWrBS8fhb/Cd7vzKy
         NtuTqPrSlavH+kvNxXCQSu7rAH3NonWQQlefThiMi+tDzcFfTpZKKm2owvNEYvWBCN5l
         Lvvygn3NABaa80MkPWmrT6FBpIg1uRNzHBv63HmY8veDAHDrzsti8JQP1RAKCZ6LShz0
         iVs67+HGTfR5cKorxryzQM4xOSkMGfNEGmlxMNcETm80EN6GGELNr4+1/FcIYsikRbog
         UvYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798829906; x=1799434706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eZVxr6lkdhc0mF2I1tGzSHUXy0Uazapu6PWsiAW/DAg=;
        b=VDGfFLoYHcZqA3Lm1ukmOqdw2NOkqlfZf9j5SVwcLFr7UvJKO5sYtnzodrjP+keTu/
         1/G04dZKEc2TLplIr+m67Q8wWRbwBRkZr13jiw3r6qwDLr2SRm+aeQaWnO0dgj56HQGM
         E4KYkWYg0EMHSOQ5j4qkht0gRieIHsg4Jze51kSoNx0pLqNoW14nQbCcdXTTICo33O9W
         +jQ+bg0RbZ3lXVZWgxrtBC0Pl4ANL+ziy+F2zNYXthrUm3Cl3apilLEMQGoC9jkPr2x3
         BccrOQTIOU56a3Xe6AD50o6U/nQ+IwVw9mdRBwHJNrqetuRpI/xtdgTd3PZUKDRMu23z
         xhyA==
X-Forwarded-Encrypted: i=1; AL+hErGziNrgA2sOGrWEi6ov4pEgrokKrUcvtgNdjAaWxwQtbiFWaGrAJj145gsP8SBkx3YKyrPQRHVTkCuVfA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7+UBvRP4nNaMZ362qkoOV7ex8u48iWI6yowTc0P02XaPCGbuu
	3gyh6ooROD7mAS5DYlCSQ7jlYzGy7yUPXuQFvhPNXmfzbJDwTAbxwJeN
X-Gm-Gg: AZFdTZdGq46H8oyRUIkePK2BpBzN/I7gx79kkG0jpVmr5pUt1y6QjMVmR0yJVZgw5zX
	uu+j2UGzSgDcLw9t/Am2R4ByftENRfcc509FWgYdCd7TdS5Myaof9PrRkAY35nzJpm0wCxAS13A
	+Fxexrl0vf2tppR2gxAXQoLgrQzJIZWZb54MM0PESLKsTeibDG9WA4a9rcYxQa7CoOS9OJVj1yt
	+TOiijm+6qzTm0W+QVuXSFIo8VMCaGHAgl0U8kvNX3F9sXZ8o7orhmuE9pMRUanjLCT1VGIOPlN
	bhrIH0v5/yjlvcV+v0XiBAJ5isdo+azCOGdAyZvHbThlB5rb/nBZj+jyerX6Zu727z/22TzqZwT
	1uLPa8hDPBV7bD4SZqwu2YBoAgLYLGNfk5q9qnMPKbM4NU4azEFc7RL2lBsT8JbMYf7EMjZ7uzi
	FOyCl02Y92i7IWg3HwF9XLLxmVkDeSbymxRsWcDd6Q4YZ3fSVCEnpS2xsP9LadbNKKs8/uu1cJv
	HL1a3zF7gHvr0/OiXKOK+4UO9RvvOVLNvirX5ymXk5dA+CRuP4iTczxRcV/xUTrQGDgDTPQibxM
	2DN3yxYKN6kwkdxLaqUbr/AufqTl2owhwd5cMD/VvzU5QU7rsyN5z0gZ0VF/FuJqXYQltVJG9Xs
	RBOI6wG+XioZ0SVcRoybK+VtX/WwqWXTtCQXm2L7XqFH6m7RexkDB6ahO9fmvQ4l84rhlrL8c4G
	oLkzt9jZXtcvdS/jDS+YFAEra4lxoC58xmKdq8hSVwfSlfrtQp4ZXshcD8vHFpBrFvVp0IqPOXT
	xf0cAtpJjuxtgIIUBvs15RUzGrXFQ==
X-Received: by 2002:a05:600c:34c9:b0:4bf:4d6e:52ac with SMTP id 5b1f17b1804b1-4bf4d6e5336mr33971045e9.22.1798829905905;
        Fri, 01 Jan 2027 10:58:25 -0800 (PST)
Received: from localhost.localdomain (p200300f4af3bf000c813c5f2bfb2feb9.dip0.t-ipconnect.de. [2003:f4:af3b:f000:c813:c5f2:bfb2:feb9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm384603325e9.14.2027.01.01.10.58.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 10:58:25 -0800 (PST)
From: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
Subject: [PATCH 2/3] staging: fbtft: fb_ra8875: use usleep_range() instead of udelay()
Date: Fri,  1 Jan 2027 19:57:04 +0100
Message-ID: <20270101185705.34878-3-adityadhruva2003@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101185705.34878-1-adityadhruva2003@gmail.com>
References: <20270101185705.34878-1-adityadhruva2003@gmail.com>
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

---
 drivers/staging/fbtft/fb_ra8875.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/fbtft/fb_ra8875.c b/drivers/staging/fbtft/fb_ra8875.c
index 0ab1de6647d0..edd467c6bf1a 100644
--- a/drivers/staging/fbtft/fb_ra8875.c
+++ b/drivers/staging/fbtft/fb_ra8875.c
@@ -210,7 +210,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 	}
 	len--;
 
-	udelay(100);
+	usleep_range(100, 150);
 
 	if (len) {
 		buf = (u8 *)par->buf;
@@ -231,7 +231,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 
 	/* restore user spi-speed */
 	par->fbtftops.write = fbtft_write_spi;
-	udelay(100);
+	usleep_range(100, 150);
 }
 
 static int write_vmem16_bus8(struct fbtft_par *par, size_t offset, size_t len)
-- 
2.54.0 (Apple Git-157)

