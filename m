Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644469;
	b=u42dIUW5R7WOgpeUbqvLfBfqJ6Ij3UPU+eulRkpF7nYa1ii9IF8X/dzyt+jD0/B5sxwJ
	 MUsCZNp3038GSCMv4OPN+bEqnqPadAJTVHUsbx4KNtYQ2T5Rfysfup5q4nbjjl0l6W/b2
	 SsXbfuH1gWIwVr+XfG0ErW/FJjKE5/w0F4T26OxvPQz/xRHx08TVLX00+HzJGy2FitHvV
	 qXSO5AfsyE4Ffqd97AQvmGDI1ua9oj9vl6OXKAy3eax7khoHlQRStJFYAiuBqgcmJlwb9
	 5DnqP4A2tWbnKbh4Cre7DmTCrJUj0qDoFImI3/1QOPzOWaO7EezzYAK6AHzeDIrua2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644469;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=H4tcE1YIBGPGyuQdrQi6q8ZiXr4pHXv/nkOVrDPoing=;
	b=COSmPsYFcaKZUgMsbPT/oglPCJSXVehbLfAy4Qi0/n+pcMrwYx7CNVTrvePviRmFyk/Q
	 D8HsjI5dS6bFaiTgFyVIIsq91jLXO/16RLAIkDu0kQ4pfjRcPElmiQuqRto2S9kbQSHSi
	 J2p+DxfRD0pftaX3/w3hZKf+fiwLXd8/amW9CWuyQxewhO+4LWWtC9Wut9IKmgKKs3QjS
	 f+xmfe43FSoRLRH0Yi9BbT1FfiWwYAa+lPBlupEMOfseK1mtGKwcaP2lDaSPEWf2YA4DP
	 KL2HnQnzQ9oK4chd+2B1VHLKlhtRhgLL4O/YmN2tsduDAseTrdYZSzJu/DE0IBPO+EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=DV39KmF1;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D72606A31F;
	Wed, 30 Dec 2026 15:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=DV39KmF1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=H4tcE1YIBGPGyuQdrQi6q8ZiXr4pHXv/nkOVrDPoing=; t=1798644468; x=1799854068; 
	b=DV39KmF1HeHOXzir6Tyqo0SsILpAJFXxtaLnx4JZVP1+iGxAqzyJCV5/L/nXRiasTaSgcIlO+Ys
	UML92U4ulEsa8oN5+59DlHE45bipBdOddnhmZwmPAY+Src+5rHNgU+3oAWRMhisuW2zqQTxZi76XB
	tnkoUByWT1oNz2zLNKxpEEqk8JTFzuwC7njnBDzyNEN5GOneOAMWBGix2BD1TnMTecp74TgP6UyUI
	pbrgpjZ5+9tuBzAddKQaVRS3e/sBy0CSiVaoQhzN66txAwmNNor9zGu3AVgsIAsBk8TWg1TMGZCNq
	2Um9vLjbutGIMf5bj8cUBaFSbsU1F8oRmC6w==;
Date: Wed, 30 Dec 2026 16:27:35 +0100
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
Message-ID: <20261230162735.60e64877@kemnade.info>
In-Reply-To: <20261228173021.55758-1-lukapanio@gmail.com>
References: <20261205105528.33771db4@kemnade.info>
	<20261228173021.55758-1-lukapanio@gmail.com>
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

On Mon, 28 Dec 2026 18:30:21 +0100
Luka Panio <lukapanio@gmail.com> wrote:

> On Sat, 5 Dec 2026 10:55:28 +0100, Andreas Kemnade wrote:
> >> +  awinic,pwm-input:
> >> +    description:
> >> +      The PWM input pin is connected and its duty cycle is combined with the
> >> +      brightness set over I2C.
> >> +    type: boolean
> >> +  
> > Hmm, shouln't this be a type object and a phandle for a pwm intput.
> > But no idea what is a sane way to translate brightness input into pwm
> > duty cycle and brightness register setting.
> > The driver can just ignore that for now.  
> 
> Neither the Nexphone nor the Kobo uses the PWM input, so
> for v3 I can drop the property and the driver will keep the PWM input
> disabled, if you prefer that? If a board needs it later, it can be added as a proper
> "pwms" phandle together with a way to split the brightness between the
> two.
> 
Quoting writing-bindings.rst:
- DO attempt to make bindings complete even if a driver doesn't support some
  features. For example, if a device has an interrupt, then include the
  'interrupts' property even if the driver is only polled mode.

so as long as we know how to describe it, then add it. So I would
say a pwms phandle now in the bindings, but the code does not need to do
anything now. We cannot test it now anyways.

Regards,
Andreas
