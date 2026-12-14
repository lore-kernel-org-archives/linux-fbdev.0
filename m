Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289985;
	b=vNA6dtFRzdfg/D8rlqblPSrpRsCARbnXYQzUifT+36tpyxd/AsF+GyqK15RG4A9WSVKm
	 t+vvER3pRxajtBzfrVul4YePgzzgCIwOLV2Y3SjD2LokHN9cpLKxULHLc3um0F+5eOiZ8
	 tl/La6daQNLX7rozhwL/KC1cJyQWfFUZlXEJUWpzoy5xEijPPEuZlsz8QdF8fXGyErVX/
	 CmAw6KIJBjqwyN4wGlhO0eLyNY5CUzeXxJm91IRFVse5moE3fcsmO6QcB8ma3tyulY7sJ
	 q+/dY04ub2w6yjsvEw57S0VZln0EJwupNTSN0o+hVY2tpJ8Az1wmrL3ANNVM5wMwkCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AuG3+WEXILIohm0ExIY50lgDE1FmWHeZ23T99jy+S50=;
	b=FC7H6RzE89+FYqEWNZIqPWZTTdZz5tMvAMQDYK4qFiu+8v4LygY2zeFLzeL621zNl/iP
	 2gJya5pFV2/cO7OgIdY9h4kG6nhLtqLMOby9dTfFY8krVYiAcmoMmX5ChRKyUdQYQMSoE
	 GuDiqXHHg2gXYUGaixXKFxA3Ezti6n2Xmp7gVvEfYLdO96n1CprlwTxISVHkozwWROtKf
	 1vBGu/dKxI5GD/0FaVeNMLDJUCrkgZ/fva2gCV1GMNYZadf63nTKzkN3bOpXelA2jNy6w
	 q/liJKlgGWJd1Ic1bWv6U2ZfCzpM5Dk8HGcOcmOX3Z7jJ9bfY2U5QDS1CR3CzT+VXFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XxKAqwWd;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D806606A31F
	for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 23:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D806606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XxKAqwWd
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f45440bab6so1006105ad.0
        for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 15:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797289984; x=1797894784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AuG3+WEXILIohm0ExIY50lgDE1FmWHeZ23T99jy+S50=;
        b=XxKAqwWdpJFYsN3hnAflzWomv16mTGAtagRvE3o1axogwmzJnoOysKhXNQvdmDrSoS
         +ptIpIQdl+uciMC+K7gvVdVT/t4M9ISWOyBMFAFRFtZigpvx7yHOjlqpXR7ZUJDKTFnO
         4EhJcfev2qqinQsehQu+/TnQe5Rl0iOhUYxXVHsfFFCYri1c3FYuP0hUqRl+GQyG+gxg
         UQwknMYO1qmFU+JaqJofMIW2+eF5XINbKZ+Z/EL+b1+D220o4Mbq76Vzp6oNUwqztFPf
         PPwYo/lc56QkLx8QHrunFyD5x2UovZtWuuUb5w4VHW2qTWN4m6EQnNML00LWzW8pYrsr
         Jn1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289984; x=1797894784;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AuG3+WEXILIohm0ExIY50lgDE1FmWHeZ23T99jy+S50=;
        b=wpAIJ8+pSikurSJ4z/ZR5zJTTCxrHmGybDQqqYFxNiTrTbePP/yc2nhDcKm/3bCbyY
         TR6gdd7vhw3z43mT8iMI5jMveBIyHR7v865bErkZggooJfGEvSjEvTI+0+5uIz3Kjqt+
         1IzVFks0M5J2xZOn0pGWltl6I6R+AsEi5O4tXL0yENUi8DTRP/g7cs4wMibjRRw8dME4
         A8xYKX+u6PUDmgpzy+7CHCH1Zi3bDqYjLdNmXyg4ktAAUnLgGmkA5+O5C/AXhgiWwEKR
         D6njEH7LTqTIBbL735Pp/cygH4WY2O35XV/zuU/QOUsHGIAUlc41WmpCsHQl6QarjCaX
         P4aw==
X-Forwarded-Encrypted: i=1; AL+hErHHQYuIeiq3yWM4G9tf8MCY8FpcKrQSEmeHexIyRCxOMQDWFrrVQmN5LIFKqIodYMTal2xjfmayYdBbWg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDGePAhwY1Sp/2zTHtZP832GhEC6eLeRNBgPHF1cRw0W0sVw4d
	Y6RblFi92nRGOHZAr6OYG5ounQaQuEENd5oDxjFSCpVkCRRPrOYH4gPU
