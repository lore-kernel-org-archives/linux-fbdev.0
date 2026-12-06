Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572157;
	b=r4cqod+SjI3G23L6/0QyYLmAeFT8acy7EPuBqH1ed62NjsoOdbdSsikzFjKiwfmrEVEv
	 7EHp2pRV4sk53FtmwB2jScP5VkRKYCBblfUBQCt05g2ZD8AVoMw3XJRU/sx2FASfqMKCa
	 Wkr8Q6ROFDBrmvd5lbFEpTp9mzyDo5tzRtjUATHA/jr9cIwHnUMYkN3OIef+nJYYWJzg6
	 CxI0SpnHEmRwwfffMo2AWSx4crKuzLCX6CL7sKJqur0vZq3a7jyPOBfsVhwUO1HPxTkuA
	 HVdeOJz4AcTeFaNXVsYDjrsli+WTeDd3qLPkNYaB19FmUGR39CyQE0iMHv4usOTVw9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QCScOkNxLLmxGdI6h0NYobSrkWfisE5mcF8BqMOZur8=;
	b=ClwHOMHPANPsYiLmVKA/OjT4OqsfVgJ1gqwVVTSfdTeh8Qqga3U7gkCfCO5c3sNH6kHr
	 Fi8sk0NxmRf4FbBHW/xvIbxCErJtLe0vF+0b/LAMGvwSqeNcmYZ+chNjLRlp2SlYQCcTp
	 PXH55PAMizNWcvlVjx1vvozHrNsYrcuQRFdA+fQL2DATdJtKrulY0vO2DP/LPI3vSpFV3
	 xlDdtP+s7v+lbkXmNzA3qCEkFYp1T/Fu50irNBv3RV5m+toVCNJsPAe8EdRjI4pd5lvhb
	 wbDj/ZBpX6nmuI8W6VQXjeVU4vj0RFCRqV6kCBbC3I7vLz5ACNY9PenoHAnBqIOQRXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1Zy4zDs;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88A7606A321
	for <linux-fbdev@vger.kernel.org>; Sun,  6 Dec 2026 15:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D88A7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1Zy4zDs
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a3c08d6928so3763203c88.0
        for <linux-fbdev@vger.kernel.org>; Sun, 06 Dec 2026 07:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572156; x=1797176956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QCScOkNxLLmxGdI6h0NYobSrkWfisE5mcF8BqMOZur8=;
        b=y1Zy4zDs/o/7LaGvy+advLs4QdWnsi2wXbhTrHQVp4GQ/FwjBcwz/qTXNqPYuPjKfV
         031IwwO10VnsuBg0zuqANJdD+wt0ghmjrtE5u/Cm3w3eNABbNH846+1cTxBh6EtcPjho
         q6R01BI6n+r+j8h2UW4ONrylaocJSd4+NMgvGb9RM+vqqXPNz5nySEjIPSHQMaGmhp7L
         dqZ0c12+3IbTZsn3yBNzQirW1AyIxp5HXLISKPYYIs990ErK1/22TBgatqR8hqFuWqQQ
         5ewKa38hQMIUguGfrOORsKDkDhlu03jfHpkoqCY8Vnfimhj+6YkzmXt00dJmRATJuPfd
         tNyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572156; x=1797176956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCScOkNxLLmxGdI6h0NYobSrkWfisE5mcF8BqMOZur8=;
        b=STxbHAzy0jbjXVcGFJtfg+yj0a5N/uxlnU7MHQIG0tQ+i7Bs3KiIxp+kYGFsgD/QzK
         mxdyvxyUJnbqlZYZCCIaD/cbmcPdI8TzXd0zhMAyG/pgzgeAOpAc2lbxVVwcm3oL+46D
         K1SgPgODFZZHKUlJpZ+nMvP7Ux3wyirQ1rl+2BsoWGxjZggWp4TmZ02am5Si7YX4K/lP
         /do398yHoEicRhg70W8lWFPoMbZD+omRwnx0nwmrCpEob/bAA/LyoboqO31rRx/z3glZ
         EhSGJuSUFHRrF9afBNc9ygb6oqKxAl7R3bRyHUJyXZmYYlxjKqE1QuRujREgFHHbCtCV
         mzpA==
X-Forwarded-Encrypted: i=1; AL+hErGoM9whney/1yMC5PYi1mbZ+ffwrcJ5mVhLSqo8MY68NqoMFPZw3tgSDmAte63uCt0cYzy9GkaFpNm6Pw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/e8Shp6mhOMOOjQgULMbcttuAZ3vbmC9b3zJq0jldwlswGM4N8
	N8yV5pE0z9l7SbCFp2X4pxgJvzfRuA2CUs/yUtuDcc00beYwqmuHRu3G
