Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479028;
	b=rxJTsQbgb9e5bxvO2KmAhbtDz8f0/G/bqIX6qPf2OO2X2OBNnCc8CPus0fza30uLUYcN
	 6i2rI84rGD24h6GPyNXLioeow1ePsaXCnEDSkBm1nbed+0uYbnjmbfxU5moq5JXYnquYv
	 zj8p/ylofRsQc0ATJcd4QnTLfU6qSkuJNerwHST9o8ZKzWPvlhqRNrVUn1mfnIQFh/D27
	 DkoAYnhGyLv3z2Fn9RKoP+r9R6Qb6z4RcMGTHKZ2cD9bKtH7T9atNE8D38bvgy56rpGsH
	 QrB5Bj7ufkKqJE4vg4qWGR+pnv15XXIEOLZLy46/tyj8QO76rmsggcOroLV/XJLlRZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K2zRKzqVvh0hRmMRmPEogi3z01gT75SfX+XJ/T2kPrQ=;
	b=l3EsT8I+wnAGq2JPba3jLBK7xh7r2QS1N4pYmeVFObYfG8PLjTkS2Pe1XJpRsS36WOhA
	 tR0NMEhmEwueyeGEnuoBjkVPXATj3HpocIteSMU0+cKtnmBTLqdBgXsa6en5KZl3H13qr
	 zwvd5mvm9IsdYlC9fJMiogWifUFTScDtucCqY+LpaWxQBAfZMrb779LIRHNJXAx/UCo2Q
	 lT/LF8NRprAQ1oFUeQWbRlVVZT4TSSwHfWx1LhIEPT5BNjlf7GlKqLip5sLTcy0sBteoo
	 jHBJFLi+a0fqyiTQRP27uv1Q7HNkI5s3VvsBE9jIEpfCK+xBWVGmKkoF10sWkpP+UdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0r3AQIR;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C152606A682
	for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 17:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C152606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0r3AQIR
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so3121093f8f.0
        for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 09:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479027; x=1799083827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K2zRKzqVvh0hRmMRmPEogi3z01gT75SfX+XJ/T2kPrQ=;
        b=n0r3AQIRosPQLjolq8FXa7qcFBwQ0AQS9eSr+1dPIZ5baPWTNTscRcFnvv1WMtHK1Y
         F/bonnaT9ftU6ZSOC1zt0fs9+eFlXL+hsvdZsXI5fuI3F4d+T75IvI6ljiu4wMLsr0ne
         ugs51U2KmKNzkCsk9lIl/p6ld1/XDTD6rHtJ1oBCXxceCf5dU23UeCtWirRT7H9oKq8l
         t2AjAcu8JuPAY1K62P6MDvC7H/ewhb+9frywOWargapjVKL572mUKI+huSKuW0XhPiAv
         Lm1AErcogV0FhxkYKG72ICZ64AUTqvAEQztvzpZelD90OOibF9gbhiJQGnvnMsaVHfAK
         X+Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479027; x=1799083827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K2zRKzqVvh0hRmMRmPEogi3z01gT75SfX+XJ/T2kPrQ=;
        b=QwpZpB3RpZvTxxjlJZBRdk9WrW5fBwme7ijGUtFVDAWpxnuizpcH1gvZ6FHS6EIPGw
         e6VPiXZXf+Gm9ez2it6N4e8bsWdhGq7pT/JQLjICfZPvUcuTiNz0q2a6ZBGbBK1vqra8
         Lt9GhCTlVv8nCLQQHYbemk/mi7+Dhj+pSghq43D/4Bbxq3Ygd4v9O8l4vvZFLxl++6ho
         JqBaXIXL9kH1dYstHOLO/R+A3sfk1cJU1SGUIArTthTKtgesUl6OZtpeF+Po9ZPvTEMy
         UEnwYtZKPggp7Ckf5mmiinnqro8LZPtX/gPgn9U1UROpFgUyh9nFUFYXJwR1jpO2GkRX
         QJWw==
