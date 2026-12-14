Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797239342;
	b=ZKztw/yZ8PZ9MSltrW477yXE9UIoK71ZWp7sXFX0Ld/LkGtdQS+1fHAd6yMfk4YAs7oT
	 Xmd9YksitpYjAIO6BJNZyYvfNtnczYZ3UelOUnThKzIunnC5uxJHppI2pMuvwZ7duBCXa
	 Hx2vmTkyHggiFWCnPVMGMJBwNV7IpedgaeMavbdlS7gIVWf5C8RuC39clV08yKuL5JVQN
	 joYmKDYomOKUcVbsu4mhVGm3n+gEiGo65vYYpkegJjgKDlxB/9+w/VAJnQRRN5Lb/d4Mi
	 lOOuD4E1OM1kvZKeacMgK6OWu2t6qm97kDl3sTR7uWnZGd6wkcCfe38UojltsX3rCCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
	b=GJQv40mdmgABrAmsV2p7w9ESdP04W4OFwAt/jchtOb8I4HpCM51LHnzYsLM3uO0Vf7di
	 UllefHM9I6WzrftVxD5lSM8VqO2kcowhPs2vdf6N4Jp3s0QWugo/I1ijzDlrJ41dOHscJ
	 kXRtGC0byIb40kA1+A1Stv8G1p/8lkJGOuxbKSAuLSJqoImjU/iLjDzZ7FerckN8upoDX
	 K5xxYnFxueztFanOW6mrPROidapfRmYqpPk5QWkhaf4OmOjBmAzSqb3w83voROzjYToa3
	 nmg3H1lEs4sOYIAaOWaQ98CHK+ZoarxOOymOGbN1dnzgC5jlSkkty8/KLb6dH4ByHcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVDEr50D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E03606DDBB
	for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 09:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E03606DDBB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVDEr50D
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5364d86f7f0so34936641cf.1
        for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 01:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797239340; cv=none;
        d=google.com; s=arc-20260327;
        b=ORpQhD9J+qxyxELxf1TpXUV7KqH+nK9a1x3VPIVeh8mSWuVrNyhLNS31b7TUHyUmO2
         E+NNidUIQUEj48xlXdcCsaTSGGPz3YqAmpjM4H1rGdYdMPEoqCBCSaN39jeFmYpJcgBD
         eqXdhJ5Q4EEYC4DMw89LRDrNNnQp/2tdp8ctQRQdUVgj+TyMSvXMz2nbv8fwiC8cg1b7
         DsOynyoIcuiUVImDNTO14+HxFNgwuE8hBLnu6fy17k2MMRivP0BOMmwxXFQTRryEeODH
         kcWoj8vm8mXqSbMtOELEAGT9imsd+ixUk9z/CwJ2TGptimLP9aDa3HeDQR193CdxY+oR
         ow0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
        fh=OObqZrMbzcdGAorn2Bt35s1hg2CZqDa+CDmOGYfpi6M=;
        b=J2+0xwYdSVMOhviF3/UtSGy1SN3lpJpt4ZU7D5DrdtwC9nTxXoGNgw2cjyWEoZcLe3
         S80t9ujunfvTPVpz/I5YJ4N56wt1nv8dFpy5G1YPuyzgpZL61jlVE7L9FcRYVLEL9dr2
         AXsWjbwEHnJinUF6Kpq2odDq1XyPBGxviBZ7sEzbELI+SraBKktkVYCyHPa3v/tSjX3V
         5urXfth2vLzMpALm6qyStrfCs7MjBqViBYswzQzgeMMV/4JoglIiQNj60Vb5NXpgaSNU
         Q1K88L4OtPQVQ9E/PC7Ix9lY+rPe5CU3WwoJDbBl666bj3aeFuvP5yVZg6Z77xwGtqor
         qMVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797239340; x=1797844140; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
        b=uVDEr50DIpF+vikn+0gj+DLUMsy954q1FPcJQm5E2iADAooryZGzMqAANesmMlN8Dj
         zE+ywnzTPg8Hue0bJ2y3xk2Vg7sYluUKKhLxFCFsRrhw/3v4HpY3ZPVESE0WBAB7I9QY
         x5R9mIq3f01HQB7J04p8C4Hg70h931f+MHZUsX/vKN5y6PIspaRcmBNqnw+grtn1ceoF
         S2MxYax+5wlpf3kuoSj4FQxsCz0GGo2HvQPyK1mC1/L0FZQqttZAkfzlovIweqq50D+9
         XVm1kfNFEfWlB9PcXzoPjVwnRsssFIxk2I/bg0G12/FZ8d2kxpeGykH5NM+s4Dacflri
         m7Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239340; x=1797844140;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
        b=OK0ZkmeIUE+poaV8mv6VsHz0QOYAEKwnW9M+fKNXGjXSFFbQ5tCJ1UkmpHKHJqm+P/
         HuBEaw5F4Azpdoo5Sl0tVKpxDDpiAFeIyjMm1gCdCxQHSO8u061VMIzqSJw0kao1z1Ue
         5C5k+2Iq9yUO2l5AW8cH7qHhiKn2ZD7QsfbgioAHSeTfCEr06f3BJvRFQQsKW5QVgL2/
         c3hExTJBOhdY1tGu/RyzSAvTvv/oM2/pzbjvIVjtsG8kFx2r5IFx/XQ8BUmCX+x78yQ4
         lb/PbveIUITYPB8ZUIqAhRfhVVFIOdbPNzCLt6GwSBSuIL372YWz5VmaqDmMLM9KZFn7
         uMzg==
