Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369392;
	b=R2luR00mIbzl8drw5+N4WbLPlnzaII8ib+nocM5aE3ReS/O1uyBpc3LQuib6RtAGsa5R
	 Dyg26LkFLbPM06pVKTY6mkABDRvj2FrcFywpCOI6tXX9KD1xoiV6oe5+rmLQJ9Nmgj/wO
	 +KC0n55VI05HufatYoOXW5kq4dmI+SE+cDhTPS813GYp+x1UW7QUPqVHLfRKhD91X5PI4
	 FHRyLAleLgqpaeOir5js4c/yvkpLHYHphCUiR5tbHq46Wr981u2CC8NGUcxM/IMgPHpyT
	 CD5RauL6rCk39kv5oRNfTK7K0la77057RWM8qGBsEfFBAccbLyBv8m08m7Zo9TNH3hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369392;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VI9Wn3qWGsPTuQH/dJizC0DXw6IA7owtNsyNq+/uiyE=;
	b=b5hcvGL5Utqm3a1YfYjbCd7CWFmQtVp/2YaEKbEhIVZnMbIkkiyn4MTltEwBeDvkt/Uc
	 3YdggQTMmNAtLEsWAsRfb2J9CjJge0/h9hL/95vQdV38jg1XpOoJKwYkEMbPUJtY8OcEZ
	 dkSflHeKTHugAgZ/lRFU7JmNPZ3lALGavm3K8xSFi2zgqn+ATuGTG0onpzqYOkMJS/vOr
	 R68JxDvMc58OvjJhoYlx5UdcftcK+VkyHKaoU/W5H/xf7fiWbGa+CHqMNkSXo+mJ9H1uc
	 UX3NT4t+Jru3HAiado6nDlD/gbVhs2HDMIVgbUFWvRLlBH4q/0hZJMXvu8lKJSFEavQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=PpwFKC+0;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798BA606A31D;
	Tue, 15 Dec 2026 21:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 798BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=PpwFKC+0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=VI9Wn3qWGsPTuQH/dJizC0DXw6IA7owtNsyNq+/uiyE=; t=1797369392; x=1798578992; 
	b=PpwFKC+0u6z9iDPK7co9LDXBCQt/CwzmggRU/dKuBMw1sbYsiHzKr4fjQfEgqhf9JvgIN83o5sT
	NpZEfuJS72Mf+5RI34NdccZYf0YGFCL0T4K20qPdG2PsuiKjXDYt7ewrHch7Qt57Eo4kS7e2AV3z/
	moGPnBcWTbWRS9IArTtouU4LtlHfaOI5f0AIPAV1mkolPpvh1T6hpILlJZV6QSRRroefVPSnAh0bc
	cf1yiKdKyWWvQpiHcU6n1L8xYgj2il4dYzt0ZHopXOqCHPIbvt4BZXa0+T2Ho+X/YLtjPvbrw1l+H
	kGaQyJtdLgBRDi480lFUHGiQYJeKdmZsJXAg==;
Date: Tue, 15 Dec 2026 22:16:07 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Rob Herring <robh@kernel.org>
Cc: Luka Panio <lukapanio@gmail.com>, lee@kernel.org, danielt@kernel.org,
 jingoohan1@gmail.com, pavel@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, deller@gmx.de, griffin@kroah.com,
 junjie.cao@linux.dev, mitltlatltl@gmail.com,
 dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-fbdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
Message-ID: <20261215221607.54a2686e@kemnade.info>
In-Reply-To: <20261215205028.GA2963397-robh@kernel.org>
References: <20261205005118.884885-1-lukapanio@gmail.com>
	<20261205005118.884885-3-lukapanio@gmail.com>
	<20261215205028.GA2963397-robh@kernel.org>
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

On Tue, 15 Dec 2026 14:50:28 -0600
Rob Herring <robh@kernel.org> wrote:

[...]
> > +  label:
> > +    description:
> > +      Name of the backlight device, e.g. to tell several AW99703 on one board
> > +      apart.  
> 
> Based on the name you used below, shouldn't there be a link from the 
> panel to this node and that will tell you which device is which.
> 
There is one panel, two backlights, so you can adjust color temperature. There
is a similar pattern in e60k02.dtsi.

That is the intended use case:
https://lore.kernel.org/lkml/20261204-bl-aw99703-upstr-v3-3-b98b78720ac2@kemnade.info/

We do not have something better to describe such. Also there is no description
anywhere that these backlights are not needed to be turned on to see anything.

drm-driver/Panel it now almost top on my upstream-todo list and I am now starting
to have to courage to tackle it.

Regards,
Andreas
