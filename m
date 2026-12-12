Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084451;
	b=DhMszMn85VRCT/RxG/eecldRhq8ohlUzsS+WD0NoxGc9iK/VOzBPn/j1vf9HjYpbUnGw
	 40N5Y6Pe1SFoKqgMztuSCXOg1TX0wvOoUt1lKZPekPeCXUaRndIPy5R/1fmlY0mpkiElM
	 /m6S7XG/vLkG7Wv04pI0JkPvnulvY6+0owkJ/Iad+JuLUYSR0qgHOheSgfXz9fMKS29au
	 GECfeLs9ZTh40A0KGC0Co+56huhPkriHxud3kRSN2LFr+5/GWWVhUpsIY3FyDlBUjWzst
	 quoK1hKNNrCDS0AEK9SFc0h7uAIZkDzWAnfcmv5SjMOrN/Aq+GwDQ/OkxhV9+bqui/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Lyk/eC7Uv8XoWiVVixG3OMAu6anHHmDAK9eZfnKtKY=;
	b=iSUzy4oyW8r4piwAvhjgD7t50UJv9A9mANI/5mRAgWj6N+bfmGbfm5qziqNcHSaV92nX
	 zj1ngL4Zra6Le98d4b8XRpZMm45Qe7AxhmcEka0ZCT8KjHV/CkgwNMy0sD5kBLHTg2pxy
	 Gp/vWtU2x1lixS2iWuV4yn6TivUQcdya6LRBVcKqwKQb7OhTIKia5gt3FnUB0dD+KpowE
	 lwwgz5iX497Kh6s0WfOCToxgoFAJ437Bk/a76TIKalA/5hhZH/232PdnI99YJkxPgaaTd
	 Ol2KE6w/xyy8widfqaxJDIFn3nd5pf97khMY1IBdn6nVfCmU903J59JPBQQ6jGP0f6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHFd+9Ml;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A55606A31A
	for <linux-fbdev@vger.kernel.org>; Sat, 12 Dec 2026 14:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHFd+9Ml
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso2405115ad.2
        for <linux-fbdev@vger.kernel.org>; Sat, 12 Dec 2026 06:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797084449; x=1797689249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Lyk/eC7Uv8XoWiVVixG3OMAu6anHHmDAK9eZfnKtKY=;
        b=mHFd+9MlBnfjk7ggUl6Nf8FyRGUxUvW0fIz1gaZp7KwSRY+8eYuZp8FNkyaMq+lgyc
         22cccOV46DC27Cj9ZUEIhbw32i5wn5Ez7c8giFNxekyQDYpyjIQAZPQldpuWX6LVF7br
         MDEyXuFxr0CM8rM//rWQfgStGelTh5v7HtWQEwo1HYv6mP2ctBAvAxfuJJMrUcxFLZGj
         el+epNEcwxLJcBEJeoAPvzAcov7HHCqwc/8PFQfwCI7585j5sa4OUhiMIDqKHmzWMxQq
         XNRlhrGbTpl51hj4DDXeQhdTy/GdkIfa+uS7Dp2ADc61QOUMV52Gx3NcmUQMqHfQ4uYJ
         2big==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797084449; x=1797689249;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Lyk/eC7Uv8XoWiVVixG3OMAu6anHHmDAK9eZfnKtKY=;
        b=Aq6lroYW9BlfCTXcyiAt8gDmofzQ9oZXix0EMtyxB7UqkyDXdOzUnSjH1b7KzO3hhn
         Au77stwD4KCaSEWqgUUoiri1uEELNhFPeWmhB3mpdPiGVlwWZQe5uYCOv6adBpVYVJgQ
         iyOzfiX18Kp96mZbENwYsHnsGBkXLOBoZ10GxAVNGeB6Tqv9z121PWXODJvq+9t0VWUG
         qDuj4yPbaHbXEH6QDvhJYsb+shMH0huHddtr4SPDckWbm3UrvFNeoxjPvUQizQEfDTrN
         COxVsQKi0BXaxCME0Hr+xK+utzDIfcuGGw1hvQobHjtvy7XAG1yq/XuKjo01Pk0z8aB7
         J6Ww==
