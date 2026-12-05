Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431891;
	b=MenQC9xO8dLoVD8T+OIrfQeiA8wOZQDhTN0L6dIC8qE2uT7mtY4WShgLfv06trTn4mr0
	 lodhqhFIBcO/tT11M5lFLPvlfMBPD6kWntLuk3ela0aqWV6IAnAJ/GqjsE2aXHV9xyGux
	 eMeB274+omO9qHgyWwVDAuEboFnANnD4YV80tmrJ6yAf+o+OO3wVf4CqQO2OPBL6HpH/W
	 h4tOTuKJ9OuvyW5ls5K4DHAS3GB89B1zUZoxn71VM0HddLeMwpJ0uVezM/iQ2X2wzcjRG
	 Jx9w7gLonpnZmDz2Vx+mNxeba6LgHsrSIIDQ++odzThTN6DHg80jRdvah8BWVXCjLlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0buDACAwFKs1enLXmCk6BOLtqHzil033Ys3VHq/xbU0=;
	b=qfa1jGN0r5i2/LzAUjdnp+gOlABNSNXjLxC8vw7r+XUGB3oQvBqu8HeMvrHGdQkSkoQb
	 YlIUdKL3jwd7ftuTlyPnpVa/08UjcCM3Ic7hOjW3AE/qEQGOv2Sz054rvuYpYiL/nOHDq
	 k9DQXu06ijijXH7ha7ZSVxVnCpUXtUAFrk7mmcdxZCDUHbFyqg3SmHIwBnZnpnraBDxHB
	 cCkzXThDGaHFZX6QlPW/v6dtDO/VCx3kXBMTUgob8tkINV5tpM1kW3aH65iGXbtq8IAIY
	 l7dstr+tY86zT0EcgZaITpmAx1Zic+IGh3UO3Duf0RYxAGwMi6UKDe8/+efTXhNEtVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRPsJPuD;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3874606A333
	for <linux-fbdev@vger.kernel.org>; Sat,  5 Dec 2026 00:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3874606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRPsJPuD
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so14732885e9.1
        for <linux-fbdev@vger.kernel.org>; Fri, 04 Dec 2026 16:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431889; x=1797036689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0buDACAwFKs1enLXmCk6BOLtqHzil033Ys3VHq/xbU0=;
        b=bRPsJPuDy5jVTFJjMp+KNTUsVq5SNe40TTi8e+NOukaRAHGrc/iKW+odskH6Tu27ZB
         6kw6aqY5G3zaZkC4Sd57SIqjN5SQoQWp1MUxtPwWRCGct1W+/4gpnrRBx5b5V64m1RtW
         RQdOZrvS5ipjHBmhHZxqXUvuhOekg/1LA7V94A9VU43vnQ7u2Gu7yXs2xvo1wzuAnAf7
         43ibSe0YIeRaQ563CXNXHw6244BGG+nKXmtQRvQvGAIvzJ4TkvTlOFiINCrZdYpsybjo
         ZOpSId5mqslfGB3zINiMPOazczrASp4yVh2rTD5MYe2n1VD65VxNXALdMg3//4nSuHgA
         ZBQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431889; x=1797036689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0buDACAwFKs1enLXmCk6BOLtqHzil033Ys3VHq/xbU0=;
        b=B5fQHNGwiGmBo3RGFY1IQ525JE/1gYMs9tXr0Bn3EgKRhtCmXdXMVv2uzevEdY7Ky1
         qomnANRIDx1BViP69/0gdAUzYexyRswBWjScnrqCfixe3Mdb6KtbPst2vqSDOA3DOBhQ
         k6bj6fou7/67Jqj7mXgBrjGXPQel/TbQK2dKhP4ir9DMC+cGtabrPYTrVK4lnK/b8Z/b
         Y3HupecaxfDriZ0LAURu0emfBjasBM5hnokImgSozmO0Mc0C1+i9k50uamV7PKvByMo0
         uXQcE3Dls/zOv5cjD1c9WWWO2DXgPndu21xmqMnHbQwy7uGKuz3NWZzn9t2wUGJNLf+9
         t7HA==