X-Gm-Gg: AZFdTZfg1lBYfe/cAiW+FhkmJnVGBT1W8vC4y61/iixy2B1EYHw8Xryn+JyVcHcUMH6
	LzeNWUIbZGaDSOtydX2Spad2Z/F34shMoMJi/PwQLrCC6CTOYkar8Ftt6lm0HazFhMGf2Jzdag+
	lVhgsJvelZSAmyLyYuikcUbbl8pROjW4hmH5sQHz30mF+WyxRJQ7Enbe3cl9Imh/rsZ7BKQYY0T
	NR9PJQeFDJJ8NAdNomjYgbphjduZmZ3PeWIfPUdOOVShqgxf5jp1txoBKmgv6h7v8sIgJ4D4Q1G
	/l41gTtL3kfLjVFRn72h4yx/+IEK0uS21ZHaEr8+X03KrSJY2kBlCMY7y2uEIXg0CgV7Tywru1t
	KcpS20HNdCOyAn4VMTVM/JGl/CaX3XGaMdmRx9Jv3q5pe2mKOJHD1/E80UeODh1Ha8GdNZaHj/2
	QWo0aVszrZ7arFX7ZCv/Mtp5/dBsPldvLdIe13EYYojCEe1IJEFW0DBbd7NYeg3mrChiUR1XGjk
	YRPHXXHfPViJPbmmaE+fs5nup+oVV3FcVH4BWoYcwvpFfHmUBFK+JCO1lVS4wf+XU4IgF9UuHNF
	K1JOmAUKaYRoM4bxTv2tQH5VpLnY8Zo1DdEpagvn2tWEY4Qf8lkn5DfkbAEZiJe7tOXXdnQIH5f
	eqHwgJRt/3Ve3hqIdZvWcdC/dfth+Yg9F
X-Received: by 2002:a17:902:d4ce:b0:2e6:5ef:abe9 with SMTP id d9443c01a7336-2f5046b4e40mr2906725ad.37.1797289984408;
        Mon, 14 Dec 2026 15:13:04 -0800 (PST)
Received: from archlinux.taildb3d7b.ts.net ([188.75.207.222])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f508588829sm886685ad.59.2026.12.14.15.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:13:04 -0800 (PST)
From: Matvey Poloskov <matvey.poloskov.dev@gmail.com>
To: Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Matvey Poloskov <matvey.poloskov.dev@gmail.com>,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH] staging: sm750fb: replace busy-wait loop with udelay() in sw_i2c_wait()
Date: Tue, 15 Dec 2026 08:12:53 +0900
Message-ID: <20261214231256.58043-1-matvey.poloskov.dev@gmail.com>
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

sw_i2c_wait() currently implements a delay using a loop with dummy
arithmetic on an unused variable 'tmp', which triggers a
-Wunused-but-set-variable warning and can be optimized away by the
compiler.

Replace the loop and obsolete comments with udelay(5) to ensure a
reliable delay for bit-banged I2C operations and fix the compiler
warning.

Signed-off-by: Matvey Poloskov <matvey.poloskov.dev@gmail.com>
---
 drivers/staging/sm750fb/ddk750_swi2c.c | 21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/drivers/staging/sm750fb/ddk750_swi2c.c b/drivers/staging/sm750fb/ddk750_swi2c.c
index e63f3b00ec4c..6de475304803 100644
--- a/drivers/staging/sm750fb/ddk750_swi2c.c
+++ b/drivers/staging/sm750fb/ddk750_swi2c.c
@@ -7,6 +7,8 @@
  *  implementation.
  */
 
+#include <linux/delay.h>
+
 #include "ddk750_chip.h"
 #include "ddk750_reg.h"
 #include "ddk750_swi2c.h"
@@ -80,24 +82,7 @@ static unsigned long sw_i2c_data_gpio_data_dir_reg = GPIO_DATA_DIRECTION;
  */
 static void sw_i2c_wait(void)
 {
-	/* find a bug:
-	 * peekIO method works well before suspend/resume
-	 * but after suspend, peekIO(0x3ce,0x61) & 0x10
-	 * always be non-zero,which makes the while loop
-	 * never finish.
-	 * use non-ultimate for loop below is safe
-	 */
-
-    /* Change wait algorithm to use PCI bus clock,
-     * it's more reliable than counter loop ..
-     * write 0x61 to 0x3ce and read from 0x3cf
-     */
-	int i, tmp;
-
-	for (i = 0; i < 600; i++) {
-		tmp = i;
-		tmp += i;
-	}
+	udelay(5);
 }
 
 /*
-- 
2.56.1