X-Forwarded-Encrypted: i=1; AL+hErECmP+ADkVnK4HpkJCGSUE2WTkUFYZ1RgshXuzJS0uZ/dV3czg+PwL/VY1rvvDnI3NN458LcT0gk1lC4Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGAV2XGtd3DEGlLdNdcN7MDrqheJAnBc/xffeo6KGi2wLrzKd0V
	BG9n4kyoW2PJHB7mz9r1ckONg5L4qUahmWFu5c2bBtkY1cGBWZ4WaL/B
X-Gm-Gg: AZFdTZdO5bciF4KeQXv2ITjoRj5AS3XuX9CAA80GP0fddFGghcpsrEj2jCINeTEVKTh
	552xk+W4bsizp+X6v79US3lyGyScbBgscapQYv02hOm3r5vbynkp2APVdNd5l5+Tvx+uKxLp5Ml
	4SyUIVojGX8PJvAfaFgpM7261heA9jU2fGZurrV97UjSBMm6a0ue1eUubmWAOawMExUJJb0ewLa
	6IT1XHwlNSt605VR0wscdLSOn/pDOD/qs+w00nWbLISmU4QuPlG5qBRfkaqZJ7Zl+zgwh1KZdXs
	0ewqXPP1lIXCkjNUWSdNy6GEVx71AWt9GuEz/CRPC01eNGz4Jzd1S4dT9MCTf8NKAhK11IqmfV7
	eX5G/liBzkmrbN7IQjYHa9G/x3qbKIBMGOLKb+cbvYlBfaF7nEikWDu3vgggTRqhc12b9CGTZRY
	Nl2uId5DN46eiATObKRtSl2NxXn0uh+2g1yVEvpEDwl1mcPsnvfFVeD4cIHsZtyP0Thq/3b00pj
	Tcw7UyAGNT7/ZUHUzG9vPW0UqrzQoOML9wujkfZHZ6dWnaw0gei7RkVKsCFrRgLogMiqvDT8lMh
	cyIMu73/P092H6FrLsJ4X3vjOCaczIjoKxrwYkeIVcEXAfPC1FV/jdPFITFkB60AJNwSCNFq1dX
	jA8GzesvbKoO40BO+1To8ugpFJkH+xjei1GKByb6OMLxOx8NgliJCOjq6/z8Fr86mumwK7eUdsJ
	9Y02fnfQgFg6myYVr6yQPfEGdZ
X-Received: by 2002:a5d:5c05:0:b0:4ef:6f5e:7bbc with SMTP id ffacd0b85a97d-4effbcc8530mr31445787f8f.28.1798479026299;
        Mon, 28 Dec 2026 09:30:26 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm45977857f8f.47.2026.12.28.09.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:30:25 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: andreas@kemnade.info
Cc: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com,
	pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703 backlight
Date: Mon, 28 Dec 2026 18:30:21 +0100
Message-ID: <20261228173021.55758-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205105528.33771db4@kemnade.info>
References: <20261205105528.33771db4@kemnade.info>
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

On Sat, 5 Dec 2026 10:55:28 +0100, Andreas Kemnade wrote:
>> +  awinic,pwm-input:
>> +    description:
>> +      The PWM input pin is connected and its duty cycle is combined with the
>> +      brightness set over I2C.
>> +    type: boolean
>> +
> Hmm, shouln't this be a type object and a phandle for a pwm intput.
> But no idea what is a sane way to translate brightness input into pwm
> duty cycle and brightness register setting.
> The driver can just ignore that for now.

Neither the Nexphone nor the Kobo uses the PWM input, so
for v3 I can drop the property and the driver will keep the PWM input
disabled, if you prefer that? If a board needs it later, it can be added as a proper
"pwms" phandle together with a way to split the brightness between the
two.

Thanks,
Luka
