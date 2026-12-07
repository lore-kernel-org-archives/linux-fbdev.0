Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655383;
	b=eQYy77Cm4/Gfgv4Bd6gluiAv4Y7ghz0w2+uo2Qm6VsspiUuRbcb/Upx4a3sXVuv8hEqS
	 BUJDNrlvPQutQ5L6MjCRgvjDo5mqXMb4gxTzaebRW1ibPm4cmJPL1eR43YsatQZqWAkr6
	 t2Z/U0eMkrme4finI7Z1iUjm9LARJnhHgE2NE4X9M76tcxZo35dCoJltueiGeF/m6Sk1/
	 iVhoGkJUPVmBrrDcHZgib2i2KvKi0OuevgGBSTce++eq5Hf1yASTBuarZfxedLID5kr1q
	 JLx9gS3drp1KKWm8CHSKm2uxWtycFj50ZlGjrYJWw49lq6lf5Egyx5Z9AWP9DWWbk2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655383;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=lVoyJhD7IFPLH3yXU2b3ctGm7R+R/Di/xKz69Qf/Ci4=;
	b=pZyB84PbI47WmbN0MTiLpec4qkVBJxx0azDGmtQQurPIW1It79j/lPR/+MzREL0MHtC7
	 +w4ugah8ZdnlssSGagi+3bYPQFNH31EA5LLc+05H7BHeOERhuqg5p5A/bQNL9s2gVBq6k
	 H/mTUl0pum1MoD6vzvrHu3kG/vm6H4LzVLBXK5vj9QHEHrRAOntLDax0EOmtbESySNrL1
	 ved3ZtlLgyL78lpByc19FPQF52fkB4fqvsv8W4JwHBVzRBP7FAbyB9kGnWc4VNPPkgC5P
	 zuo9qbM8SKaNhvFXn4iNR7dVFTnEAUn0L+XSherMjDMQorN3nh0tvDeXyF9gT9JfI6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cHJ61inV;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0E6606A691
	for <linux-fbdev@vger.kernel.org>; Mon,  7 Dec 2026 14:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC0E6606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cHJ61inV
DKIM2-Signature:  i=1; m=1; t=1796655372;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LWZiZGV2QHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:sjqQM3B44z7Ew0wEsmtO4ihpF9sF
   hJC3WM9x+mcwAoRAfwfXi5iLEKH76l7L2RbZJpgw4XKhkatmwSEap60ws8kLkOPopxm3iXlC4NJ
   Mb7OsB0QqfWQYAV7KNF9U0IheFOoB1sNk/wgLz89QQOCSPy81V1+11/rPvkZY2E10Od4LzCQOHz
   zEIrR/kB2+U1Mn1Er0vqezVt1gxjvRLK4eIgsZnnFAW3jVySZMBb4lvVnY2ZvbJdvsm+uJKVZMu
   Fy3Xaf5ilL9FehlFbs3fu4EQ3m1fSvaKI5CtbQi+GzSqspovEj9LwL+t51c4nvztEt46W4CZsSQ
   ijP/gHJy/yLRjw==;
Message-Instance:  m=1;
 h=sha256:
   rveL8ENvd59zCxL6XCXLCBTAlUZIuhRYXFVqab9RvbM=:
   m5CELi8R0/8z0ZJnKS7BTA60FA6Bw1yoikFahRQ41TI=,
  sha512:
   xOLIcoZcpHgguTWxZyt24cW9t4S1pDTjEQ1lORo12QBwXtPdUIHo6suvgGrEuBGDyqnvkxKOo7Jxw9Q9fk224Q==:
   thnixaGcMY4BabjCVbgIQGiBWVt7tJr0SgYARYX4NukRlt2lXrGSc8FlIwPwrXhso7fpCgA/C4qvgKtcDhMVmQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796655369; x=1797260169; i=deller@gmx.de;
	bh=lVoyJhD7IFPLH3yXU2b3ctGm7R+R/Di/xKz69Qf/Ci4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=cHJ61inVlDIhKUdtw8SfH53iDmjyh2MIS8tVj/rYK37nOSbt+XfAYkKNuVlbMh9y
	 GPESw8DQ19Ne3wREVi9OgnYcAPjCcNa7J6eTRw0VFjuwXTbS9s06hr9nR8EWEwFXJ
	 2ytHIVXI212tpxR+a5rozz+FE0y5eB1DzKZSJJytIgZt+zOlBYhL5g7DTdmtJ1SX+
	 eP8RgsSJlbdlLIdaXy26i8lPQtSm9b8becqgqrQ2UBvu+CuWLhqTtzFvHJDQqia0n
	 caUnrp0kyzo3cV3AazrvilYHVYB4IMsYLhRSqfaVu3yHVqohL2u+VtP67H7fYf4q1
	 gasZ7d79Hku3HzeCWg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N3se2-1ya0Ua3kDQ-00uJwV; Mon, 07
 Dec 2026 15:56:09 +0100
