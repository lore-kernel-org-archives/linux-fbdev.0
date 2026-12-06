Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592347;
	b=ix6pHB8MLkEKIdmxtV/dg7EHXIH6+kdHnmwYvXzelPHL5DshnYkcDS2m+gvrmiu1GVz4
	 1KH1HIm/5XxtILsrJ4xlPRJYcGWhuf5jjXn/7IH6VsVj2LR6iqx8alJDEj6uaSHza3ZzN
	 zJ5yz//io+cBEKQlk/E8CcVhTq6uQMXxt5KK8MJMzSXiijhycJao+q2ExJ9c1wCr/rjpU
	 wyLGBbvjyZcacJaWFATiJeI4np92jyGgjYqZEFmV/DJgkwsFgi2i6kYkVBiiS7xZ57vrp
	 BfPQI1oGlA5pH6ObWXW0C4eTceaxGesgtLBx4HcIRBtwX8eXhEqrcmLbAvhVywoNfoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VvzBHZ6NOkL9MPg16g0ZfzKSjEvw2jOB70ltWRgGHCQ=;
	b=Yd8FdHSClQqlvX1GZ5Lw3zRxxR2Mbc/0qA9IAKtv2yUbo3F2PzwRIY+PQ2Zwslrh2j2F
	 Vc03C2eMHFTM2wmaF5NPRNIc1COqabwf9xGcykV87o0suwBl9M3Ia8RbBhC+1p3pwLpJW
	 uI6r9QhCGUfvGgDeMiPuLPT3mKCt6rJdX5LQyIDH5R1ObM0cmaQIFowEXF+9gEWSZ6wJ1
	 lutAC3SHb1q8HbAVY87/mJn/vC1xvVgYb9Tp4u4O03MKd9g7btsf+ojf4Yt6YS9991Yy/
	 7QpMfhYjHrzg3RZUeRzxJKblYbVZcxBBVvweE7ncTdEw9vtOP8quEJOU/IGN2xsfI9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPDCWus1;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2F3606A31F
	for <linux-fbdev@vger.kernel.org>; Sun,  6 Dec 2026 21:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B2F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPDCWus1
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491971ac844so2357162f8f.2
        for <linux-fbdev@vger.kernel.org>; Sun, 06 Dec 2026 13:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796592346; x=1797197146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VvzBHZ6NOkL9MPg16g0ZfzKSjEvw2jOB70ltWRgGHCQ=;
        b=wPDCWus1+4I6X3aAeCyZR1PDz6MkCZZ3Js5SVEAE8WU1lJBvLM9p+5r7SzoVLSPm1j
         CoU0NcAOFBn7xbLlWueKl7rzUxi1XNs48Ul6pTwrpyU9eWlpdGLGpxNxc3UkChi6jhfQ
         /FQVhVfEaefAJIus4uxx7jnrqXOjTg7Ltd/F+V3I5uVyuxmb13UTCYAPhnUOCcuqPtgn
         D32CGQO/zxSm3VSNhtMUNWtfXLlOVnJpChxIl8YrbA1iSUUNmcKGQ1nFV/zkoiqDzo8e
         TcjrRZTbrQuIfcw9zhTDymI9EETJbe5diYU3vL5mQRg1qYVl19cE8yZZB/x0trWHafpx
         CPnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592346; x=1797197146;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvzBHZ6NOkL9MPg16g0ZfzKSjEvw2jOB70ltWRgGHCQ=;
        b=FKhBRM9MEAKOKOyJ5h7/A3XQAFT4BkEPuLHj3XGB6JNOT9oK38Ca0U/BJuRnhVNS11
         CSOIxcYWkWN76iA5J8hNNkw9GExwfHc/93QeBS6OoR+WwNRp/+g+r7kZjwJ/8Tp9M627
         HXA75DARlPdo7BkdrZAsm29Oco92xmIOF1kTwGBp2blXaG96aeU5Mow7twvVDOCFtgU/
         yqbHew/cpJO+JaASIPkxzy4VYtWFhNLJpVVMBJZvVhkb1XPsUKEiIZe9scbk7838gCvD
         QxLBk7xpQsfyMs8YBDMJWtSzCWF0d9pK2i/ijPiOqC+enGQrpaVW3ajuolhoiHIngvtA
         Jtcw==
