Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798380131;
	b=lV/7ghjuBaSs1vBavLNBEShh6OR+OCQwzmWT9RBa1RHeH4mQf29Dqy5v2Qc3xYgL0zwz
	 RBbg/11JcawIsZnvaBdqZ+AAyMKeai+TlA8fFC4GY8qhLIGf5FGXwpWEbYh01rpCbhFIM
	 qV8e7wra3sPqZc18YVm9MYL/mPenvYPMc0j7bL3J+knIcF7g8sd6cLMQvI+DwuMBfgtLn
	 hChjx+gk7PJnXF6w4OTinCaLIMOJSDNyjX/aD81VH83tYqWb1AvtN9j4jcqmJKAur5e/k
	 svQU14UAHKNcXGjPE8b1bv/S6L1H6fsxzT9ttvV1pR2vibsHfUK84TdTw1wEukOnJKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798380131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=L8NDOynLLhbMBUCTf3rNPBoOrDLEqD/ZLEL9qf/9pJQ=;
	b=NJbay/A19SIl4T4+VdicgTQxRYg2kWmXFIwLJwxDEdep6p+8ANxyxU3sfwyeFams6bo2
	 Wwgca3oVbj00curj5OFiEeXkAOZ08Z8VCLqubNui0J4k7x2LsVxIYHfXJFqA1UbcrLXXY
	 RMnmCgSl+f+9L69yJLFhmWxXsIDHBRe16x87VRbLSHmh2w8qNabUDeo32SbmnvS7PWHGe
	 X0oGkefxc7onN5qMTPlzIIiT/vYJJINoDIYTFhAZ0hC9MRUijAm9nVev4FI+r7pYqfERz
	 7KZ0xLao8zO7CbRFdtq1E7eVhzwi24k5/ebw6YnPnPy3+1NKLYLXrDVPrlQYPKlZ5fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awCPbVPI;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13832606A31A
	for <linux-fbdev@vger.kernel.org>; Sun, 27 Dec 2026 14:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13832606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awCPbVPI
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso32131705e9.0
        for <linux-fbdev@vger.kernel.org>; Sun, 27 Dec 2026 06:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798380129; x=1798984929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L8NDOynLLhbMBUCTf3rNPBoOrDLEqD/ZLEL9qf/9pJQ=;
        b=awCPbVPIvglQaPr9knJCjIFTltFI3owG74+qGQz6AlLl/WHoT9vq/i6zgZjWMTSwPd
         2rr5KlSkqfobvEEScmoS7eTvOylFvQARBbAsr30MntVEY0ajQ47WsgmxqeZv6gzDKpl3
         DX0jbZUfefc6NTA2uTZkSKkaBLV6WDkNq9fgtE5Wgc38MLiyV8MS0TvLmo7yblDqoRB5
         JvcV4vREbUJJXEGVHhVtZDxg2zeUsuXaJ3uXCELNZIpk7c9na5Brhcuq+0dVjjs6J21h
         X0UtMDoAEqcwXW7j3ifpB7f69UGWG1RmdihV99nkq1jO2A6oVal/uIP2TPOC+rbOyj6F
         9mgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798380129; x=1798984929;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L8NDOynLLhbMBUCTf3rNPBoOrDLEqD/ZLEL9qf/9pJQ=;
        b=Nvxkk+P7OI2VR4ED1bF1uKbH7HdCx8EagLNQGSbqT417NAqyDdSxVk+/ywuxg76JzI
         eSqKjrszqChMIqVpBqQuVj+0VAqMX1Oi/zGCvl4080zUqkP3kjeMIsaBvCk6JwkjJ2nd
         m8Wmm3LR3QoTRUUO1sNR3JZlxizW8zbamiL2czTj5d4Cv6FG3M5eu6Qk0c38eQGoAOoV
         AdXGh9Ov2f7qmZIqWn5vgsOxGWHNqcL/T2JD8Q9EfNEf1FLBvXl2TShD/aauLQM9CuCh
         yEFvNUKhSNbpKty8rAarf7DNar8O7+Ox5qOMOqRoH4kjDcbbDkp+uY8gTVi18pXHQD8b
         QpwA==
X-Forwarded-Encrypted: i=1; AL+hErG8Rzw9oMiMG1gD2C1t253Q/zJ42JGQrzTXuW1xDx02Jg9SnKnjx+JTb71s46GA3pfUABaIKwn2Pyze6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uG+6ahp3CoU5kNFjiMfLHwVc7JrGMBbJ2QZZFfrSnnRkSmZpr48
	dNVRWZGu118Ul3breBSC7E+hQ5ldeLPmCdCSuNRy2uToQnRZM9QRdRgl
