Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654833;
	b=zbVc2TSvBZL9cxYdIL3gdAVZ0Ot5jFwYHIQo30/9uRPDxC/kxHBfVeZNc+S9qasTRxDB
	 nYOYQ3HIsjfEb8kRAR380oiRBzFEmqKHWoHfXK+xOYPj2Rk8Kyi/puca15G8hEW2w0J/J
	 MkJloWCnJ4Hivx4kytDv0macqxltzIDV6CB0zJ/EsRESZ8tsJV8QQQtM1Ojyz9EviRGkA
	 L5SP4KvehQos+KhcjySL8KCMkk/0MmYVIGuD1TnYGCfJOJ3/DcBHuZotWKUUg/3PbBak9
	 3rm3jyiJzVxYUb+jCI/4bOYYCK4d/LCBMFHupd2W3j1WNLKML8wI4Nd8WN2zVSWQKAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654833;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=LBq8NaCRQfgvNuDWwXVmurgBvKGd0AzP4xCQukibol0=;
	b=W7IB8rF5nT1i1qqSCJ+0Wf70AksA+QxyIuiO2eAkAyPKjT9VCb/BKIerPL8Lz/OzhBB0
	 GPPL4mw/Rjh3tOD7LTg6Vk06Q3x6geGMMTlpB3ObZCYsp0p9E5irPwhcPY6iXnmrBkW9Q
	 eC+hsjoRPnXny4Lk20rGqVZQ6NvzlM+Ci2940/zH+R9NUxv9xYQh2jiJKPHARfBmcD9fE
	 cAK98J2AXbpuFvnGre6kJXhUR8Q4EMMjXfJWVpUGO5eqIVVMr6qiuc/V3V9Suz95IRY59
	 +xYgSz2SwVpKCk6Xtaj9Ag9uwAJ0UeJuWFcj5j7GmOQ3qIEpj6qUxD3XmjCx55s/fEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b="Sqs+p5/x";
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4528606A31D
	for <linux-fbdev@vger.kernel.org>; Mon,  7 Dec 2026 14:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4528606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Sqs+p5/x
DKIM2-Signature:  i=1; m=1; t=1796654829;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LWZiZGV2QHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:SPCaOi9t1fQjORRN+1wEPK8ws+RO
   tKANEx3JXxFrvHXKlFAlIOlxHkuDksleAJzxS59D2aGPubjeQouPhrElYQJh6Y7vUmj+DZGfgrj
   piAUQDGIcTnyiNEy7GEtpLrAvQ9JQb5xPo/oMux7jDGf/V8UuOni33Jgd1kwzEkjUFh7wwnpOiT
   cwfw5aFLMsBJC2Ok7UU1c3xtjSfU/ux0Mf+Q4LL6Vh71D1KUjwSAO35A9z6/dVqY2Adewy5KRTd
   h1mdqVTJ5s1uYIcz3uKQQHvC2J8ssWXhGkK4WUQWA/Ycz21xNsE1bJk/4jve39yWicmSu4pMaIN
   2IBFEVxaDexGCA==;
Message-Instance:  m=1;
 h=sha256:
   00qbxibLImvYy3Mwuglb7GeOPpG7RgcEsZnee1yVeZc=:
   bZ3cyS8WXTBHzkrslCB1uw4D0O9Vc7MhDbapXTAilFw=,
  sha512:
   XdoU6NptFUswSyDwWJkWjWzH7sNG6++p7Ufhvydl0cZmLCdUIMCx4ZMtjYI1jIMET84MBMZt2oxdruvzgYauYQ==:
   lE6Wd3q7I/tkqM9TdvmVQ0skAg5pG5UJCYDwCokRjg7mkGXH/XZ1PDO80r5AJbbupNPWwYJe/As6ZE45LjGQBg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796654825; x=1797259625; i=deller@gmx.de;
	bh=LBq8NaCRQfgvNuDWwXVmurgBvKGd0AzP4xCQukibol0=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Sqs+p5/xWvt/BHtWWVRqs/z22REE1jjpVvjuB3A/ozPIp50nzM/jxlAZc+olyL9U
	 hoXffZhOoZtx6Xqvgh7OlcgObwAZbYpiuzR0eLpjsD4POvWq+y5N22KwQHNS826FC
	 cAW+gGRgtPWij/Yrt5YM3FY1BaAQ7ZnZ89RPfKQdhgLxUiBhJo0NIBfNuDJfiCotX
	 gxqBVJ11uNPkmYzKI8Trhwgny/p/eSQDSeYCQvx/w2baXzF1ZDbRDV5yCsqHOil5j
	 lxViNjhs1+QxZVzAA4C3REcKN9GnI/Umadle4+ckZYJMmIZWN6HPPNDUZvy4c12zC
	 P8xPs4WrQFdDjtNNag==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MXXuH-1xxOAI38lL-00Md8R; Mon, 07
 Dec 2026 15:47:05 +0100