X-Forwarded-Encrypted: i=1; AL+hErF015g/IXlASY5e/AWM9IWcLQaHOYvQbNYr1yB86o8+lujrlLQHJgOFjyam/d9Z/PkYTAUMaL2K+J09hw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFLXymoAUgm8tl0u3xr5Gmy3ELxbAyC6xTR+cItHrVItMgREsvg
	c4aasdbHwaJqtzIGDK0xhZABcu1FPXdtLpAHkLop8Q9bb2ZaSpbS0/0N
X-Gm-Gg: AZFdTZf3NXs0efyx/02Qm3pGWp/rjuLeK4FOmwtl2ATnj0iQWnsRowf/n6gJeuA/9ly
	JwvbXLA9qdjT3gPDygqgiV/+TtKR5W6vBPRJxj4clNBMSVqf2xJZ2kDl8SkOVXjwcFncLdLWmmF
	qaQSQSPG6PJ8PiZlJhxKs3jaUbhdOjmy9YNZ6msUSjLaeviqKOMOYIHFYz6LMfu1ZBkUigNstsC
	G0gCNPGh5nm8FEWLQ67idd9rTRAvyBrBH9Uvnv/Oo+7hvokRn4bT7K16sl3c9zzfAHzHTp2yH0h
	OjmSdXY4mMANjmsaKs68rpcc//TMZSmUsJQQtfMB1qjTE2Z2YW6MCdRbRd69nELIvEgOKV8X6St
	WiPD9hXNH7BWGomnksl4Jk4VHT32MkjFGRIBc0pOR8UrVxjDr3Hen39ehC+NttpYzNAZVqOAOyu
	qjmwO0xhILYSqjCX8AMPO8PL/drpOLd+vb6xScVD4c6E/uaTAEDghOZmtQzUdRA49w4oIcZ7gWo
	ltm0qdoRnpX7keFnYxkwU8IyaS6ca1N2sP+PGVL/xZCIca6pnJR1tAw2oLj1a8Td9CQ3e7RED9E
	ghTIYd97K/Y+dtxsAa51WRLXauixb7HsYbWOLrCuPtukYJVmdBjkPNCTUnmm43MMiA4PMALpwq6
	ju3wYCCf3PGgQLaT/Y+nlhtup3w==
X-Received: by 2002:a5d:5847:0:b0:48e:870:7791 with SMTP id ffacd0b85a97d-4d1ea1d5a56mr18855903f8f.26.1796592345480;
        Sun, 06 Dec 2026 13:25:45 -0800 (PST)
Received: from localhost.localdomain (55.red-83-35-21.dynamicip.rima-tde.net. [83.35.21.55])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm20031651f8f.59.2026.12.06.13.25.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:25:44 -0800 (PST)
From: Antonio Arias <antonio.arias@gmail.com>
To: Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev
Cc: Antonio Arias <antonio.arias@gmail.com>
Subject: [PATCH] staging: sm750fb: remove unused v_cursor field
Date: Sun,  6 Dec 2026 21:11:59 +0000
Message-ID: <20261206211226.40162-1-antonio.arias@gmail.com>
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

The v_cursor field of struct lynxfb_crtc is never assigned or read.

This is part of the "refine the code and remove unused code" item
in drivers/staging/sm750fb/TODO.

No functional change.

Signed-off-by: Antonio Arias <antonio.arias@gmail.com>
---
Compile-tested only; no SM750 hardware available.

I am working on my first contribution, I appreciate any feedback, thanks!
---
 drivers/staging/sm750fb/sm750.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/staging/sm750fb/sm750.h b/drivers/staging/sm750fb/sm750.h
index 32f58bd7b547..e6dbaa153120 100644
--- a/drivers/staging/sm750fb/sm750.h
+++ b/drivers/staging/sm750fb/sm750.h
@@ -110,7 +110,6 @@ struct lynx_cursor {
 };
 
 struct lynxfb_crtc {
-	unsigned char __iomem *v_cursor; /* virtual address of cursor */
 	unsigned char __iomem *v_screen; /* virtual address of on_screen */
 	int o_screen; /* onscreen address offset in vidmem */
 	int channel;/* which channel this crtc stands for*/
-- 
2.47.3

