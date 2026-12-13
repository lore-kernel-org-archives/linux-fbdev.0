Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202780;
	b=0/tVA1pZ3pZWSfpI4B1T/TZ4bNA9ycMAQjH6qwsVvghWdHuPU28Zg3sO1fCsJ0pRVTI6
	 eu0VOEryRTgxM/LKfxJypzh6C0w84XijQBV2TrC1o8JmlsA20ZrKztp+aF4N9+iFeBu+i
	 SD7O8NJ/m5v2UMTvbhj8bgE3+/hnvYEGG2lh+CSK9UoAfSwtghXTYu1dzYPua+IaHAoRE
	 UxZg9uZhXQcQomWTtw2TENPPRpyy2lJt7ACYT7BuF1mgrbX9JuhF9Lgap1y4jUCZi02gQ
	 s6ew/fhKptN31iKZP0lKSNrHoVlfq8EdlpicWWlhkV47sHpMM1XcR/HhO4lY4/03kaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w/ndok+YYuSR/tTsWGVCqpodKo6530qBG09XH+KfFdc=;
	b=xLlvnlcskaaDV6//+1HUtknbQtnmjpf8+NK3Wwgc+hpULfiUdASvXwmT+xxjPeFd5I7P
	 AN61Ni2CtKT8vX+xzbFJW6LS3BazeTSa9ZinX62z9mkMKlqtp/j1e2kpjOrMC5NHydVxb
	 v7+RDxNGI5zllFrc1X8WiLACN/qTwl2euR6P1g1vXAh5QRBlVi01oVorvc0cT6nqvmcpF
	 GjfxKSTVO4wSqgejMRSR3DSBRMhehzab9uH31I0mAyclEb37OvC2YiL+EysfkhseWtjJ2
	 igLYBMc7S/1j47S5IJJz8lorV/5/XGYOpspNp2IGDAfO+UkggpE6nNuvrEnRWi/XavQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zm4qAzZj;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3824660A2600
	for <linux-fbdev@vger.kernel.org>; Sun, 13 Dec 2026 22:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3824660A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zm4qAzZj
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0621eec70so25644295ad.2
        for <linux-fbdev@vger.kernel.org>; Sun, 13 Dec 2026 14:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797202779; x=1797807579; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w/ndok+YYuSR/tTsWGVCqpodKo6530qBG09XH+KfFdc=;
        b=Zm4qAzZjHv/sJoJ+fGH0LEE0J4WRjHR64dsLMOUjoyq2y50I1jr3J3IjUwnPw9NNKo
         X7+Ltg7Y9hCRRAgdHtBufJ11UZ/6XqaQeZt98Px88uX2Eomw5TaQJxNTaa7qIyerwq1G
         dyWb3kdOK/8D4ozKgJbXLI4OgQ4S+jgG8m3N3XFywV7vvVXwzGrEiGDzNptx+btSMrL+
         RCC8FROpfsakzSn+7D/A/XophDkJjEbyVB/yjm3qRXIxt445rfzS87iuQTN3BaH2C31B
         hM3uNbdZ4c79AgNHBJ5fgFoNTp7KarKvZ9B0BHV2LQf2HTLz6XZZgPsLup0YB7OdJcD9
         0wJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797202779; x=1797807579;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w/ndok+YYuSR/tTsWGVCqpodKo6530qBG09XH+KfFdc=;
        b=OUTTwL9XQqkF0cGYNTp/sCSqVGOAyag8KgAeNh3FzuZjCxdpbWrWLr1Ej7TFLmRCmb
         wj6zmOwN2jQaIDEklfAEUu+GIMINUCIGkwNioGPrKaGlG9JG6wGflsfVrS77U0JeXgHP
         7CL7rTSUIHYpbfuEdHebO19nSMaBKbtvgXvVvkFd2H9UjXBbli91uU4h7agzX/JQskoW
         DCipn2B6Wer4d+JhqhDvWVI/8wmn9b8/QzXwQVktxba2Y42NgAzrasf1CRZe6fYtZUYW
         lqyXIkhX38oNMTWVZPHyAIXzQt4EBQYRJXnPwFzWL3zQqBysSpjpIKoaubEZIob1hgbq
         Lmig==