Message-ID: <79289c23-42cd-4e7f-bbca-fb514602d694@gmx.de>
Date: Mon, 7 Dec 2026 15:47:04 +0100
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
Subject: Re: [PATCH 04/08] viafb: fix broken depth selection
To: Johann Klammer <klammerj@a1.net>, FlorianSchandinat@gmx.de,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org
References: <ee9fe3dd-623f-44ac-be13-4eebf811bf5a@a1.net>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <ee9fe3dd-623f-44ac-be13-4eebf811bf5a@a1.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:IMHBz//K/b49FuMkkpMuiDDBox2XK8SzFfFkIZGKyt5QkQ9S/Fv
 ySTf9o21Ki/XdngIdVjLSLAIsiY3ut1IVGJKpKiJh4NbpHoTyXzaGax5n30QQA+9xSWgzHB
 NRXg2gcBnB8qEklvEde3ZHPZ+ellf0DsUsm1Mixq0z16NA4rLtgDk3FjRCFdHqdPqxn3imw
 k7YTU0MKWqo0ivI40x0Tg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:EfCQDceOXfA=;8caDaoVMQNw+gaB7P1S7xanhygG
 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
 43ynYm66PGGc=

On 12/5/26 23:22, Johann Klammer wrote:
> Motivation: get X/fbdev working
> BUG: x.org's fbdev won't switch modes successfully,
> due to a broken depth selection logic using fb_get_color_depth().
> This replaces it with a saner one.
>=20
> Signed-off-by: Johann Klammer <klammerj@a1.net>
> ---
> diff '--color=3Dauto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '=
*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gen=
too.orig/drivers/video/fbdev/via/viafbdev.c linux-7.3.0-gentoo.work/driver=
s/video/fbdev/via/viafbdev.c
> --- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/viafbdev.c	2026-12-0=
5 21:06:25.716339069 +0100
> +++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/viafbdev.c	2026-12-0=
5 21:23:05.684366305 +0100
> @@ -182,10 +182,17 @@ static inline int get_var_refresh(struct
>   	return PICOS2KHZ(var->pixclock) * 1000 / (htotal * vtotal);
>   }
>  =20
> +static int viafb_pixbits(struct fb_var_screeninfo *var)
> +{
> +	return var->red.length +
> +	var->green.length +
> +	var->blue.length;
> +}
> +
>   static int viafb_check_var(struct fb_var_screeninfo *var,
>   	struct fb_info *info)
>   {
> -	int depth, refresh;
> +	int depth, refresh, pixfmt;
>   	struct viafb_par *ppar =3D info->par;
>   	u32 line;
>  =20
> @@ -205,25 +212,31 @@ static int viafb_check_var(struct fb_var
>   		return -EINVAL;
>   	}
>  =20
> -	depth =3D fb_get_color_depth(var, &info->fix);
> -	if (!depth)
> -		depth =3D var->bits_per_pixel;
> +	depth =3D var->bits_per_pixel;

was fb_get_color_depth() really wrong? Why?

Below are more space cleanups needed.

>  =20
>   	if (depth < 0 || depth > 32)
>   		return -EINVAL;
> -	else if (!depth)
> -		depth =3D 24;
> -	else if (depth =3D=3D 15 && viafb_dual_fb && ppar->iga_path =3D=3D IGA=
1)
> -		depth =3D 15;
> -	else if (depth =3D=3D 30)
> -		depth =3D 30;
> -	else if (depth <=3D 8)
> +	else if(depth < 15)
>   		depth =3D 8;
> -	else if (depth <=3D 16)
> -		depth =3D 16;
> -	else
> +	else if(depth < 24) {
> +		pixfmt =3D viafb_pixbits(var);
> +		if(depth <=3D 15) depth =3D 15;
> +		else
> +			if(pixfmt =3D=3D 15)
> +				depth =3D 15;
> +			else
> +				depth =3D 16;
> +		if(depth =3D=3D 15 && !(viafb_dual_fb && ppar->iga_path =3D=3D IGA1))
> +			depth =3D 16;
> +	} else if(depth<30)
>   		depth =3D 24;
> -
> +	else {
> +		pixfmt =3D viafb_pixbits(var);
> +		if(pixfmt >=3D 30)
> +			depth =3D 30;
> +		else
> +			depth =3D 24;
> +	}
>   	viafb_fill_var_color_info(var, depth);
>   	if (var->xres_virtual < var->xres)
>   		var->xres_virtual =3D var->xres;

