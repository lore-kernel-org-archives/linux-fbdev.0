Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823628;
	b=ZjHK2dpmqr6rvqH/Ya5dKNwguehmnVqyDfr46yk9N2j9CTgduH70BfuO2huuD67fX0ms
	 KLZTetQOGUQqrF7ksfCrJi+PiuKwFQRQ8f+i90XpEURKCKKsjE95nfU2WqUBnnm5sKtcv
	 tgURvNUMVJ2g11FXhNm4XqK2Tkls3b0YYQRaE0UtCE8JHYzU5gepoy6rCYLCEE0sAASQ4
	 q2vfmcTZfLEzT2YQrMSIi0zUfllQj2paQcdMzGWLS0CQz9Oc+2EexINKOU/WsjQr4RpoY
	 OnywLmRpOLoPlcUcYJwnTYeHQTCLuD/HmqNOFxzMzfa7v19Kjz24erU3c5BQiHx9qDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:To:Cc:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IL6bo/xWXhTe/IwZ41oN7Dps3mI5R4MBBJjhD46k3ic=;
	b=sAiRjUWGyNSwMzxy4dt3D6s8J34mmpSFQcT6/T/mgd6jIrDOKPodt4fqOtgLE3c0BV1Q
	 VJUDrCs5NorXXLpesHN3h/IuwcXSDfxfCLS408iyDM1SScL9sHzVLbso5fKI76BUreAAm
	 67um2DECiII2NX1qLsmEulaW+RFbmvvMJ7DS48nyFuLsKX0Xy/PbAjojhD/Jhe8TUBZD3
	 0G27HosDSGhrQrsPvrXyWFfa/ETGumy7HVadpBLf1NqcjL/YbG4SLlrD+2LB2ULgq9bPP
	 5COKpfVbf4R9M1BNuthFRlVRLoW41KD0C1+ED9/FOvyDpdyK5X4zOyrtpEKyqX+FJ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gce+NygW;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A4E606A686
	for <linux-fbdev@vger.kernel.org>; Fri,  1 Jan 2027 17:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A4E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gce+NygW
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5606ff21b94so138402681cf.0
        for <linux-fbdev@vger.kernel.org>; Fri, 01 Jan 2027 09:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823626; x=1799428426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IL6bo/xWXhTe/IwZ41oN7Dps3mI5R4MBBJjhD46k3ic=;
        b=gce+NygWjvQBKVl3zFWBbmP55IRhlpCKc9/OqsvEv+y50+g13ZZ2PNsoCWBH4TtUj5
         hOf04XIy7JqpGmOnTgPS9ONH6AeZH4RSim0cS+9Q5u0B3Ys0EVpd+NjA/9gRrJqlC5DY
         Cso69+Ka2RbbzYU7aZnqGGMO5OUjwpSY5wOha7CrPzyzlj2+VjdISLmOI38l+RmaWxOT
         zuCFzjh9uddwhFu74ymBBHhnGd1bejlgj5XXzk0D1Sr7yeJ3qGDrwDh4RHTLCUr3RGYq
         zVIcn9Zp51PawTbtoCw4AWSv+9IwV5ucri6/7sfSt5PfbDrqbOLTdW92AVyqZSQQm8+3
         x9dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823626; x=1799428426;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IL6bo/xWXhTe/IwZ41oN7Dps3mI5R4MBBJjhD46k3ic=;
        b=gLYQAjO1u+16/tZimSzGLJoKj+BimQWfb1VQAarSX4MZwRn3WlpILURYOeARZuTT3K
         LpCzfRAQXnfS3x/EvIEoYSzRCvYP9K8eEUWQlp0lUHSfXjoXX8qXjwWBUodRRcNEOVcB
         MM7+gt+aL1mt14/J8vRqoKCxwILSIxu+EOwfJ66srI4pQcda1xTT+nfRjzwoqYJjXMGQ
         E3FwbZS3mQpIgKvOQ4mZIh/aYEV0y+WRYHaiyBtgqyzZpebXVugh9H6ivfR1vj+SCGes
         R9NZKyZSfwC/F0N2jR5xX1nw+YOSfuMyUZDatAGK6qzRegD7ZarBgbThgWb5jSTxk6db
         8iXw==
