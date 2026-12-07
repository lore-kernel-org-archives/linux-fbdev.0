Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654443;
	b=NExEFRFQtHhTEHCmJhXd29mhShGHP3OETnV/YwWhqj9eNZ1xcV8gpdGI9zjaprAB4Yxw
	 OI8nS7H0LnPQOVK5oVujaCY4ogqfM+wwQ6ibs6qQqDx8sWbU+UpHrypVzfC300LejGbuy
	 PaPw1230OgkxAk4MaTJ7qIdZe05usyTZ+zCZrBnCY2cy7HC2XLlgDokQGO8bSo/fGp/q5
	 I28coubCyUMGrqgZHmUVJJ7c5irGkFmCzE+eKG6AqAjG0d/ZK718wccUOVAZSf2V7Aiyx
	 Wiq/ls8hkyzs9TXseejhYUItXaYcCcFJw5FYqRdqCda0G3dmjSm1G1bWkMP804jETVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654443;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=s4aFnEYci4h87sd+tR0Jm3NVXcPfIaB9xDbkCX+x3vM=;
	b=KidqEL16O2JtMOStJR1aCyuSBCBZpZglr+Yzd6dkSqe5+rOBZUbffD3eLMg9sVpyBw3t
	 oc6tZHntyogyfo9b8ELqd76eO93KKXsjUy5WIivuuRoPUiXtN0gq4bwdm+u3pcNNWWeRE
	 v7FuW9ku+EijONZYzweYL6k+QV2cst4tyV6/KSbBEnqhb/BwVpexRHizpM9Wv2wwsdRGV
	 QFV2InmI3YtUtAVxY/rcnJRqAYE6g3WH1HYxrqxXSARXO5sipnhRnhebsttWmIJL+XLoD
	 ZR/Yn6Sd009+gRxiFAVQ1Yy+4a+I/YF+0LMq7ijIo1gqQsCKBNR0b9dcFv2kRa6Wx1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=T4XvVjCd;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE031606A31D
	for <linux-fbdev@vger.kernel.org>; Mon,  7 Dec 2026 14:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE031606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=T4XvVjCd
DKIM2-Signature:  i=1; m=1; t=1796654440;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LWZiZGV2QHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:nV57BnFmTBX6RFDnbx+llh2OEiB1
   Rt4H53djBbcSUQx2bLvp1VFOUN/H+NI8it9S9ecvS/9FI6NWaTLTroUzCJDJGoA4RfDSSw1sxM9
   ESj3ZnHmHM0AtqNaomROQWiZg8Ap8njLdDiW57mtmiRPiocwDtj/tpYs4DR3tuzRmtUpLiuumt6
   B02fq7IuicD7H6amEH93ipjABbRpWIRSHFldYu5W2N6PoEr2umCCsLpqfcWjCU7EQwa6747k/YY
   gtC91AEDd74fWOTFR7SKbahqI7Mo7UplLPSeoQqrvCTyWqtm0m8Tckt/kgDzzdpXpzwCm1d8CbI
   VqfRK3FmCNmbgg==;
Message-Instance:  m=1;
 h=sha256:
   HnYScGhMjhXvMTvjjZJVDJX7cAf4iT4C+KeVIeBz5T0=:
   m43y3uVsYrCGEQMwxob695vRdWYVoKmS/Bs+LSNmeME=,
  sha512:
   sCsQeLgxb0BNo3K5Ro+H8DH41NGjeeK6Gg/2nBFkqNC3n3yGvek0iSxufvWyUCKaXzSFxjsabSyw98M/5aQlqA==:
   bxKmS5C6knh/+hdoFs8jW9kf3TuXnkDwyEkwVT/VSru2gF5G5FLJtQ41sy9O9NIslyLC+fXoTeKc4lFCgyOgPQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796654440; x=1797259240; i=deller@gmx.de;
	bh=s4aFnEYci4h87sd+tR0Jm3NVXcPfIaB9xDbkCX+x3vM=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=T4XvVjCd/l9LZJf6yQHb2jAetTn5ch4zU5UcM/N1HVIIBY6e5rhRhOaTRUl3RUyg
	 HQZUa/Gm3aVVFJS7ZYrqDysSfdJERe2fLHhZpbqU8Huj1ffulLC3KhnM0nr/+4n7i
	 ND4OstprVYFg1CpDvGWSX+Gt9x7ntmmrfol5Eyij3mPkzubUN+NlAEP4McCSsIfDo
	 dya/mlzWxIeMVyMIhaUUuYr/hZknUvzUTDPMCaQr2huff+41+fDkZcHQe9yH8KLAC
	 uvQZ+U4RJ/qROO21/sT+4Svw0bhliQQkTfeoqGGSz62gssR7BvdzDIV7PnOWsrewB
	 dn5rI0U7no0fhiAiGA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MTzay-1y0OT41qVO-00LX7h; Mon, 07
 Dec 2026 15:40:40 +0100