X-Forwarded-Encrypted: i=1; AL+hErG92hlckeIcXNmxfpm0oV18Rao3fo7tRJxT6GyeTGQfQ8c1HnsTL4ds8pGVXagx0dd4kNwcbySXvecgjA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEOalG8/ngp5fH14Ekn4yHK0z15nDZjDqDoov3rhGxEN9uMN1cS
	EJgu+nsMyD/m9xzXC2nuo86Z23IiAqVlC+OHqJ4tPyDXNxi85tsHNgUc
X-Gm-Gg: AZFdTZcYNSjuFJK0oor2uBOttlL1Y1v9z7qJFSNt52GkeGyFyNa4TpgEDxtoLWyMizm
	Mk7ys4+/jo88bPgLuDroGcO71FNCSwVqF9SecsZh2aaJTH+b5Ou67P31VcC+LnTX+/QIUGhzbiM
	Zp+eQK3ukqUr2nf+0AndMwwRD+g4q3wxIbrluALDcE1v/V1RUxW6DvHNyVtomDz2ttQmftAWHj0
	WcDO+3R+nQ/j/61HR3wNWD5AP5bQZe4PzCeIfT5bGLloNMOFh9vsQIyCw7odKsAffjW4XG9QngZ
	DH4It5d3CVySIkicsTkRvOPIAfB7j02XtXG96mG2b2REIUSnEBRMVWWhexWR5eK4w2dWGtw38UY
	PS6Fo/miRFiDzFUUMFTEpW5QA/dczm+x51K6MfHc/AlcWGrDQss67wfC5BAfw6fCWiq955YXjbQ
	v9CfHKFeQpeGbQA1bBSbeR5NN+6J1+bzsdKVlldYUl0fbKjji6UQUiIbpy9VFhzoyDAtYuaQr4L
	R23Z+PDwIjGaVq6c3Y/5O7uDx7KKLt5oKC8ZhbIb20Hk7pDlGdP5FMqc5lkhiyE8/uyIERR0RQG
	pB5SzkmAdpU356IGQa/wqbBZQbFrmARXXkpHylSe/XqqMFmEDqiI5LYr1Oxsl4eZpwFIZgYw
X-Received: by 2002:a17:902:e552:b0:2e9:8ef0:cf6c with SMTP id d9443c01a7336-2f49f544ca4mr44152765ad.26.1797202779478;
        Sun, 13 Dec 2026 14:59:39 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.223.142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d6137esm24506875ad.1.2026.12.13.14.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:59:38 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: gregkh@linuxfoundation.org,
	sudipm.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com
Cc: linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org,
	Prapti Patra <prpatra1782@gmail.com>
Subject: [PATCH] staging: sm750fb: remove unused info field from struct lynxfb_par
Date: Sun, 13 Dec 2026 22:59:17 +0000
Message-ID: <20261213225918.14744-1-prpatra1782@gmail.com>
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

The info member of struct lynxfb_par is assigned once in
lynxfb_set_fbinfo() but never read anywhere in the driver. The
fb_info is always reached through the function arguments instead.

Remove the field and its only assignment.

No functional change.

Signed-off-by: Prapti Patra <prpatra1782@gmail.com>
---
 drivers/staging/sm750fb/sm750.c | 3 ---
 drivers/staging/sm750fb/sm750.h | 1 -
 2 files changed, 4 deletions(-)

diff --git a/drivers/staging/sm750fb/sm750.c b/drivers/staging/sm750fb/sm750.c
index 8a00804b3d13..5fee8e3ada9f 100644
--- a/drivers/staging/sm750fb/sm750.c
+++ b/drivers/staging/sm750fb/sm750.c
@@ -770,9 +770,6 @@ static int lynxfb_set_fbinfo(struct fb_info *info, int index)
 			break;
 	}
 
-	/* set par */
-	par->info = info;
-
 	/* set info */
 	line_length = ALIGN((var->xres_virtual * var->bits_per_pixel / 8),
 			    crtc->line_pad);
diff --git a/drivers/staging/sm750fb/sm750.h b/drivers/staging/sm750fb/sm750.h
index 32f58bd7b547..05aca64534f0 100644
--- a/drivers/staging/sm750fb/sm750.h
+++ b/drivers/staging/sm750fb/sm750.h
@@ -150,7 +150,6 @@ struct lynxfb_par {
 	unsigned int pseudo_palette[256];
 	struct lynxfb_crtc crtc;
 	struct lynxfb_output output;
-	struct fb_info *info;
 	struct sm750_dev *dev;
 };
 
-- 
2.43.0