X-Gm-Gg: AZFdTZcKpxoO0u/pXMM/gAFoXaCRSVTWCFB3M9rG4A4qoW/ECFMe4cnxEJNwa61TJwd
	+1eWgva6ICkv1tToYwPwRXtQDvmlt/wECvpZZoIGxNpxrgAXBjzvRy2TjObgECeT27mf2839Eal
	4S86jyjVev5wwui2EpYm3FPvCPpUXHfxvhLKdXCBNjRlHf/0YE6HR9v7i0D6kZ9uJsNiK1mthas
	L1UD/crtEzqprXCrWGc8Lukqp+5mIbYigtPuvOo2USLt2DBIwbnk85ESOXGAFhTP7OmmSZtPGhj
	VYP06tMoh4PrvNNMnHFKKakW9noZBuD9Gm/H5IbUu93rJxnD//P7kERTwqKrXlxv+dp1odYejbo
	Pq1+Wp8xGxCy5tyGPkUTIPjQziWWWo1cj/rqFIyyBLfEMafeNSdlFLNkXvUQ5rCwvt+xxsXy1hH
	eRGxN0HPFC0+lMBWi1T8NXCTEwH2hp3Y8RTeeLdk18eLsQ7pNdLYLZORvA14OSaosUPz5doA4S1
	LQ+v6L7mGJRP5gWcp3E6lzwVrQv4+LFUAwa5CELHOQYMKcP8HXAZo1CdJsSKjMjE36RJlHF5KWr
	N0YrTgqYl1ScZo1FTxzwOA9hq6DdQojFSX5U5Pemfavq23EiU9EMXQ==
X-Received: by 2002:a05:701a:c9dd:10b0:1af:16c4:d06b with SMTP id a92af1059eb24-1b5d71035b9mr7310937c88.10.1796572155876;
        Sun, 06 Dec 2026 07:49:15 -0800 (PST)
Received: from localhost.localdomain ([106.213.86.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm25674480c88.15.2026.12.06.07.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:49:15 -0800 (PST)
From: himanshu bakshi <himanshu.bakshi478@gmail.com>
To: andy@kernel.org,
	gregkh@linuxfoundation.org
Cc: dennylin0707@gmail.com,
	cenzhang@linux.microsoft.com,
	dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Subject: [PATCH] staging: fbtft: remove macro trailing semicolon
Date: Sun,  6 Dec 2026 21:18:59 +0530
Message-ID: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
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

From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>

Remove trailing semicolons from macros and address checkpatch warning.

Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
---
Testing:
- Compile tested only
---
 drivers/staging/fbtft/fbtft.h | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/staging/fbtft/fbtft.h b/drivers/staging/fbtft/fbtft.h
index 40a7567df1eb..dceadf052d64 100644
--- a/drivers/staging/fbtft/fbtft.h
+++ b/drivers/staging/fbtft/fbtft.h
@@ -277,7 +277,7 @@ static const struct of_device_id dt_ids[] = {					\
 	{ .compatible = _compatible },						\
 	{},									\
 };										\
-MODULE_DEVICE_TABLE(of, dt_ids);
+MODULE_DEVICE_TABLE(of, dt_ids)
 
 #define FBTFT_SPI_DRIVER(_name, _compatible, _display, _spi_ids)		\
 										\
@@ -301,7 +301,7 @@ static struct spi_driver fbtft_driver_spi_driver = {				\
 	.id_table = _spi_ids,							\
 	.probe = fbtft_driver_probe_spi,					\
 	.remove = fbtft_driver_remove_spi,					\
-};
+}
 
 #define FBTFT_REGISTER_DRIVER(_name, _compatible, _display)                \
 									   \
@@ -317,9 +317,9 @@ static void fbtft_driver_remove_pdev(struct platform_device *pdev)	   \
 	fbtft_remove_common(&pdev->dev, info);                             \
 }                                                                          \
 									   \
-FBTFT_DT_TABLE(_compatible)						   \
+FBTFT_DT_TABLE(_compatible);						   \
 									   \
-FBTFT_SPI_DRIVER(_name, _compatible, _display, NULL)			   \
+FBTFT_SPI_DRIVER(_name, _compatible, _display, NULL);			   \
 									   \
 static struct platform_driver fbtft_driver_platform_driver = {             \
 	.driver = {                                                        \
@@ -351,11 +351,11 @@ static void __exit fbtft_driver_module_exit(void)                          \
 }                                                                          \
 									   \
 module_init(fbtft_driver_module_init);                                     \
-module_exit(fbtft_driver_module_exit);
+module_exit(fbtft_driver_module_exit)
 
 #define FBTFT_REGISTER_SPI_DRIVER(_name, _comp_vend, _comp_dev, _display)	\
 										\
-FBTFT_DT_TABLE(_comp_vend "," _comp_dev)					\
+FBTFT_DT_TABLE(_comp_vend "," _comp_dev);					\
 										\
 static const struct spi_device_id spi_ids[] = {					\
 	{ .name = _comp_dev },							\
@@ -363,9 +363,9 @@ static const struct spi_device_id spi_ids[] = {					\
 };										\
 MODULE_DEVICE_TABLE(spi, spi_ids);						\
 										\
-FBTFT_SPI_DRIVER(_name, _comp_vend "," _comp_dev, _display, spi_ids)		\
+FBTFT_SPI_DRIVER(_name, _comp_vend "," _comp_dev, _display, spi_ids);		\
 										\
-module_spi_driver(fbtft_driver_spi_driver);
+module_spi_driver(fbtft_driver_spi_driver)
 
 /* Debug macros */
 
-- 
2.56.1