X-Forwarded-Encrypted: i=1; AL+hErGIRkLX/ZTCIzUdAagM/syjLLQsmGeVv1vBCH6DGcw+33WS8F5pviZ9beo48smhvyCcFd7oc+RZma2/zA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGXGKSvB+KvVCzQGsvXmNYGTzgLlG8CcVQGvl2CkuXxLKKjH12s
	74YykX31Rz66Ivs1NOJWJ83r6ES9dEqUUeEF3rMhdm5V37tUExWW3gH7
X-Gm-Gg: AZFdTZerFeH405iTwOKA+sdHUai6eLFqmRs5eRQBM/swwq8OzVRiwQnhRkV/y45K5Fi
	kjXi2KyRhxJOLmHF/+4H92c7nwF5CHa9iJg1bUB7dye8jhL61YwzAY4t5TDgfG0uEDTMumqcOhc
	+wHisC30kxOlI11fv929U8YcY5F6a0Pf1CicbYy+X4BL3h1cRBUf5OR6mmaRmgDj4PuJ/KlpNrM
	HVaLJ+N6l4uThvK/GTnsojdhCYIEd+b969chwxcHFQldtgVNDk2+T2YRBbY7if3F03M6lg6iSDd
	bYUqG+16GiDKJZ9O2IH4ZDYhPi2PEUy7hkTApWWVDNBhfaBIYpFuxSleq1zkHh4CcQcNgkgMa1R
	OjiJHfP4D9jG9hGQhcS+hveMNWPPrX2MjBlYAtdVrLn2uttG14Ly9ZAQ2sXeyHydRU6kuLPmxtL
	YDrRt/5KuiNOimuzWVRX+Tilj16cMU9NvvD1zxlcgvz/MvYsQOX8nb6mU6zKSltsgNOfpckumDz
	gzkxtZdN1A65saxEYOG6oGJhJtPKBzPgboJlZDg9VlgoWgi7WZ7/Jf4MMkiXAMgP/RN+Jh7VH+f
	/y+7JG2J42BO1M5w89X/C49sVH7/1S+M7vw0Y6M49NdiGyhcN9AkJF+q/Emy2Jw1zlIGWmpGoXX
	e3V3VAZrxxI2a13JcjD0VM9E5hLDw
X-Received: by 2002:a17:902:e889:b0:2e9:5829:9b48 with SMTP id d9443c01a7336-2f49f579ad3mr13189035ad.20.1797084449073;
        Sat, 12 Dec 2026 06:07:29 -0800 (PST)
Received: from kanishka-Inspiron-15-3530.kiet.edu ([59.145.191.142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b72bsm3788975ad.19.2026.12.12.06.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:07:28 -0800 (PST)
From: Kanishka Solanki <kanishkasolanki456s@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>
Cc: linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org,
	Kanishka Solanki <kanishkasolanki456s@gmail.com>
Subject: [PATCH] staging: sm750fb: remove redundant assignment to info->screen_size
Date: Sat, 12 Dec 2026 19:37:01 +0530
Message-ID: <20261212140701.156692-1-kanishkasolanki456s@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In lynxfb_set_fbinfo(), info->screen_size is assigned
line_length * var->yres_virtual and then unconditionally overwritten
with fix->smem_len a few lines later without being read in between.

Remove the redundant initial assignment.

Signed-off-by: Kanishka Solanki <kanishkasolanki456s@gmail.com>
---
 drivers/staging/sm750fb/sm750.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/staging/sm750fb/sm750.c b/drivers/staging/sm750fb/sm750.c
index 8a00804b3d13..bf4582eaeeb6 100644
--- a/drivers/staging/sm750fb/sm750.c
+++ b/drivers/staging/sm750fb/sm750.c
@@ -779,7 +779,6 @@ static int lynxfb_set_fbinfo(struct fb_info *info, int index)
 
 	info->pseudo_palette = &par->pseudo_palette[0];
 	info->screen_base = crtc->v_screen;
-	info->screen_size = line_length * var->yres_virtual;
 
 	/* set info->fix */
 	fix->type = FB_TYPE_PACKED_PIXELS;
-- 
2.43.0