X-Forwarded-Encrypted: i=1; AL+hErECnw/UCeQAfgl4OEMvfYBcKZOZHpjc/v+WFLi36yE65tydtUYRNByRI1uTKR17XVCkWRTd1AmNn32u3w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXaSKljar+3HWiHgY0qeFondSdtYvvwRmPNgikB+ZT4L5ELqEo
	+2WkbKJzkIwUt2L9Ddd5Bhw+sHFQ5zCjmPiYUIRJMnwJvyfRImddvJ20
X-Gm-Gg: AZFdTZcY1L3ovhHD82NPb3z4ifJq9G+QlA+An0m071sdUU0N45/ZH0JeSaHlmJ977tj
	SCeLRMAHRwRaYlQ9pN+sZ8oaijSus+TeclsEcA5usK/BGG+zokJObr3SfYortM17SAYA8JiU9EC
	bL/frjmZRtk7j1tQCOB+mz4ZGHwgegpqrnaYXForsYuHMLK+yBFtj3cloCzPrPMXecbmdaK757R
	75m161Z0+SO3eFocGjEhqulGo4aOKi3n2/efgKsvQoJ+taB2llHyVtQwvzDDP+Zi9HS+ReGyvL6
	Eksd1JJEtoSz/7s0B5qiZ4Y5OttHYqiz8kvvHRZsFVYSeOh7B2bgL/7bMpk4elGllY6ulQas9hW
	wE/fP9RwH3oKfiaJKK3Yov1S2LEo57mrGOQQMg4UzE4RSufQ+SsLbiA6QFuT+BSGpa7coqLhmLH
	cabPOPj2nTavEH+YC7P3ZQu3KGuvkRwfeHZVFFF1kobW0q2kbq4+eKWTNP2qdT6qVbfcbhR6nSL
	cZolnCN+KKuw6FSfd3k08IuhZIfTIodTRH9YrlTZ5Q/ja5MJkCX1rnsFwk9GLTARmJCG/1K8J88
	7Vn3b78edfBHes6Q07hYdN5ZnGJnxPDnAQHDY4nRHg87rE45wruRoOo=
X-Received: by 2002:ac8:5706:0:b0:562:5994:5d41 with SMTP id d75a77b69052e-56259945dfemr109930081cf.58.1798823626694;
        Fri, 01 Jan 2027 09:13:46 -0800 (PST)
Received: from localhost ([2607:fea8:101f:bc00:53d5:10f7:36c5:3f3])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249faef6c8sm272083416d6.2.2027.01.01.09.13.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:13:46 -0800 (PST)
Message-ID: <97f401cd60883a7444a00778eaea1377.leonardobrs285@gmail.com>
From: Leonardo Brstilo <leonardobrs285@gmail.com>
To: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org, griffin@kroah.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, deller@gmx.de
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-fbdev@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com
Date: Fri, 1 Jan 2027 16:58:23 +0000
Subject: [PATCH v2 2/2] leds: qcom-wled: add support for PM7325B
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

The Motorola Edge 2021 (berlna) drives its display backlight with the
WLED controller integrated in the PM7325B/PM8350B PMIC. The controller
is the same WLED5-class block as in the PM8150L, so add the
qcom,pm7325b-wled compatible to the driver's of_device_id table with
the WLED5 handling, allowing the driver to bind and expose
/sys/class/backlight for the panel.

Signed-off-by: Leonardo Brstilo <leonardobrs285@gmail.com>
---
 drivers/video/backlight/qcom-wled.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
index a95eb6736642..49c32b6b30eb 100644
--- a/drivers/video/backlight/qcom-wled.c
+++ b/drivers/video/backlight/qcom-wled.c
@@ -1836,6 +1836,7 @@ static const struct of_device_id wled_match_table[] = {
 	{ .compatible = "qcom,pm660l-wled", .data = (void *)4 },
 	{ .compatible = "qcom,pm6150l-wled", .data = (void *)5 },
 	{ .compatible = "qcom,pm8150l-wled", .data = (void *)5 },
+	{ .compatible = "qcom,pm7325b-wled", .data = (void *)5 },
 	{}
 };
 MODULE_DEVICE_TABLE(of, wled_match_table);
--
v2: split the DT binding change into a separate patch (1/2) ahead of this
driver change, per Documentation/devicetree/bindings/submitting-patches.rst.
v1: https://lore.kernel.org/linux-leds/c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com/

base-commit: 4282ca8931bba4e3ad7c7ff52be8daca1482aa15
-- 
2.47.3

