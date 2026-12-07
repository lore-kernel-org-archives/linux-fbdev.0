Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654550;
	b=PWfQHkesqGT+SO/dxrQjXWBK+kDwA/JTaDp+6amEKqqQovUM+Bm8neznMcsFAfUeZLMD
	 +TvkKdTVM/h6WBz9sNYzwx10EUJvNhkmNf4x/xHKPQ1L6CUrzshXZM/lwhMSPqqe7fVkT
	 ke8tDTtuEcSkH28Rs7S+9B6kmoV0CjjrE0ga2qXFxcFtxmrqMeWTInSD5uTUYKGkIe1DX
	 MXSzVVE6ZBEimOpFVKvX6oKCpu7hu+vZjSOwbridRyOHkedkRj9lNTZ5fJJAsb7VnQJXT
	 HTJ7Wb50ahC5KiJdYYT/+aUyWn+30q181PhRq3VaU6UzLE8uaRC7tW+RMaU2KyQCSxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654550;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=YHesVICVxZjceehG4vJEBCtMGYOJ4iKjbEV5iOy53wA=;
	b=aATF8E26dDpHX71bKU6Odd0zIN8gqkOub+iFBN/Cyk6Uw2WgnjZ5rmHYrkuWWDInsBNT
	 GWyZ+gjYraBZPh2KVVrhf6hF5tUYVEAMKZTFucukqe7PBzCp8Mvew1vEn6a7cH3RIRCdG
	 nzCtTx+6yeZ96uS5LZ2DxmAJet1XsLeG3rpvLjNc8LjzSJTagzV93OppgrXvKUyDJZrUW
	 NB9YQGcdD044I6lqGHCNg8m3CXpyjHyOf3o7JczfY/hOxqnk6Jwrg27u7M/7RDzFRWPjL
	 tCcfApuunCV8Kvn9LtvMaD4/eKmR+lrVxwQscgg9WGBjkKvru9JEeD4QQSl0jB6psBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=hHVTzENy;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D3E606A696
	for <linux-fbdev@vger.kernel.org>; Mon,  7 Dec 2026 14:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D3E606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=hHVTzENy
DKIM2-Signature:  i=1; m=1; t=1796654547;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LWZiZGV2QHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:fg1THecdgWZMw1QGX4qP4hUmpmV3
   eTMYnq9975Cg9Y5x2X02MfoiWA6EgWrVIro/19wz0k8pZU8FEVUJ9ZfYqR9iyftC9RX4yar/VpW
   a4K9B6wcWxymq+4Q3cGhEVs1wKUulTBtrq1ULALRNJ9/rWP9pLlg6kvsRyFL51FfT5Aqk/3ZBDY
   /CWv4yAvPqVfPAkTZ0qBicGaIaaFIDj4r5M4D2lyd/7EQZjDscPku/rAXFNGZS4DgPKhWQwX6fE
   blZYRyREHNySuu2POj5wmPPloTr1bFzbGOCHEnGKovnC/NqOpEj+GYFGJfLOGx7rTZy4OQSdcP9
   gZ0xf0HoDs1Iaw==;
Message-Instance:  m=1;
 h=sha256:
   /vNk0X9n3GD/9C6jwpNKTocTy1LJw44k1+t0b6DN8Ks=:
   LWRZ3LZWQgxsZa1ERzP+pon8chu1brRG9VU+34oWse4=,
  sha512:
   6JzAmrkF/gYbHoUJJDEX//jBTbRwKd5WA2RdxWyLPhD7hkbyvYDZCpFJhOVmqS6xoxM+vCrR6LBS3gvvX/JQcw==:
   KZEMdvl/oGrss0sbJ37zRJP1Zv7ZGXzP0xTiwhQDPHErA68yyYFgnoWzxWtiNPwjqvg90S4czhp241ModKd8Zg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796654547; x=1797259347; i=deller@gmx.de;
	bh=YHesVICVxZjceehG4vJEBCtMGYOJ4iKjbEV5iOy53wA=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=hHVTzENyhdDRyudlY9kUWyaZ54wEA1Drcpt3VpTfHUGWnkeqShXEz3nr+SqMNOBZ
	 G3P2RqVPxTf0grXKrLnno0QCaxSynoFR9vgBZJaFRLOkjJqyu3dAZh2us/BsXP8DU
	 sUOLXzO+t22djU2Yto8EZoSG72eySF+NMf8cnCcsKa5JGTZKUyUBBxr66/ExozDN0
	 aOVtbJXTjMneUHH6klw/y3bEJrFTY9K8+17CayllsrHlj7P/dkUe83mEHiiYsLKC/
	 NLHjryHkmVmqtPbOdKEQTzl4sZOmqa33Qpa4uS0MA3rOEytz8wovZwUOydj2rFlMY
	 v4UT0n6mWs2SEJwk1g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MxUs7-1yPGf41IVN-015cfV; Mon, 07
 Dec 2026 15:42:27 +0100