Message-ID: <b5dc32d2-a365-467f-b374-7c8ac5b4374e@gmx.de>
Date: Mon, 7 Dec 2026 15:56:07 +0100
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
Subject: Re: [PATCH 06/08] viafb: fix and expand list of display modes
To: Johann Klammer <klammerj@a1.net>, FlorianSchandinat@gmx.de,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org
References: <ad6f0df9-2f29-45ca-a6ce-106f6d580d10@a1.net>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 xsFNBF3Ia3MBEAD3nmWzMgQByYAWnb9cNqspnkb2GLVKzhoH2QD4eRpyDLA/3smlClbeKkWT
 HLnjgkbPFDmcmCz5V0Wv1mKYRClAHPCIBIJgyICqqUZo2qGmKstUx3pFAiztlXBANpRECgwJ
 r+8w6mkccOM9GhoPU0vMaD/UVJcJQzvrxVHO8EHS36aUkjKd6cOpdVbCt3qx8cEhCmaFEO6u
 CL+k5AZQoABbFQEBocZE1/lSYzaHkcHrjn4cQjc3CffXnUVYwlo8EYOtAHgMDC39s9a7S90L
 69l6G73lYBD/Br5lnDPlG6dKfGFZZpQ1h8/x+Qz366Ojfq9MuuRJg7ZQpe6foiOtqwKym/zV
 dVvSdOOc5sHSpfwu5+BVAAyBd6hw4NddlAQUjHSRs3zJ9OfrEx2d3mIfXZ7+pMhZ7qX0Axlq
 Lq+B5cfLpzkPAgKn11tfXFxP+hcPHIts0bnDz4EEp+HraW+oRCH2m57Y9zhcJTOJaLw4YpTY
 GRUlF076vZ2Hz/xMEvIJddRGId7UXZgH9a32NDf+BUjWEZvFt1wFSW1r7zb7oGCwZMy2LI/G
 aHQv/N0NeFMd28z+deyxd0k1CGefHJuJcOJDVtcE1rGQ43aDhWSpXvXKDj42vFD2We6uIo9D
 1VNre2+uAxFzqqf026H6cH8hin9Vnx7p3uq3Dka/Y/qmRFnKVQARAQABzRxIZWxnZSBEZWxs
 ZXIgPGRlbGxlckBnbXguZGU+wsGRBBMBCAA7AhsDBQsJCAcCBhUKCQgLAgQWAgMBAh4BAheA
 FiEERUSCKCzZENvvPSX4Pl89BKeiRgMFAl3J1zsCGQEACgkQPl89BKeiRgNK7xAAg6kJTPje
 uBm9PJTUxXaoaLJFXbYdSPfXhqX/BI9Xi2VzhwC2nSmizdFbeobQBTtRIz5LPhjk95t11q0s
 uP5htzNISPpwxiYZGKrNnXfcPlziI2bUtlz4ke34cLK6MIl1kbS0/kJBxhiXyvyTWk2JmkMi
 REjR84lCMAoJd1OM9XGFOg94BT5aLlEKFcld9qj7B4UFpma8RbRUpUWdo0omAEgrnhaKJwV8
 qt0ULaF/kyP5qbI8iA2PAvIjq73dA4LNKdMFPG7Rw8yITQ1Vi0DlDgDT2RLvKxEQC0o3C6O4
 iQq7qamsThLK0JSDRdLDnq6Phv+Yahd7sDMYuk3gIdoyczRkXzncWAYq7XTWl7nZYBVXG1D8
 gkdclsnHzEKpTQIzn/rGyZshsjL4pxVUIpw/vdfx8oNRLKj7iduf11g2kFP71e9v2PP94ik3
 Xi9oszP+fP770J0B8QM8w745BrcQm41SsILjArK+5mMHrYhM4ZFN7aipK3UXDNs3vjN+t0zi
 qErzlrxXtsX4J6nqjs/mF9frVkpv7OTAzj7pjFHv0Bu8pRm4AyW6Y5/H6jOup6nkJdP/AFDu
 5ImdlA0jhr3iLk9s9WnjBUHyMYu+HD7qR3yhX6uWxg2oB2FWVMRLXbPEt2hRGq09rVQS7DBy
 dbZgPwou7pD8MTfQhGmDJFKm2jvOwU0EXchrcwEQAOsDQjdtPeaRt8EP2pc8tG+g9eiiX9Sh
 rX87SLSeKF6uHpEJ3VbhafIU6A7hy7RcIJnQz0hEUdXjH774B8YD3JKnAtfAyuIU2/rOGa/v
 UN4BY6U6TVIOv9piVQByBthGQh4YHhePSKtPzK9Pv/6rd8H3IWnJK/dXiUDQllkedrENXrZp
 eLUjhyp94ooo9XqRl44YqlsrSUh+BzW7wqwfmu26UjmAzIZYVCPCq5IjD96QrhLf6naY6En3
 ++tqCAWPkqKvWfRdXPOz4GK08uhcBp3jZHTVkcbo5qahVpv8Y8mzOvSIAxnIjb+cklVxjyY9
 dVlrhfKiK5L+zA2fWUreVBqLs1SjfHm5OGuQ2qqzVcMYJGH/uisJn22VXB1c48yYyGv2HUN5
 lC1JHQUV9734I5cczA2Gfo27nTHy3zANj4hy+s/q1adzvn7hMokU7OehwKrNXafFfwWVK3OG
 1dSjWtgIv5KJi1XZk5TV6JlPZSqj4D8pUwIx3KSp0cD7xTEZATRfc47Yc+cyKcXG034tNEAc
 xZNTR1kMi9njdxc1wzM9T6pspTtA0vuD3ee94Dg+nDrH1As24uwfFLguiILPzpl0kLaPYYgB
 wumlL2nGcB6RVRRFMiAS5uOTEk+sJ/tRiQwO3K8vmaECaNJRfJC7weH+jww1Dzo0f1TP6rUa
 fTBRABEBAAHCwXYEGAEIACAWIQRFRIIoLNkQ2+89Jfg+Xz0Ep6JGAwUCXchrcwIbDAAKCRA+
 Xz0Ep6JGAxtdEAC54NQMBwjUNqBNCMsh6WrwQwbg9tkJw718QHPw43gKFSxFIYzdBzD/YMPH
 l+2fFiefvmI4uNDjlyCITGSM+T6b8cA7YAKvZhzJyJSS7pRzsIKGjhk7zADL1+PJei9p9idy
 RbmFKo0dAL+ac0t/EZULHGPuIiavWLgwYLVoUEBwz86ZtEtVmDmEsj8ryWw75ZIarNDhV74s
 BdM2ffUJk3+vWe25BPcJiaZkTuFt+xt2CdbvpZv3IPrEkp9GAKof2hHdFCRKMtgxBo8Kao6p
 Ws/Vv68FusAi94ySuZT3fp1xGWWf5+1jX4ylC//w0Rj85QihTpA2MylORUNFvH0MRJx4mlFk
 XN6G+5jIIJhG46LUucQ28+VyEDNcGL3tarnkw8ngEhAbnvMJ2RTx8vGh7PssKaGzAUmNNZiG
 MB4mPKqvDZ02j1wp7vthQcOEg08z1+XHXb8ZZKST7yTVa5P89JymGE8CBGdQaAXnqYK3/yWf
 FwRDcGV6nxanxZGKEkSHHOm8jHwvQWvPP73pvuPBEPtKGLzbgd7OOcGZWtq2hNC6cRtsRdDx
 4TAGMCz4j238m+2mdbdhRh3iBnWT5yPFfnv/2IjFAk+sdix1Mrr+LIDF++kiekeq0yUpDdc4
 ExBy2xf6dd+tuFFBp3/VDN4U0UfG4QJ2fg19zE5Z8dS4jGIbLg==