Message-ID: <f512ce12-0be5-4316-83a1-a5fb9e3b3065@gmx.de>
Date: Mon, 7 Dec 2026 15:40:39 +0100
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
Subject: Re: [PATCH 01/08] viafb: add doublescan support
To: Johann Klammer <klammerj@a1.net>, FlorianSchandinat@gmx.de,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org
References: <59ad6a8f-a53b-4a7c-9009-04a27cc9e6dd@a1.net>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <59ad6a8f-a53b-4a7c-9009-04a27cc9e6dd@a1.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:2gzyeWerAWhKYQzJ3uZxkx2YovB1C0aGcbAIO42adita+9fCgs9
 INSGkTBkRderp42mmp8oLWYapeQHGQTTzIelCXJF/pkFIBxHthsixk8Mm7YtR3YrbB8aR1X
 ffdnud618CLUIfRxcwQZ7xy/dO9D+1hU93rT1io3BD9Qe2lQLj7wr3oy3J4/S1Ka+v1yhqx
 ZZjCIiK9xgFFI1LwtEQFw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:gFJhfuFANrs=;mvKlWe5C9ULrC0R7Zy2T0+Q9Uxc
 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
 MBgxIIomcnwE=

Hi Johann,

thanks a lot for fixing any issues and cleaning up this series.
Here is some feedback, which may help you to become even better in sending=
 patches.
Please note that I have no knowledge about the via chip itself.

First off, it seems you manually made up and sent the patches.
I stronly suggest you get familiar with the "git-publish" tool, see
https://github.com/stefanha/git-publish  (or use the one which comes with =
your distribution).
It handles clean patch sending, including versioning and header mail.
Really, I suggest you to use.

On 12/5/26 23:19, Johann Klammer wrote:
> Motivation: get those low-res modes working.
> IGA1 has a working doublescan bit. use it.

The commit message is "ok", but could be a little better, e.g. drop
"Motivation" and just say what it does:

Enable low-res modes on IGA1 by using the (working) double-scan bit.
 =20
> Signed-off-by: Johann Klammer <klammerj@a1.net>

Good signed-off line!

> ---
> diff '--color=3Dauto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '=
*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gen=
too.orig/drivers/video/fbdev/via/hw.c linux-7.3.0-gentoo.work/drivers/vide=
o/fbdev/via/hw.c

You will not need such "diff" ^^ lines if you use git-publish!