Message-ID: <81400063-87ab-4394-a988-91348cc0026d@gmx.de>
Date: Mon, 7 Dec 2026 15:42:26 +0100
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
Subject: Re: [PATCH 02/08] viafb: support low clock rates
To: Johann Klammer <klammerj@a1.net>, FlorianSchandinat@gmx.de,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org
References: <3df53a35-5612-461a-9b16-9553cfb66f86@a1.net>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <3df53a35-5612-461a-9b16-9553cfb66f86@a1.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:zF/8bZET+JX7/34cHiEiw7FqMBI+JY0a0aWjBF6B7l/2uEm07lv
 lCxb0QHDNFiCaM5bDpqNBXeYou9DC35/PJxhPg3bI9dUd0hMdf5dlMycjlfItVa4WwopwgZ
 g/3YmTY62admUQo3L+TEdoip0jCfxtHhj9Cnx0K3kOKcIXEd39Ft7cRf1sMnasIdU6t4ap7
 e5xRz2YPEDp0sxVEx5EVQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:dTA+whTPCPY=;AQ5qlN3QCnQok+IX/d7N5gNQWmp
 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
 PnPZ/rAWoevQ=

On 12/5/26 23:20, Johann Klammer wrote:
> Motivation: get those low-res modes working.
> IGA1 also has an additional clock divider.
> it extends the usable clock down to about 12.5MHz.
> This is rather necessary for dotclocks below 25MHz.

Maybe enhance the commit message (length is OK, so keep it short).
 =20
> Signed-off-by: Johann Klammer <klammerj@a1.net>
> ---
> diff '--color=3Dauto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '=
*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gen=
too.orig/drivers/video/fbdev/via/hw.c linux-7.3.0-gentoo.work/drivers/vide=
o/fbdev/via/hw.c
> --- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/hw.c	2026-12-05 21:0=
6:25.692339068 +0100
> +++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/hw.c	2026-12-05 21:0=
8:42.480342794 +0100
> @@ -1498,7 +1498,19 @@ void viafb_fill_crtc_timing(const struct
>   		&& viaparinfo->chip_info->gfx_chip_name !=3D UNICHROME_K400)
>   		viafb_load_FIFO_reg(iga, var->xres, var->yres);
>  =20
> -	viafb_set_vclock(PICOS2KHZ(var->pixclock) * 1000, iga);
> +	if(iga =3D=3D IGA1) {

space

> +		if(var->pixclock > 39750) {
> +			via_write_reg_mask(VIASR, 0x01, 8,8);
> +			viafb_set_vclock(PICOS2KHZ(var->pixclock) * 2 * 1000, iga);
> +		} else {
> +			via_write_reg_mask(VIASR, 0x01, 0,8);
> +			viafb_set_vclock(PICOS2KHZ(var->pixclock) * 1000, iga);
> +		}
> +	} else {
> +		if(var->pixclock > 39750)
> +			printk(KERN_WARNING "viafb_fill_crtc_timing: IGA2 may not support pi=
xel clock below 25.175MHz\n");

spaces and pr_warn().

more below.

> +		viafb_set_vclock(PICOS2KHZ(var->pixclock) * 1000, iga);
> +	}
>   }
>  =20
>   void viafb_init_chip_info(int chip_type)
> diff '--color=3Dauto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '=
*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gen=
too.orig/drivers/video/fbdev/via/lcd.c linux-7.3.0-gentoo.work/drivers/vid=
eo/fbdev/via/lcd.c
> --- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/lcd.c	2026-11-04 08:=
38:55.000000000 +0100
> +++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/lcd.c	2026-12-05 21:=
10:52.252346328 +0100
> @@ -574,7 +574,19 @@ void viafb_lcd_set_mode(const struct fb_
>   		viafb_load_FIFO_reg(set_iga, set_hres, set_vres);
>  =20
>   	fill_lcd_format();
> -	viafb_set_vclock(clock, set_iga);
> +	if (set_iga =3D=3D IGA1) {
> +		if (var->pixclock > 39750) {
> +			via_write_reg_mask(VIASR, 0x01, 8, 8);
> +			viafb_set_vclock(2 * clock, set_iga);
> +		} else {
> +			via_write_reg_mask(VIASR, 0x01, 0,8);
> +			viafb_set_vclock(clock, set_iga);
> +		}
> +	} else {
> +		if (var->pixclock > 39750)
> +			printk(KERN_WARNING "viafb_lcd_set_mode: IGA2 may not support pixel =
clock below 25.175MHz\n");
> +		viafb_set_vclock(clock, set_iga);
> +	}
>   	lcd_patch_skew(plvds_setting_info, plvds_chip_info);
>  =20
>   	/* If K8M800, enable LCD Prefetch Mode. */