In-Reply-To: <ad6f0df9-2f29-45ca-a6ce-106f6d580d10@a1.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:w/TT8soubj3mYq5Ny1kdxq02SdXlVakj9nZNAk/zXIbb1DiTiEl
 BG595sQAPbX90fvPhosqEeJVwZjlvA6mLl3pAYj8EsSoXZ4ZycelfnBPIGm3KGUdtVmb8KG
 tfet0aOFWM8djUNUPPHQSLONEcOfh3+XYbsnLy4Tos/upXOEw5Q+VIkjo9rICVLSd3OyN0U
 C1pUnqHh6Y5RjzCBvBwfQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:4BQDwEbgIQ8=;py1G/X6twzU4XnPAlG1o+DwadiZ
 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
 TBHLkKUCEMPpP/U8MOCxPmzO

On 12/5/26 23:24, Johann Klammer wrote:
> this adds several lo-resolution modes.

maybe you should explain why you need those?

> the lo-re modes only work on IGA1. IGA2 lacks the necessary. clock
> divider and doublescan. also fixes some modes that failed to modeset
> because dimensions weren't multiples of eight (1366x768), one that was
> mismatched between fb.modes and the table(1440x1050) and thus failed to
> set. 1024x600 had excessive line jitter. GPT6 changed the margins to.
> center it on the display and modified the clock. The chatbot's suspicion
> was that the pll running with rdiv=3D=3D0  {99, 99, 29, 0} (48.88 MHz) h=
as a
> bad duty cycle or oscillates, or that the hblank calculation was off by
> one. What originally fixed it was flipping the hsync bit via
> ''
> python3 -c 'f=3Dopen("/dev/port","wb",buffering=3D0); f.seek(0x3c2); f.w=
rite(b"\x0f")'
> ''
> chatbot says that's not valid by the VESA standard, so dropped.
> Anyway, there was a bug. now it's gone. The fudged timing seems to have
> fixed it. After I got X working, I get snow at 1920x1080 60 Hz@32bpp on
> ME6000.=20