X-Forwarded-Encrypted: i=1; AL+hErEWz7FYTtncGJcCyW0ky/z8bCrNNBgr1+7zagUhNifhW5WhDOHJGYdX3K/zFFYGPb1h0hNzk7pcTF1NQA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Nk+OTWUqUV3aYKjjIbEeEfhPMatPkY8tamnD05D+/WSxR6wmM
	CkNDOrWyObdEZ4RBzZ24JjlMgotzpaf6vP5MYw7HulFWl61FTWphbM80
X-Gm-Gg: AZFdTZeQ0dbhXYRUa+A2NyYCPLRhA/0/HBwx9kMZfOrUwTZDqW11E4fN1FORfVF/u59
	P3rwaEY9VLE3Hh+mAaoyLy3TIlTxYIqrByUehrA92LhN9NXxV1mj1Qrh6Nk3AKl8S6gE94eZZ7a
	IEehZ9S6e4GxgyItuvMJlI2LgmWWRg9qEEZ14LTTAOq18HeuaITovfEYkqrkAKv1qSPn6oZnsID
	n6aXqKdWMcCGRqBo+ip1XfxC7nKimx93ag1ExLq8cu/Ad0DEm5clJ/I0gkiO3QZUkFAh4t5lRjD
	XLQOUKNE6eanEEgDjjCJKohuXmJ7p6j+K/Xu/ScGnOixZCtl6ssKiGOGedxZDW66kRcJeF2lNSN
	DZcKCSd1c9+tpwQctpow5Q9saYYTS/lWRgLl5Wh4JjL/hbWJtyoqxJkkaDjEOkwQdPHx8UQSHg0
	+bKd/xA32MtKMy682KfexyFoFh2FEHrzLaoZsoZq+tOKT17Pp8SZcykl4AwaG4WkYjPy43oTPK7
	szOl2htp3XMryPiLDSUj4SKW02p09o3AdJMA88tfv3EKhVdEZOVtHQh/c6U0bHokzKs94c/C6wF
	iSszE/1RO2ooxBh2Z9UYeyGQP+OMBEOzM5ijhAjkkkLIornXq3YBcZW3nqQmj6nRF38JauKPvoz
	houasRisdiRO+2aqKhxr2WENWqB7HF2XQy2tAa5cQNL8t/Z/Z3RVK71QwWDb8s6UJ3DAvgjuwL1
	SFopI=
X-Received: by 2002:a05:600c:4714:b0:4bb:d8fc:22f9 with SMTP id 5b1f17b1804b1-4bbeb877146mr68792755e9.8.1796431889328;
        Fri, 04 Dec 2026 16:51:29 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:28 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 1/6] dt-bindings: leds: backlight: aw99706: Use standard led-max-microamp
Date: Sat,  5 Dec 2026 01:51:13 +0100
Message-ID: <20261205005118.884885-2-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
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

Replace awinic,iled-max-microamp with generic led-max-microamp.
awinic,iled-max-microamp is kep as deprecated for existing device trees.

Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 .../bindings/leds/backlight/awinic,aw99706.yaml        | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
index 60eae50ff742..0690e0e0de65 100644
--- a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
+++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
@@ -45,12 +45,20 @@ properties:
     enum: [ 1500000, 2000000, 2500000, 3000000 ]
     default: 3000000
 
+  led-max-microamp:
+    description: Maximum LED current setting in uA.
+    minimum: 5000
+    maximum: 50000
+    multipleOf: 500
+    default: 20000
+
   awinic,iled-max-microamp:
     description: Maximum LED current setting in uA.
     minimum: 5000
     maximum: 50000
     multipleOf: 500
     default: 20000
+    deprecated: true
 
   awinic,uvlo-thres-microvolt:
     description: UVLO(Under Voltage Lock Out) in uV.
@@ -93,7 +101,7 @@ examples:
             awinic,sw-freq-hz = <750000>;
             awinic,sw-ilmt-microamp = <3000000>;
             awinic,uvlo-thres-microvolt = <2200000>;
-            awinic,iled-max-microamp = <20000>;
+            led-max-microamp = <20000>;
             awinic,ramp-ctl = <2>;
         };
     };
-- 
2.55.0

