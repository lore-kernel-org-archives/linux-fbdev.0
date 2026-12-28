Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486677;
	b=2+TQXiD7DT5FIEs/TsPuV2bZRD2x+w5zuEEzhR2LUqvSWMA7DcU/22zBxHjn83nD+QKo
	 QICFyV83c11ZtJy8D2RtT9S0/P7uLiYMyZDyH7UwRjqM+pkWNdCgHSkUD9uNnDbqCz7Jv
	 nQFu2RoCBXVrt3WsqRdLED+yrb0ip/Ph2Q9ArFc2K3SLBbMqjmcPA6R0kpQW7AVdvjJr+
	 AufSTOXn/QceyhzHqzzJppw54yO25bAzu3RgBUvBiShqv/MSdXQ5KapMEgAEUvnwqEKoJ
	 HfyDGhMcO9uzl2u8fgTQG62TRZNiikyecL5ZqxJ49rP+w0Ir/Dj02leLfd7drJ8ZuCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486677;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AyK2WyFaaiQpPpamxZLGPKml+fjDJJO+pGISBAFNLCo=;
	b=KJWZj5ZEVQNWQzImJ2heIcizfnTlGu1hIOLklSAA+SgmoGASPO1C2UPIWlvPYM4mN9T6
	 VulKA0FF1iqiFVNYQs2MMcVftLDX33d5dl3LhFl6wIZfRnEuaIKOxRt/+StFHjB2EJF0k
	 BHXKJBjKfkjJKYNLV6ji60gJK/N/LVRpfUHk4p2V1BaoT3bNa0WlWCkIhVBNUEoaVuP8P
	 2kK+qPY0THgriegRCWMTBOwxo0S8dECRH4lYatnL1Wu7ajerAwFFwC6S/kWByl/2iXBL6
	 j3OqKvLlVJ5d6/4neUsVXJOltMMAYDoIeL2pjys85CfeDmi5B3I0gPNZgxCjBY/j6Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Sj9YfkRx;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B51F606A683;
	Mon, 28 Dec 2026 19:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B51F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Sj9YfkRx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=AyK2WyFaaiQpPpamxZLGPKml+fjDJJO+pGISBAFNLCo=; t=1798486676; x=1799696276; 
	b=Sj9YfkRxpXVb0dJJlQJ3QaZ3PPJU/0R5Cc7OTeQvm7DJ0p5TDFYGDmgBg0eOnXHg0PX6uAv+sFL
	M5e4ntuPaDUhE/i+nkYPdaU4LZdCbacuJSR9ry8D3Udgd6jJWP3Cc4Y0XAV/PGGpyRy69xZstCgjw
	6u2HafjZFFUXlpROBgg9wXrZbODpVn0LI2XjYABRzS2Mic6K1WgXYRreucr03B1n/WHN64QifI5uY
	LtcrYkBOWAI0sVfPDANWo6n8AKRSiuOhNvCO3HsFz6iIbanO+/QG64pRqUgqIynYSUiYzQYlfGESc
	Yx7jbh6BUzb9lWapw5RIX4aO9Tlu8bbfNP+g==;
Date: Mon, 28 Dec 2026 20:36:29 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Luka Panio <lukapanio@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, Jingoo
 Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, Griffin
 Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Helge
 Deller <deller@gmx.de>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer
 <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>,
 junjie.cao@linux.dev, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
Message-ID: <20261228203629.32880cc8@kemnade.info>
In-Reply-To: <20261228173355.56119-1-lukapanio@gmail.com>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
	<20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info>
	<179681574315.43862.5332645907446183833@kernel.org>
	<20261216153239.4107a2ef@kemnade.info>
	<20261228173355.56119-1-lukapanio@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 18:33:55 +0100
Luka Panio <lukapanio@gmail.com> wrote:

> On Wed, 16 Dec 2026 15:32:39 +0100, Andreas Kemnade wrote:
> > hmm, it is defined in patch 1. I cannot reproduce it. Did something on your
> > end mess up with the parallel submission of two drivers for the same chip?
> >
> > In general before doing anything else, do your review comments indicate that
> > you are fine with having two separate drivers for AW99703/6? Looking at the
> > diffstat for adding AW99703 support to the AW99706 deos not look like much
> > similarity.  
> 
> Some context for Lee, since the two series were never linked on this
> thread: I posted a separate AW99703 driver in October [1], and Daniel

And you are replying on a separate AW99703 driver, I wrote in parallel.

I have put /* backlight aw99703 at 0x36 */
in the dts hoping that that will help me get notified if someone submits
a driver. But no tool picks up that.

> asked for it to be folded into aw99706 instead [2]. The result is v2 of
> "backlight: aw99706: Add Awinic AW99703 support" [3], which Andreas
> tested on the Kobo Clara 2e and gave his Tested-by for. Both series add
> the same compatible and the same awinic,aw99703.yaml.
> 
> Andreas is right that the register maps indeed have little in common, which is
> why most of the AW99703 part is per-chip data. What the two chips share
> is the rest: probe, HWEN and supply handling, DT parsing, the brightness
> write and the enable logic, and the fixes that go with them (the chip ID
> read before HWEN, the initial state fix Andreas sent).
> 
One bit to enable, two brightness registers (with a different bit count on both
chips), one gpio to enable, probably a lot of chips share that.

> Lee, Daniel: please tell which way  you want it, and Andreas and I will settle on one series.
> 
Yes, in the end it is you doing big part of the maintenance work there... 

Regards,
Andreas
