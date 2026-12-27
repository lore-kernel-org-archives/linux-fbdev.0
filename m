Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798381759;
	b=Lh5N+zF3XLLhs8wbfadxdjkyisjlf7OqR7FXQfr+qqXOHQrKMh0lq5OLlydw4kyfo3sJ
	 W3TPPEp/mBDhPJTPB39ZrfGQkhRSRQCj78+8wYLWljrQwlhzojQf0cQ64MRD4gzmYzlFk
	 ZziX51Qwu+3m/CoXedZ1429cvS5cn+oalvV08bKVlGUJ1jT8re2RTGLP7r/iEfQsq9fcL
	 1kAebm4HUzRf+Ogikw1fyBnxuV6jlkncCtFB6lgPtMUT2XipwWBUwfwQ3pTc4CmWZ8ge8
	 ewEZd5UJU8L5XsvnhbsrdJi+g+IuQUBr+BZcLcCmQzCfdoK5kNkxuGR89cn7UTvAKaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798381759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=OcyR1t8j0zFiAdAjjyvVnZ8HzugccHNnWTVz+IhQop0=;
	b=nsHOcvzZi4D2bfF4cpSrIMDiP5py2ssygIN0MI5PmmK2s7DRnoqeBSvJ4F8O6eTp9E+Q
	 o0F2tIOIuEresqzPNM2Pi5w3EG/7/OfjIs738ilSjsh+ds3duSybAGU2OZmmxgBF3loyv
	 YIme5j8sH11/2Rps3uyNrQ/riGiPY116pzGH+gt7cvAN8fPRRy/iSBrx0CBGcw1dsgDzt
	 qfzVGYrNp3JaH2e/r2jjjpWl3rYM4wIq66GRNgVX4jkLR2Wy2S9XvXhqSq8d2y5h/1621
	 7ai13hVzIdn2sWGlQMz0ujPBlbXxdUfoIslns5MAXlUBfEciBWT3l3Vgtfe1bStD8Dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVH+FjHN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.69
