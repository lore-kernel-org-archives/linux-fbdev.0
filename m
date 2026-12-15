Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367830;
	b=DvJbLW8u2cU3sIKKFYE+7/XfU/jq7WzZLx/fORWs99Jd0eYqkwVMl4w/fDXUKLR98tQ0
	 +PuA51ZUB85qj3BIgSSnb9JhPGfPyUnj8YI78PWEVuH9G4rWa2Np3WEN15/ji3zc6Zw5i
	 8QTvk7jGnYrX+lBFfsIy2XGCg3ybwHcG4zIXloTTUlBfntQjKKUg9X6Uo+Y24XyUFVVnd
	 7K7ZEMHb9qzf/Einst+1c7WmlehfQA//C62laF97GGXyPcqtRnOuFvLjqUIb8oMu7pmde
	 55YRgBWrWOj5TVO0Z2SX0AM6msJ41uNxZXsAyBfjZrNEs5MYqd0QlebRr7N8AfZO+Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367830;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RqAKfmodZJdaWqXxQBJK8SRZueFBsmLbmjAklRDMkik=;
	b=q8+kyyj2DN+ncf+Qtf0XxIyMwgpO3qgVl+FJMAZFpM3oBLnksBo4SmP1j8qKBH5U6Xge
	 i53uq3sH9CSrNe4agK7O9N5Fk4Zw3ust/4DgKe+MCYkWSXOkecDJUBCdfaIrQOt6qSgPa
	 ZzRbRmBULereoVmQQyCBKD+2oTTGha+1nstdY3EVZQ0phZBIxAg6HZM1nL88dfRozhpGz
	 LQ4/SJLRN650PIInW24vUVn+2QPoM7las4ATQ2Jsz3DiwkTuO7KXjwAu8P4qIfmMekxs/
	 WrAAVn2BU+lXd5Y8N/x83knxay44Q0RRQYuPx4AN4wBmtocnchFEGm58YFswvbD21AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+aHc2uT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1F4606A31F;
	Tue, 15 Dec 2026 20:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+aHc2uT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7146B1F01564;
	Tue, 15 Dec 2026 20:50:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367829;
	bh=RqAKfmodZJdaWqXxQBJK8SRZueFBsmLbmjAklRDMkik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a+aHc2uTCIPEsdqP2XtHa5tEypft5+iEoFDcO1scgDKPBMn6f4FIsBDPO/dz9Upzi
	 YbJ828cOywDlqt4p5UMsRWNCFS9O1sE6nKMJiZxxAJ9PGaJ2FArAoR0EtQBHwRIjaL
	 9WudY1NrsA7qF8O3ZHwe1lEYvwkgpWRUdM3rfl6taWDdxtqE9QDkOVlHiAJaElJ6YS
	 KtuSsDLlI10l8DdlB/mitL1iUiOkOjFKFV+fFN8c5C8VVD+3QQK/5RkDHHj1j2pHRV
	 pA0pqjhX6ZZOa8oo/tNLlGnAPnBhy90KQQ85sC6AdwXjK3bJdcGmYxpVnFT3vdOI+K
	 6+BKKFwuNDBSg==
Date: Tue, 15 Dec 2026 14:50:28 -0600
From: Rob Herring <robh@kernel.org>
To: Luka Panio <lukapanio@gmail.com>
Cc: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com,
	pavel@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	deller@gmx.de, griffin@kroah.com, junjie.cao@linux.dev,
	mitltlatltl@gmail.com, andreas@kemnade.info,
	dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org, linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
Message-ID: <20261215205028.GA2963397-robh@kernel.org>
References: <20261205005118.884885-1-lukapanio@gmail.com>
 <20261205005118.884885-3-lukapanio@gmail.com>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205005118.884885-3-lukapanio@gmail.com>