what is ME6000?

maybe split patch in to patches.
One which adds new modes, the other one fixes modeline bugs (which could t=
hen
be added a "stable" tag for backporting.

> Likely a bandwidth problem as the clock is over 133MHz. Reducing
> the frequency helped, so there's a 1920x1080 50Hz mode in there now. I h=
ad
> tried a reduced blanking too, but those. seem not to work ok on a vga
> output. Reducing bpp helps, too.
>=20
> Co-developed-by: [GPT-6]
> Signed-off-by: Johann Klammer <klammerj@a1.net>
> ---
> diff '--color=3Dauto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '=
*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gen=
too.orig/drivers/video/fbdev/via/viamode.c linux-7.3.0-gentoo.work/drivers=
/video/fbdev/via/viamode.c
> --- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/viamode.c	2026-11-04=
 08:38:55.000000000 +0100
> +++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/viamode.c	2026-12-05=
 21:33:03.392382585 +0100
> @@ -255,6 +255,33 @@ struct VPITTable VPIT =3D {
>   /********************/
>  =20
>   static const struct fb_videomode viafb_modes[] =3D {
> +        /* 320x200 @ 70 Hz, 31.5 kHz hsync, 8:5 aspect ratio */
> +        { NULL, 70, 320, 200, 79440, 24, 8, 20, 4, 48, 1, 0,FB_VMODE_DO=
UBLE,0 },
> +        /* 320x240 @ 60 Hz, 31.5 kHz hsync, 4:3 aspect ratio */
> +        { NULL, 60, 320, 240, 79440, 24, 8, 16, 5, 48, 1, 0, FB_VMODE_D=
OUBLE,0 },
> +        /* 320x240 @ 72 Hz, 36.5 kHz hsync */
> +        { NULL, 72, 320, 240, 63492, 24, 8, 16, 4, 48, 2, 0, FB_VMODE_D=
OUBLE,0 },
> +        /* 400x300 @ 56 Hz, 35.2 kHz hsync, 4:3 aspect ratio */
> +        { NULL, 56, 400, 300, 55555, 64, 16, 10, 1, 32, 1, 0,FB_VMODE_D=
OUBLE,0 },
> +        /* 400x300 @ 60 Hz, 37.8 kHz hsync */
> +        { NULL, 60, 400, 300, 50000, 48, 16, 11, 1, 64, 2, 0, FB_VMODE_=
DOUBLE,0 },
> +        /* 400x300 @ 72 Hz, 48.0 kHz hsync */
> +        { NULL, 72, 400, 300, 40000, 32, 24, 11, 19, 64, 3,     0, FB_V=
MODE_DOUBLE,0 },
> +        /* 480x300 @ 56 Hz, 35.2 kHz hsync, 8:5 aspect ratio */
> +        {NULL, 56, 480, 300, 46176, 80, 16, 10, 1, 40, 1, 0,      FB_VM=
ODE_DOUBLE,0 },
> +        /* 480x300 @ 60 Hz, 37.8 kHz hsync */
> +        {NULL, 60, 480, 300, 41858, 56, 16, 11, 1, 80, 2, 0, FB_VMODE_D=
OUBLE,0 },
> +        /* 480x300 @ 63 Hz, 39.6 kHz hsync */
> +        {NULL, 63, 480, 300, 40000, 56, 16, 11, 1, 80, 2, 0,FB_VMODE_DO=
UBLE,0 },
> +        /* 480x300 @ 72 Hz, 48.0 kHz hsync */
> +        {NULL, 72, 480, 300, 33386, 40, 24, 11, 19, 80, 3, 0,FB_VMODE_D=
OUBLE, 0 },
> +	/* 512x384 @ 60 Hz, 48.4 kHz hsync, 4:3 aspect ratio */
> +	{ NULL, 60, 512, 384, 30769, 80, 16, 15, 1, 64, 3, 0, FB_VMODE_DOUBLE,=
 0 },
> +        /* 512x384 @ 78 Hz, 31.50 kHz hsync */
> +        { NULL, 78, 512, 384, 49603, 48, 16, 16, 1, 64, 3, 0, FB_VMODE_=
NONINTERLACED,0 },
> +        /* 512x384 @ 85 Hz, 34.38 kHz hsync */
> +        { NULL, 85, 512, 384, 45454, 48, 16, 16, 1, 64, 3, 0,FB_VMODE_N=
ONINTERLACED,0 },

the coding style of your added lines (above) do not match the lines below.
Please keep the same coding style.

> +	{NULL, 60, 640, 240, 39682, 48, 16, 16, 5, 96, 1, 0, FB_VMODE_DOUBLE, =
0},
>   	{NULL, 60, 480, 640, 40285, 72, 24, 19, 1, 48, 3, FB_SYNC_VERT_HIGH_A=
CT, 0, 0},
>   	{NULL, 60, 640, 480, 39682, 48, 16, 33, 10, 96, 2, 0, 0, 0},
>   	{NULL, 75, 640, 480, 31746, 120, 16, 16, 1, 64, 3, 0, 0, 0},
> @@ -272,7 +299,7 @@ static const struct fb_videomode viafb_m
>   	{NULL, 60, 848, 480, 31565, 104, 24, 12, 3, 80, 5, FB_SYNC_VERT_HIGH_=
ACT, 0, 0},
>   	{NULL, 60, 856, 480, 31517, 104, 16, 13, 1, 88, 3, FB_SYNC_VERT_HIGH_=
ACT, 0, 0},
>   	{NULL, 60, 1024, 512, 24218, 136, 32, 15, 1, 104, 3, FB_SYNC_VERT_HIG=
H_ACT, 0, 0},

I don't know if the changed lines below are correct.
Maybe some graphics expert can judge, but since you tested it, I will trus=
t you...

> -	{NULL, 60, 1024, 600, 20423, 144, 40, 18, 1, 104, 3, FB_SYNC_VERT_HIGH=
_ACT, 0, 0},
> +	{NULL, 60, 1024, 600, 20202, 112, 88, 10, 1, 120, 3, FB_SYNC_VERT_HIGH=
_ACT, 0, 0},
>   	{NULL, 60, 1024, 768, 15385, 160, 24, 29, 3, 136, 6, 0, 0, 0},
>   	{NULL, 75, 1024, 768, 12703, 176, 16, 28, 1, 96, 3, FB_SYNC_HOR_HIGH_=
ACT | FB_SYNC_VERT_HIGH_ACT, 0, 0},
>   	{NULL, 85, 1024, 768, 10581, 208, 48, 36, 1, 96, 3, FB_SYNC_HOR_HIGH_=
ACT | FB_SYNC_VERT_HIGH_ACT, 0, 0},
> @@ -294,12 +321,11 @@ static const struct fb_videomode viafb_m
>   	{NULL, 75, 1280, 1024, 7409, 248, 16, 38, 1, 144, 3, FB_SYNC_HOR_HIGH=
_ACT | FB_SYNC_VERT_HIGH_ACT, 0, 0},
>   	{NULL, 85, 1280, 1024, 6351, 224, 64, 44, 1, 160, 3, FB_SYNC_HOR_HIGH=
_ACT | FB_SYNC_VERT_HIGH_ACT, 0, 0},
>   	{NULL, 60, 1360, 768, 11759, 208, 72, 22, 3, 136, 5, FB_SYNC_HOR_HIGH=
_ACT | FB_SYNC_VERT_HIGH_ACT, 0, 0},
> -	{NULL, 60, 1368, 768, 11646, 216, 72, 23, 1, 144, 3, FB_SYNC_VERT_HIGH=
_ACT, 0, 0},
>   	{NULL, 50, 1368, 768, 14301, 200, 56, 19, 1, 144, 3, FB_SYNC_VERT_HIG=
H_ACT, 0, 0},
>   	{NULL, 60, 1368, 768, 11646, 216, 72, 23, 1, 144, 3, FB_SYNC_VERT_HIG=
H_ACT, 0, 0},
>   	{NULL, 60, 1440, 900, 9372, 232, 80, 25, 3, 152, 6, FB_SYNC_VERT_HIGH=
_ACT, 0, 0},
>   	{NULL, 75, 1440, 900, 7311, 248, 96, 33, 3, 152, 6, FB_SYNC_VERT_HIGH=
_ACT, 0, 0},
> -	{NULL, 60, 1440, 1040, 7993, 248, 96, 33, 1, 152, 3, FB_SYNC_VERT_HIGH=
_ACT, 0, 0},
> +	{NULL, 60, 1440, 1050, 7993, 248, 96, 33, 1, 152, 3, FB_SYNC_VERT_HIGH=
_ACT, 0, 0},
>   	{NULL, 60, 1600, 900, 8449, 256, 88, 26, 3, 168, 5, FB_SYNC_VERT_HIGH=
_ACT, 0, 0},
>   	{NULL, 60, 1600, 1024, 7333, 272, 104, 32, 1, 168, 3, FB_SYNC_VERT_HI=
GH_ACT, 0, 0},
>   	{NULL, 60, 1600, 1200, 6172, 304, 64, 46, 1, 192, 3, FB_SYNC_HOR_HIGH=
_ACT | FB_SYNC_VERT_HIGH_ACT, 0, 0},
> @@ -314,6 +340,7 @@ static const struct fb_videomode viafb_m
>   	{NULL, 60, 1280, 720, 13484, 216, 112, 20, 5, 40, 5, FB_SYNC_VERT_HIG=
H_ACT, 0, 0},
>   	{NULL, 50, 1280, 720, 16538, 176, 48, 17, 1, 128, 3, FB_SYNC_VERT_HIG=
H_ACT, 0, 0},
>   	{NULL, 60, 1920, 1080, 5776, 328, 128, 32, 3, 200, 5, FB_SYNC_VERT_HI=
GH_ACT, 0, 0},
> +	{NULL, 50, 1920, 1080, 7067, 312, 112, 26, 3, 200, 5, FB_SYNC_VERT_HIG=
H_ACT, 0, 0},
>   	{NULL, 60, 1920, 1200, 5164, 336, 136, 36, 3, 200, 6, FB_SYNC_VERT_HI=
GH_ACT, 0, 0},
>   	{NULL, 60, 1400, 1050, 8210, 232, 88, 32, 3, 144, 4, FB_SYNC_VERT_HIG=
H_ACT, 0, 0},
>   	{NULL, 75, 1400, 1050, 6398, 248, 104, 42, 3, 144, 4, FB_SYNC_VERT_HI=
GH_ACT, 0, 0} };