Received: from mail-lr2-f5.google.com (mail-lr2-f5.google.com [74.125.230.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338AE606A31F
	for <linux-fbdev@vger.kernel.org>; Sun, 27 Dec 2026 14:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVH+FjHN
Received: by mail-lr2-f5.google.com with SMTP id 38308e7fff4ca-3c4508b700fso4568931fa.0
        for <linux-fbdev@vger.kernel.org>; Sun, 27 Dec 2026 06:29:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798381757; cv=none;
        d=google.com; s=arc-20260327;
        b=eItOT44jXRvXM0tyKSRJEysgn2C45Y6C3Y7p/j9SN66OXHPzo5ZFqsFEq4KdK/ieYM
         vHFb76FT0jFESeUL5ABQliJzBrSnwwXM00xD16P2gaq7A9X2AX/lBndSIRdOtZzEQ1Yp
         kFgenGVI/FzDRMt0Nuab2gT3WbpPt6ZMtDd/7SbMmn149i6DMqof/4fdYhKkh8nRFazG
         9d7OgT/vcrHpEt50kirIBXw98sD6FcSbIhYUYK6WPvk7OLb3ocBYmiIFuIrAPu+n5FHI
         j929dA88kLgSjoVgtrv1Dl/8wIJ0q49Oyp5Zfa7OJUTOctKTAAv0DE5r+DEwZ6M68w8o
         v3Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=OcyR1t8j0zFiAdAjjyvVnZ8HzugccHNnWTVz+IhQop0=;
        fh=UxmJ2Z+FNNl99jUHODBJus66wxHCi7w09NN3NNk5Ddw=;
        b=jry+tfVRG7c/IVrofD48ZLUBi2R0h7nNX+mjprscPagK4q7aos8RZi+AtPuNF5Ktzt
         +34JYX+8tLAWh5I2GcFCIAO8L/Cn74Cm9c5irMawsAQUZhfgxDRRF1q7C7moLkwEctYe
         ip0leH6EI6fc6qRYgrIirk/KGE0FblOzkMVZdjB5uKpDwDBxSVe8GQ6RnkPjsnWf8mwa
         IPGAA86JUS2hTi8yGSJscoKXX4UZe7P+nCyJrlH3UaUBcfjfg+jWSEg/mlbXF9Mw0pKi
         h0UiiS7xb+Q/K4QquzANu/CzAlJWJ7KuvLPOQF0B3GioNoa53eJeieRY/dTZVU4Hb5EI
         XW2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798381757; x=1798986557; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OcyR1t8j0zFiAdAjjyvVnZ8HzugccHNnWTVz+IhQop0=;
        b=KVH+FjHNlf3Mnd52CKQMSjnaeBrUn1B5xGVxhznn7duQ0WMurCGmDLW8D3gfL2pI0X
         yAOmVIRdbkP0OW+g/EB2EL5p7fBHT+drmh4aFbmJ6NKokOTFdHODO4xT69Me3L4wxKYC
         F4qbs2J+O3p6qfSlkEXJG3Bsbg2FIVysmhc/pC7LBlrOax6sUQ30dGoSIoxY+4zsqh/Y
         z5BiTCmHjp7vmAVou0eSWprSOkhVAGKw9wCjQZghQcZtVvDl43UcS4bjxP+/kXt0AfvE
         /hgLykZ3iHUKhIoMfSh8NWBpgAG88cnP+kPEqxUivu3jOHSgqqEL1a5QcA9zXF83TgIl
         bllQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798381757; x=1798986557;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OcyR1t8j0zFiAdAjjyvVnZ8HzugccHNnWTVz+IhQop0=;
        b=uCtTexiIUFMAz0J/WEA7RfCjDvmesKBWHzaaSzRLZe3eCaf6bwi2lq3QTRnPN2wK3X
         6tkDpl27C2wiyQ22FcLdh2IXwDD1WEFItDGCul1g1U1/4nb9k07EKKAMAHuPXRX25gi6
         98YD5QYToAfMAcuu+/Pgs1nt/56bRILBp8IcNxY9DDrF0ntBOhy9jq5PJic3GOjqHtTQ
         n87gcD3zlUYDbVzKz5eSmvDZ3Hg1Lh47QXDkdC1hrnZm8ktIW9NHf6xPEPE1NZvHt1KN
         bP+NWO7t+XScOFW0P0ICOz3RbztmTczyYbivputdm9vhVVqjzP5s4fX6LfF9xcO41/pK
         PhNA==
X-Forwarded-Encrypted: i=1; AL+hErGibRSwA+tZrIxLFhbLuS5uOOh0DuyOQ4EG1qPhBfSIexkSmqxTVCGu3ifzAYcTN2dj8m9ZZGA79HsANQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2cf66J6AxfQ9UZZWj/+b8CCfmy9cVgi2wOErMhZu7vHgskuW6
	iZsUHIulCEIRcZnezNo6PenzvAtALjvQUH92m4pedoUg3ABE70Iva9i+BKWE6D0OkuO0UHdsIU7
	HqrlfnnLFRbcxvulBH0QrwUXvABQRwIoA9lso13Y=
X-Gm-Gg: AZFdTZcmcIrn53yTmrUR3E9iqHFn9HVF4eKsltvzuE21xdIDECtajNmANaga7xWsCsn
	3nA8T0xa2DKxSuTnm0W0vyHjcZ7AnxkZeaS89vPKgifcrbItQIkwnxieER+w6GI73fm7rgw7owH
	afI1g+hfDQmQcuc9EvJiZcT96MqzfeFO18eZtEgSiTwuWKHm4KyMszkwzigMi+yIiAFXLbpSHh1
	FR7sy0S1LMFqUSH/neDRfUbMopA2dc7LLCjO+1bsOdxKOObaOuDRfsaPkxWz7Buvbpp7ZnG2d7G
	MKbGYdoRLuQTpT7cfSlowet81qy0/mEmfGtNpEPrpCjALqDMLR4twsLHG9cFO24Z0nQG0eK7WAY
	XDAKFyxUUegUGJSPPKQRpfJ3yQ3xZ3/MUcfLMBu+2PuYiHPjclaVg5UkOU3hDcr31H2TZHnhR5x
	mYbVhu4eplNrATYwK2P2sloAGWL155gZHxgSmQ4SChCrCfxsGWrA+QJbI3xkssku2qyxD8SVQZZ
	ONBKAW0PtF1igwIyjA=
X-Received: by 2002:a05:6512:132a:b0:5c5:debe:295 with SMTP id
 2adb3069b0e04-5c5debe05efmr1512733e87.16.1798381756978; Sun, 27 Dec 2026
 06:29:16 -0800 (PST)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yash Dodia <yashdodia.work@gmail.com>
Date: Sun, 27 Dec 2026 19:59:04 +0530
X-Gm-Features: Aa3M54p1tLnXLm5wIuao48axnl_iMhD9bVIpMrb3zypoFPp_4Xlwt-hkYF_S7Do
Message-ID: <CAMB3tSm_CWkPYEh143Nd0KvVSw=TjYCGSOwib6-YNp84b-VdDw@mail.gmail.com>
Subject: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
To: andy@kernel.org, gregkh@linuxfoundation.org
Cc: linux-staging@lists.linux.dev, linux-fbdev@vger.kernel.org, 
	dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"

Resending as plain text. The first attempt was rejected by
linux-staging and linux-fbdev for containing HTML.

fbtft_init_display_from_property() allocates count + 1 elements so
that the pre-increment reads at the end of the init sequence stay in
bounds. Only count elements are filled from the device property, so
the extra sentinel element is uninitialized when it is read into val
after the last command or delay entry.

Use kzalloc_objs() instead of kmalloc_objs() so the sentinel reads as
zero, which is neither a command nor a delay marker, and the loops
terminate on the index check without consuming uninitialized memory.

Build tested with CONFIG_FB_TFT=m on x86_64 defconfig; no hardware test.

Fixes: 4bcd9eae7310 ("fbtft: Fix the initialization from property algorithm")
Signed-off-by: Yash Dodia <yashdodia.work@gmail.com>
---
 drivers/staging/fbtft/fbtft-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fbtft-core.c
b/drivers/staging/fbtft/fbtft-core.c
index c69ba12d4..d0281168f 100644
--- a/drivers/staging/fbtft/fbtft-core.c
+++ b/drivers/staging/fbtft/fbtft-core.c
@@ -849,7 +849,7 @@ static int fbtft_init_display_from_property(struct
fbtft_par *par)
  if (count == 0)
   return -EINVAL;

- values = kmalloc_objs(*values, count + 1);
+ values = kzalloc_objs(*values, count + 1);
  if (!values)
   return -ENOMEM;