X-Gm-Gg: AZFdTZcoURdyfU7Nt/Q30WbSAApdOmA4Tj1RV2U4JXA0zDaX9h4tOw6akKVgwFio73P
	ZPkun9CXkLzOAzNvNN5k8NM3BjxypA1AErIhLaP5Yv1dpYUWcdu8alUvhAV0qOHUR5niTDJHPNZ
	bbcPgRH9m0GOdnkYoCVmh+hvXhJL7H9ugBIUnP1itwONHPro6oAOb2nvhUM2UbJEEyt+v25BSiw
	Z2aCKsLp7gEhGgYahIaEIDlWtNp0TJ8RPzf3ufVx0O0BVYdp+Z3inGRFgvYPCYHlH2ep+1Y6ULG
	5BRsHvtSQ+Bc1THdstfYwGTcs7OkzBmP6+1GEVR38ztb6UijoqbHGdzCdVpB90OfPDulQnE3pnI
	yDLvYwQAOqeLElgi6zwRXQn4dnu+dwMaxOvCXsvKKG6kLmr4d4GORFpU+iUjL7QL2hI5qPfF87T
	BwW1Sj/EkJ2+7SUBNlz/DeDmp/XIckvufH27AfGKVl7iOvW0OKs5B+D2jkTRrcEHpf6VgkdCB/t
	kJTQx9uekB46j/d/6Tz1njiBULv/FNFSDHllMBrIqdRayYBzYF4kstHWxL24+B8mR+BYQ1a1AA7
	NRsQCx0cUpN2nL9p6N9ZoH/zEsH6NGFdSJj3ZE260AfzuJlr30wXacJpNRG9uJWtDanXFro+f2E
	nKal/2al/Qd1ZL+Ffv3H6
X-Received: by 2002:a05:600c:3111:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bdcf8c1317mr275632595e9.35.1798380129479;
        Sun, 27 Dec 2026 06:02:09 -0800 (PST)
Received: from [192.168.1.119] (189-117-107-89.kamensktel.ru. [89.107.117.189])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm402038775e9.1.2026.12.27.06.02.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 06:02:08 -0800 (PST)
Message-ID: <d2356544-c1b9-43ba-8d0f-8fd0304ffe40@gmail.com>
Date: Sun, 27 Dec 2026 19:02:06 +0500
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: ru
To: Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev
From: Nikita Rusakov <nrusakov079@gmail.com>
Subject: [PATCH] staging: fbtft: drop unused argument from FBTFT_SPI_DRIVER()
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The _compatible argument of the FBTFT_SPI_DRIVER() macro is never
referenced in its body, because the OF device ID table is defined
separately by FBTFT_DT_TABLE() in both callers.

Remove the unused parameter from the macro definition and its two
call sites (FBTFT_REGISTER_DRIVER() and FBTFT_REGISTER_SPI_DRIVER())
to simplify the interface and resolve the checkpatch.pl warning about
an unused macro argument.

Signed-off-by: Nikita Rusakov <nrusakov079@gmail.com>
---
 drivers/staging/fbtft/fbtft.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/fbtft/fbtft.h b/drivers/staging/fbtft/fbtft.h
index 9a9c68b703..7ad3d0299a 100644
--- a/drivers/staging/fbtft/fbtft.h
+++ b/drivers/staging/fbtft/fbtft.h
@@ -279,7 +279,7 @@ static const struct of_device_id dt_ids[] = {					\
 };										\
 MODULE_DEVICE_TABLE(of, dt_ids)
 
-#define FBTFT_SPI_DRIVER(_name, _compatible, _display, _spi_ids)		\
+#define FBTFT_SPI_DRIVER(_name, _display, _spi_ids)				\
 										\
 static int fbtft_driver_probe_spi(struct spi_device *spi)			\
 {										\
@@ -319,7 +319,7 @@ static void fbtft_driver_remove_pdev(struct platform_device *pdev)	   \
 									   \
 FBTFT_DT_TABLE(_compatible);						   \
 									   \
-FBTFT_SPI_DRIVER(_name, _compatible, _display, NULL);			   \
+FBTFT_SPI_DRIVER(_name, _display, NULL);				   \
 									   \
 static struct platform_driver fbtft_driver_platform_driver = {             \
 	.driver = {                                                        \
@@ -363,7 +363,7 @@ static const struct spi_device_id spi_ids[] = {					\
 };										\
 MODULE_DEVICE_TABLE(spi, spi_ids);						\
 										\
-FBTFT_SPI_DRIVER(_name, _comp_vend "," _comp_dev, _display, spi_ids);		\
+FBTFT_SPI_DRIVER(_name, _display, spi_ids);					\
 										\
 module_spi_driver(fbtft_driver_spi_driver)
 
-- 
2.39.2 (Apple Git-143)