X-Forwarded-Encrypted: i=1; AL+hErHHgugvxKjz0DDAnWwhCOKp/Aw3t24SMAA0myyqHbzGfvnqUClVP2tcbeFVbcHJ1zpgH3Fd1U9Y34xsOw==@vger.kernel.org
X-Gm-Message-State: APuU4Z855bVcHuH3eUn74O8ukJOIk2bNVhNQfhtgxlaXld/5MzEbYIQr
	P4/9fCNpYX6uogaw8IZTnDHU4jRKzMHUAP6lGQXkLS6/1dh4hKt5CnXPVAawkv2q8Kj8OcoSuvX
	b98vbQ3uUratL63QQ8UFqhU2Qatkq2os=
X-Gm-Gg: AZFdTZcmS53rlYqMNKJq2EbiRPvCMYEsiZF6moEvWeVpJPUZjSlf0jf+6t3XNrgwn7M
	0JK9mFpzCxQm//qBI0S6NnlMWVSX2jebFi+OzNJnaPT/cRf7Xy2cTI+JAvA92op8CIExEVuta78
	Ro+5EsG6WX70f0qFRYNnnMhsJ0UJGQYVNN5Y84Iw9a5NF1UkS9UNjlVN2Jz4c7nRbzlneL+xQsE
	Kw9JDcBm8wpinkfD96eNv4TZquJiib467//vTGSW1hggmzNFLocHatVgzKLkoDha/WG1C0mWTwU
	BEOtCGjDI2l0K2NFpXb+DghqPUgPAnCFXgrVCUcedgzq6UNHipASsNvmGCLlo727aLCEP+pu5DJ
	DUKfFZd6uUmNtWcgGv05ASioo2oEitYAjipG3Ja0Gsnn4roFz/gkRpWl/twdHz0uJLqGwb1DbA7
	s5oS75vvBTxmrSWLo=
X-Received: by 2002:ac8:5d09:0:b0:536:252a:dbf8 with SMTP id
 d75a77b69052e-55ea9d7232amr119410121cf.14.1797239340468; Mon, 14 Dec 2026
 01:09:00 -0800 (PST)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>
From: Alexey Charkov <alchark@gmail.com>
Date: Mon, 14 Dec 2026 13:08:51 +0400
X-Gm-Features: Aa3M54p3bqtkp2wOmTSJ8ktTcpjOg_l2VN-CLE-ilt3ryQRlEE1VckqOGH5UYsY
Message-ID: <CABjd4Ywq7D3vNeEw1P6x1hpff7KLNaUmzEfWtEn9z3o4FA3tTg@mail.gmail.com>
Subject: Re: [PATCH] fbdev: vt8500lcdfb: init waitqueue before requesting the IRQ
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Helge Deller <deller@gmx.de>, linux-fbdev@vger.kernel.org, 
	Thomas Fourier <fourier.thomas@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:29=E2=80=AFPM Yuanfu Xie <yuanfuxie@stu.pku.edu.=
cn> wrote:
>
> vt8500lcd_probe() requests the LCD interrupt with request_irq() before
> init_waitqueue_head() initializes fbi->wait, and probe never masks or
> clears the LCDC interrupt status, so an interrupt left pending by the
> bootloader reaches vt8500lcd_handle_irq() while the wait queue is
> still zeroed.  wake_up_interruptible() then treats head.next =3D=3D NULL
> as a list entry and crashes in hard IRQ context even when no task is
> waiting.
>
> Initialize the wait queue before the IRQ is requested; it is embedded
> and has nothing to release, so the later error paths need no changes.
>
> Fixes: d6ff7d0fe22c ("ARM: Add support for the display controllers in VT8=
500 and WM8505")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>
> Compile-tested with the ARM cross toolchain (gcc 13,
> vt8500_v6_v7_defconfig with fbdev enabled) in default and W=3D1
> configurations; the patched object builds without warnings, and the
> patch applies cleanly to v7.4-rc6 (292ac9b693fa).  Runtime testing on
> VT8500 hardware was not possible.  checkpatch --strict is clean.
>
>  drivers/video/fbdev/vt8500lcdfb.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/video/fbdev/vt8500lcdfb.c b/drivers/video/fbdev/vt85=
00lcdfb.c
> index 85c7a99a7d64..d83f85504ef8 100644
> --- a/drivers/video/fbdev/vt8500lcdfb.c
> +++ b/drivers/video/fbdev/vt8500lcdfb.c
> @@ -378,6 +378,8 @@ static int vt8500lcd_probe(struct platform_device *pd=
ev)
>                 goto failed_free_palette;
>         }
>
> +       init_waitqueue_head(&fbi->wait);
> +
>         ret =3D request_irq(irq, vt8500lcd_handle_irq, 0, "LCD", fbi);
>         if (ret) {
>                 dev_err(&pdev->dev, "request_irq failed: %d\n", ret);
> @@ -385,8 +387,6 @@ static int vt8500lcd_probe(struct platform_device *pd=
ev)
>                 goto failed_free_palette;
>         }
>
> -       init_waitqueue_head(&fbi->wait);
> -
>         if (fb_alloc_cmap(&fbi->fb.cmap, 256, 0) < 0) {
>                 dev_err(&pdev->dev, "Failed to allocate color map\n");
>                 ret =3D -ENOMEM;

The fix looks correct to me, but it can't be triggered as described in
the commit message. At power-on reset only the bus error interrupt is
unmasked (because it always is), and the vendor's bootloader (which is
the only one this SoC ever had) never unmasks anything. So I'd rather
drop the Fixes: and Cc: stable here to reduce churn, and adjust the
commit message accordingly.

With that,

Reviewed-by: Alexey Charkov <alchark@gmail.com>

Best regards,
Alexey
