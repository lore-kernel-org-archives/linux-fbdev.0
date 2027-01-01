Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829904;
	b=cdRgBemQPaPkSyyJHVhO/M+MgsW89IRnD60xhqCO3bhSX5h4D03XhZcTcTI9VblgSaFv
	 PtghdTafLeFVYuACVHmftggZSh3/GcXvlCzF2USAWJama3/V0XjsTRxH+NEVPOJfdFDTa
	 n3BRG3vk9rhploTVvqFtM932tSIlpVf8xQcTDInI2GOR1XBr0Gsoqv/VevBwiJQCdncLM
	 Ppv6O2CU96wZVnHh3ni7V3Xf7HF3uiprHYoP8Cg4DN7thagaxMtp3BYXrv25HLZ7nPEbN
	 MZazp81hK1zoDpejBfgQRdsIKUeyXDOR2GtDkLdG/hZN8HccV6SzXwyZZNDBBbbTwFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1au+DuwVt+9UCBL6zebfdiPIzERIrJqNKjVoSyXEdfI=;
	b=FmmNv+G9AAhLh3McwcbvWboqo+u6+olr5GVWhZkcUFlEVApADt6U+TvT0zKllLAJheAr
	 eO2ip+hP7sRWXt4lRMdBTIqFocl/FLKO13XI7SdkJJxto9JM/hoQkRF9vff+6XoNMYdpV
	 VcsusZYgLKZ3pLhWQCPCo/2xULiHVOysTKvg/rp8BQUEqUFSS/+L+57yrmPL3670+Ae4E
	 kax+mj8AKGP4J52PSqz9LvnVreMFic5OuTkjS6qtSbM4V0diYIelUZEKI/ZPnrZw91Ltv
	 GzUWUZsijsiFO0bItOXYlYQR8OGNV2Lwy+YWczVB2hZSSYPgnSwRADdHtqL9nBL5W4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEU10I0S;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181BC606A683
	for <linux-fbdev@vger.kernel.org>; Fri,  1 Jan 2027 18:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 181BC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEU10I0S
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso63668695e9.3
        for <linux-fbdev@vger.kernel.org>; Fri, 01 Jan 2027 10:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798829902; x=1799434702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1au+DuwVt+9UCBL6zebfdiPIzERIrJqNKjVoSyXEdfI=;
        b=aEU10I0S6t8su3qBQwVS1LJIqEf2xeMzLtRpmoxxIeN1+hjp8HGx4YvF91f0xsBwBi
         WHb4IYf9agncvgrVfStbw5nrtgzc4RcW0MytcaD4bXDyIT1u3MgWQ3pU3Z6ZVdGjiuXa
         /z/LZcpuaIt0CKwLuVM5XU5D0vthj9IPVJnrCA9HdVrhcqAmkmT2wZbZLlVT8Wy3hAWo
         hyRPri64c1l/KkPm8CrDtUtWLwkBJr8VcPXeE4UrMQDPes41e4dT0nhvTMHDEp7QaDwt
         FQmbH36aiInxalNvob7cXHhVAiUwCU5a9EUvXhrupDp4n0yJV05V9JdWjNFa8whrl9cb
         ZsgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798829902; x=1799434702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1au+DuwVt+9UCBL6zebfdiPIzERIrJqNKjVoSyXEdfI=;
        b=KWRYWHGDSZs7dLRXHVFhGHpT0ELEhW2YyTuVd5B1dHBI3eYdaCAIw/16SS6vF5xe1D
         1cdtuWqMY70dr+854WGEDlkb6C8dhFsSMk4keP4TNVxBuxueIaqKgegaaxHsNCn9wJec
         fSrDD/ydp08aLx4kzOKR5SXtHiGZBmY0sZsc3xeAMGtsbsCxuF1r9tTOZzxip2Krcz30
         18oWOU5fmg1G7YCgsw/jwcyC1zdIZEcdweoNcVwX3jtcTpux+xRXpomxqphQhoXd2/Am
         dtARtxrx5THKqLNpbSLRf/MrctJr1w3IWpA6lWB+qhhrvxtsXQN0awO0vwyHFeFd8PRP
         mSeA==