On Sat, Dec 05, 2026 at 01:51:14AM +0100, Luka Panio wrote:
> The Awinic AW99703 is a 3-channel WLED driver with an integrated boost
> converter and 11-bit brightness control over I2C, optionally combined
> with a PWM input.
> 
> Signed-off-by: Luka Panio <lukapanio@gmail.com>
> ---
>  .../leds/backlight/awinic,aw99703.yaml        | 118 ++++++++++++++++++
>  MAINTAINERS                                   |   2 +
>  2 files changed, 120 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
> 
> diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
> new file mode 100644
> index 000000000000..a08da356542c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
> @@ -0,0 +1,118 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/leds/backlight/awinic,aw99703.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Awinic AW99703 3-channel WLED Backlight Driver
> +
> +maintainers:
> +  - Luka Panio <lukapanio@gmail.com>
> +
> +description:
> +  The AW99703 is a 3-channel WLED driver with an integrated boost converter
> +  and 11-bit brightness control over I2C, optionally combined with a PWM
> +  input.
> +
> +allOf:
> +  - $ref: common.yaml#
> +
> +properties:
> +  compatible:
> +    const: awinic,aw99703
> +
> +  reg:
> +    maxItems: 1
> +
> +  enable-gpios:
> +    description: GPIO connected to the HWEN pin.
> +    maxItems: 1
> +
> +  vin-supply:
> +    description: Regulator supplying the VIN pin.
> +
> +  label:
> +    description:
> +      Name of the backlight device, e.g. to tell several AW99703 on one board
> +      apart.

Based on the name you used below, shouldn't there be a link from the 
panel to this node and that will tell you which device is which.

> +
> +  led-sources:
> +    description: |
> +      LED strings connected to the device:
> +        0 - LED1
> +        1 - LED2
> +        2 - LED3
> +    minItems: 1
> +    maxItems: 3

       uniqueItems: true

> +    items:
> +      maximum: 2
> +    default: [0, 1, 2]
> +
> +  led-max-microamp:
> +    description:
> +      Full-scale current of each enabled LED string. All strings share the
> +      same setting.
> +    minimum: 4800
> +    maximum: 29600
> +    multipleOf: 800
> +    default: 20000
> +
> +  awinic,ovp-microvolt:
> +    description: Boost over-voltage protection threshold.
> +    enum: [17500000, 24000000, 31000000, 38000000, 41500000]
> +    default: 38000000
> +
> +  awinic,ocp-microamp:
> +    description: Boost over-current protection threshold.
> +    enum: [900000, 1800000, 2700000, 3400000]
> +    default: 2700000
> +
> +  awinic,sw-freq-hz:
> +    description: Boost switching frequency.
> +    enum: [500000, 1000000]
> +    default: 1000000
> +
> +  awinic,inductor-nanohenry:
> +    description: Value of the boost inductor fitted on the board.
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    enum: [4700, 10000]
> +    default: 4700
> +
> +  awinic,pwm-input:
> +    description:
> +      The PWM input pin is connected and its duty cycle is combined with the
> +      brightness set over I2C.
> +    type: boolean
> +
> +  default-brightness:
> +    maximum: 2047
> +
> +  max-brightness:
> +    maximum: 2047
> +
> +required:
> +  - compatible
> +  - reg
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>
> +
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        backlight@36 {
> +            compatible = "awinic,aw99703";
> +            reg = <0x36>;
> +            enable-gpios = <&gpio 7 GPIO_ACTIVE_HIGH>;
> +            vin-supply = <&vreg_bl>;
> +            label = "lcd-backlight";
> +            led-sources = <0 1>;
> +            led-max-microamp = <20000>;
> +            awinic,ocp-microamp = <3400000>;
> +            awinic,inductor-nanohenry = <10000>;
> +        };
> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index bb36b126e531..e46fc60bc623 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -4605,7 +4605,9 @@ F:	sound/hda/codecs/side-codecs/aw88399*
>  
>  AWINIC AW99706 WLED BACKLIGHT DRIVER
>  M:	Junjie Cao <junjie.cao@linux.dev>
> +R:	Luka Panio <lukapanio@gmail.com>
>  S:	Maintained
> +F:	Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
>  F:	Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
>  F:	drivers/video/backlight/aw99706.c
>  
> -- 
> 2.55.0
> 