> --- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/hw.c	2026-11-04 08:3=
8:55.000000000 +0100
> +++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/hw.c	2026-12-05 20:5=
2:22.244316095 +0100
> @@ -1458,6 +1458,7 @@ struct via_display_timing var_to_timing(
>   	struct via_display_timing timing;
>   	u16 dx =3D (var->xres - cxres) / 2, dy =3D (var->yres - cyres) / 2;
>  =20
> +	timing.doublescan =3D !!(var->vmode & FB_VMODE_DOUBLE);
>   	timing.hor_addr =3D cxres;
>   	timing.hor_sync_start =3D timing.hor_addr + var->right_margin + dx;
>   	timing.hor_sync_end =3D timing.hor_sync_start + var->hsync_len;
> @@ -1470,6 +1471,14 @@ struct via_display_timing var_to_timing(
>   	timing.ver_total =3D timing.ver_sync_end + var->upper_margin + dy;
>   	timing.ver_blank_start =3D timing.ver_addr + dy;
>   	timing.ver_blank_end =3D timing.ver_total - dy;
> +	if(timing.doublescan) {

On Linux we use a space between "if" and "(", e.g.
	if (timing.doublescan....

In general, use the ./scripts/checkpatch.pl script from the kernel sources=
.
It will give you ideas what to change!

> +		timing.ver_addr *=3D 2;
> +		timing.ver_sync_start *=3D 2;
> +		timing.ver_sync_end *=3D 2;
> +		timing.ver_total =3D timing.ver_total * 2 + 1;
> +		timing.ver_blank_start *=3D 2;
> +		timing.ver_blank_end =3D timing.ver_blank_end * 2 + 1;
> +	}
>   	return timing;
>   }
>  =20
> @@ -2116,4 +2125,5 @@ void viafb_fill_var_timing_info(struct f
>   	var->lower_margin =3D mode->lower_margin;
>   	var->vsync_len =3D mode->vsync_len;
>   	var->sync =3D mode->sync;
> +	var->vmode =3D mode->vmode;
>   }
> diff '--color=3Dauto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '=
*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gen=
too.orig/drivers/video/fbdev/via/via_modesetting.c linux-7.3.0-gentoo.work=
/drivers/video/fbdev/via/via_modesetting.c
> --- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/via_modesetting.c	20=
26-11-04 08:38:55.000000000 +0100
> +++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/via_modesetting.c	20=
26-12-05 20:54:48.400320076 +0100
> @@ -50,8 +50,9 @@ void via_set_primary_timing(const struct
>   		| (raw.ver_total >> (9 - 5) & 0x20)
>   		| (raw.ver_addr >> (9 - 6) & 0x40)
>   		| (raw.ver_sync_start >> (9 - 7) & 0x80), 0xEF);
> -	via_write_reg_mask(VIACR, 0x09, raw.ver_blank_start >> (9 - 5) & 0x20,
> -		0x20);
> +	via_write_reg_mask(VIACR, 0x09, (timing->doublescan << 7 & 0x80)
> +		| (raw.ver_blank_start >> (9 - 5) & 0x20),
> +		0xA0);
>   	via_write_reg(VIACR, 0x10, raw.ver_sync_start & 0xFF);
>   	via_write_reg_mask(VIACR, 0x11, raw.ver_sync_end & 0x0F, 0x0F);
>   	via_write_reg(VIACR, 0x12, raw.ver_addr & 0xFF);
> @@ -77,6 +78,9 @@ void via_set_secondary_timing(const stru
>   {
>   	struct via_display_timing raw;
>  =20
> +        if(timing->doublescan)
> +               printk(KERN_WARNING "via_set_secondary_timing: IGA2 does=
 not support doublescan\n");

Again, add a space, and use "pr_warn()" instead of "printk(KERN_WARNING...=
"
Same for pr_debug() and others.
Do not change other printk(KERN_* lines yet, only when you touch them anyw=
ay.

> +
>   	raw.hor_total =3D timing->hor_total - 1;
>   	raw.hor_addr =3D timing->hor_addr - 1;
>   	raw.hor_blank_start =3D timing->hor_blank_start - 1;
> diff '--color=3Dauto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '=
*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gen=
too.orig/drivers/video/fbdev/via/via_modesetting.h linux-7.3.0-gentoo.work=
/drivers/video/fbdev/via/via_modesetting.h
> --- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/via_modesetting.h	20=
26-11-04 08:38:55.000000000 +0100
> +++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/via_modesetting.h	20=
26-12-05 20:55:06.748320576 +0100
> @@ -31,6 +31,7 @@ struct via_display_timing {
>   	u16 ver_blank_end;
>   	u16 ver_sync_start;
>   	u16 ver_sync_end;
> +	bool doublescan;
>   };
>  =20
>  =20
> diff '--color=3Dauto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '=
*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gen=
too.orig/drivers/video/fbdev/via/viafbdev.c linux-7.3.0-gentoo.work/driver=
s/video/fbdev/via/viafbdev.c
> --- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/viafbdev.c	2026-11-0=
4 08:38:55.000000000 +0100
> +++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/viafbdev.c	2026-12-0=
5 20:59:32.472327813 +0100
> @@ -178,6 +178,7 @@ static inline int get_var_refresh(struct
>   		+ var->hsync_len;
>   	vtotal =3D var->upper_margin + var->yres + var->lower_margin
>   		+ var->vsync_len;
> +	if(var->vmode & FB_VMODE_DOUBLE) vtotal *=3D 2;

space, and ideally put "vtotal" on the next line.


