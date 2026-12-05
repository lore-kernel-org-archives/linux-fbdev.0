Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464543;
	b=KUFyyjPzI2d1wAzGTs2vhatXoQdZ8by/wRoEsQ9mPQ9C4607WZ4PCCigCyYIjsrthiQC
	 GjNQ1EciSc+dkjZwc7GG8N4wku2EzuBWkdiqg92wUdEeniOBLOthHeNLBbcffJSNNQfPZ
	 hwr+DTN8BnT0iXDHyePCRZe5RjvcOvt6FuOn+LEHTZttAb9bvQInTQu7Sabv82f8xvTPG
	 PpJNLOW3RjizTU9FkxR7mcyEiHZ2W7IPwBtV7OTEdn6LAyOvuvXRBApCvJ1zFAZfSSzv3
	 rGDwMX85l+DT61GA3Ri84vcJYkGASpWf9WsBSIRIMEqPiD40Fb2Kd5QJeW0yoPW4Ihg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464543;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YJfj3zFV1NaKCMGtNUiTZ8iCjGrF3al7EAfLRKhSHdA=;
	b=ayOEuaAAm+lAsW+qfNAvfwiDglpuJ/Q4pJdjLhWbqcq2hxr/1tJmWbTdLocNkvm7Qscz
	 y3+NPUDwggANf3HpJCJG0CIaJHys1rDWlpSXztlK8v/sfq3+Mg0M/Ia/UvR0Uv7e9uVv8
	 CzqsxpCjROhYnVsRMM/j1VNJSysU8zKsJR6n3+aoOdfYRODW1aoD/mLzH5JaOeRpD2uLp
	 cZodiOtal1tNCEYFS/AnF71fVYCn/lCHyQXs1ARDp/JJ7gvktJ9zpbNq5XD6qCboD2iQd
	 JTzoXuWqwJWIiPL7pZ0+xLWKPb+6tDEK0RRFAVKrBQBGltUFnQlse/eWNGf3QpxR9Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=nfj4q9N8;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C435F606A322;
	Sat,  5 Dec 2026 09:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C435F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=nfj4q9N8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=YJfj3zFV1NaKCMGtNUiTZ8iCjGrF3al7EAfLRKhSHdA=; t=1796464542; x=1797674142; 
	b=nfj4q9N8HAUllHqdqsosgLb5aDO5d4B3Y8K1numCep+tBOfRg282ScRGWyB809s0MMH5N1rKvxD
	+mou+UmJP8gYtanVtTtAPQxcjuNah3+vwIeF9FaM2HeBbHtZTCjXZGGR7Zs9gWwE5TrWLWvmuySVY
	hn96a7F/wEIHHutAcIzhoQgqiNlCdtCbumhPLDpzfls6UdxCp96jNrNLt6B3APoL17PyjVNLEPeJg
	jZYQmo3K3s7f12iAXDr/8gFnrQ5uOVOEYBtpvxyOgD5pnoskAf9Wb9yJ9mEOlouCCZx2NQ6LlKgJg
	xc2/e1eQh+A3hIF0yCFTiKBUgw2godR7X6IA==;
Date: Sat, 5 Dec 2026 10:55:28 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Luka Panio <lukapanio@gmail.com>
Cc: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com,
 pavel@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 deller@gmx.de, griffin@kroah.com, junjie.cao@linux.dev,
 mitltlatltl@gmail.com, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
Message-ID: <20261205105528.33771db4@kemnade.info>
In-Reply-To: <20261205005118.884885-3-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
	<20261205005118.884885-3-lukapanio@gmail.com>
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

On Sat,  5 Dec 2026 01:51:14 +0100
Luka Panio <lukapanio@gmail.com> wrote:

> The Awinic AW99703 is a 3-channel WLED driver with an integrated boost
> converter and 11-bit brightness control over I2C, optionally combined
> with a PWM input.
> 
> Signed-off-by: Luka Panio <lukapanio@gmail.com>
> ---
[...]
> +
> +  awinic,pwm-input:
> +    description:
> +      The PWM input pin is connected and its duty cycle is combined with the
> +      brightness set over I2C.
> +    type: boolean
> +
Hmm, shouln't this be a type object and a phandle for a pwm intput.
But no idea what is a sane way to translate brightness input into pwm
duty cycle and brightness register setting.
The driver can just ignore that for now.

Regards,
Andreas