X-Forwarded-Encrypted: i=1; AL+hErGDoBP/1ueHrPkITiggvM0A74lf/CghjgiQMabCdYl/T23319y42q+OiwaYsro4o99/bLxzND75qavJnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHTLBx3ax2AiU0FJfsIMsA3JQjEO2XiW+0pT+HfsBv8W4fmqGu0
	OLffsUyal9y2FGGqVJE6hLv5vrfr33kRN7w7onDoXqohxfFAKbfgUCA4
X-Gm-Gg: AZFdTZdoZ10+ekaWheKjje8D0c3aA63VHlkhouvdFrYj/ZYAPTzitX6uE6dwqGKK4XY
	hP2yR+5iwlQ00nGHZ7wacxQOehgfHaa/NY9IFk7HYWkpv/PuvU9lhy83O/9p3yObOJfVmvzWIwA
	WbDnMU/LDjfD9cGqlKGIGxFndLkJ3qW6PUak0V9OtU1LiBQD4rJndRltmsjPc1SYSzE2+c3KCli
	H3HvHneRExUP27XgCTFVcq/wTzdZeGIPXfQPRpuoEJBwiaIy373KwJVNgSQzCC2AnkRSRrdA3zu
	CvyLoHRvW2GQu7EaUAjKoOzPcucGUYroYfKpF9yFKFIM1S41wKGZgrUHR+Nsl3CoN+KywxsnFcD
	zrUv55vBoeXjXSPAQvyODe78z1SvwKUrpYSCzLFKznx0kdmS8cq8m1i0AH5xo4MONbaV7ubL+IV
	aoPtZo90njyyZkAFGr78tlQ1LZHyY6R1r5HFNmX8nGcXc3IXMdRm6KxVAqPTscEzdaC5P3Eayb6
	NfeoDF0XrUgjpen2nQkZcqtXrBYcKoDSWtZnYaIVWqlnJWFCbkQ2BW6iPVvxjF8wrmQLpA6Z+BD
	b7z7WaxfvstMcYMvAaBLKpZUdIJypMq9Z3nbCpppTsNdOVLRRCKDDWMad1rK/QJ5gYMbhj/guEj
	9UW+Sb6Rb95R2UIRM6AmcZ7R3xuGqwg16SOUoTMDEwDH0crq05/N8FoLgdzI/qNSKjvbYwhBAWM
	HDx4ckY+ywtl3BqbG0F4VC/JfEXO+ETVrCvj3YL7Ykqs6Ej4AbyXsf3lbr7XjaDJYodBjeUtI9E
	ASXUmIZGOX4aHdqQkI9q3TWJSvjOg==
X-Received: by 2002:a05:600c:524d:b0:4bd:83e3:2db4 with SMTP id 5b1f17b1804b1-4bdcf8cbf4bmr554660265e9.18.1798829902419;
        Fri, 01 Jan 2027 10:58:22 -0800 (PST)
Received: from localhost.localdomain (p200300f4af3bf000c813c5f2bfb2feb9.dip0.t-ipconnect.de. [2003:f4:af3b:f000:c813:c5f2:bfb2:feb9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm384603325e9.14.2027.01.01.10.58.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 10:58:22 -0800 (PST)
From: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
Subject: [PATCH 1/3] staging: fbtft: fb_tinylcd: fix alignment in init_display()
Date: Fri,  1 Jan 2027 19:57:03 +0100
Message-ID: <20270101185705.34878-2-adityadhruva2003@gmail.com>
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
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
index afa8f1c740c5..d58b1247262b 100644
--- a/drivers/staging/fbtft/fb_tinylcd.c
+++ b/drivers/staging/fbtft/fb_tinylcd.c
@@ -38,7 +38,7 @@ static int init_display(struct fbtft_par *par)
 	write_reg(par, 0xE5, 0x00);
 	write_reg(par, 0xF0, 0x36, 0xA5, 0x53);
 	write_reg(par, 0xE0, 0x00, 0x35, 0x33, 0x00, 0x00, 0x00,
-		       0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
+		  0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
 	write_reg(par, MIPI_DCS_SET_PIXEL_FORMAT, 0x55);
 	write_reg(par, MIPI_DCS_EXIT_SLEEP_MODE);
 	fsleep(250);
-- 
2.54.0 (Apple Git-157)

