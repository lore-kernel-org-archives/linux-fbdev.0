Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798498382;
	b=iPJIohFWy4lGFFdZSw6Y88sqPDyBQ/R1Cn7tOhTx3i3X6Nd995hDXtST/hWLX3Q8QCVT
	 ZQtPfDh8O7s1pO8tmGINb7tC8buVu0LFkRk1hu7+9NRY0FPFJUHaThvD2S0HKggyelpEy
	 QD5JwMMl4lRdobIhsTRLO2bJcWvOPmKQU3GV+GJ/Qxo4PQuKlL8w/5n98Z+yv7/efsgBb
	 GJzy8QwTj3CaTeQIfeNS4Q89n4wq8FbLIMcfSWq1felpxyX+Iq0fFW5oam3E+yTofB7as
	 NqR85HR1cEyW+tXBQCB7GScWt1RB38X2agfBdJ+Plqkd6qQ3w3iN8x4rtmlJMjPyk5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=70Lp/8n3+YS3CEsRkV5gz2CzCV4Yc4/xALzoXu9kghE=;
	b=jEXYAf6KmUNOTLAGEnzAcf05NDus3z0pAHhu2PcCRc4cgivlIuYKd/3ub9dSw3i8VsW+
	 VNNZwmIq0uhrDsjp5F5h+HHrM/VqmzVZZ2FZAcmcohVlD/sr96WQsDYpasELPvgBc2ox9
	 EWyIPPoyjAPUoUt7uUHjP+y3AFPa9aarMsSNWtP0yrfP3BylkSu57N5XiOnnrHkEdPCB2
	 5W7g5LjUqTYld9AAX/xC7BDdA3+NiULUvjqqnxulfn6PI+qhEm7bUVSaecQ441ckNJuPg
	 gKRJD7sL3COZt9Aaz7GIWWsUyX2x3MXEr93JR9K2rHaT8Jt/b2bWcpYKiCmrMitiWZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s8pFlt/d";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1226A606A31F
	for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 22:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1226A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8pFlt/d
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3c33e7716b3so40226981fa.1
        for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 14:53:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798498380; cv=none;
        d=google.com; s=arc-20260327;
        b=cGyPaL9DJhIC44lSeiDfKDwgInEp+gY+A+wiAnXwyUZNFvE2hiPTYpQ/0Vc5kFBF6r
         CXb9RHQm9/hG5KPTxIZnTK4MS0iIQMdRHiZntGnk7RA/oUzWNOAZiOMuABt9DhZvAQ4q
         lUig/mBS8P838b+nAWRYAJ7IZWV/o5Ci1oYtq87037ZH35SfyfsBQ3EJCNKK3TdxaZ99
         1v/dc4agc41WbqVKyJiNHjCCD1M8YvHXevNmVdrzHjs9xGF+ODwBPzogka9nehrs4hRV
         uz/oxyzI42qsSR7uwGldEJWTq9JNFaWmXkzjVFwGREkuwu+Xc4AxDLWDtv9sqTd7dQIi
         HqEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=70Lp/8n3+YS3CEsRkV5gz2CzCV4Yc4/xALzoXu9kghE=;
        fh=zdzPR+J+9r8IaDYIYFntYXFnrt6bH7U7f7iAoXeLhrY=;
        b=e7P/n8UtZHEEONi7SFWtFr0F9dsosbs6lSbVBp9yJh9raeHdbGJt5qs5fFtYjUjFwX
         e7bdlPSpVsJLVGsMGI3ESTY3aZNlIrkJxlzK5SbQdPzM+e1r1MUE7veaGQPTwuNngCCA
         RRTgxv+lvGx83klDpt5sJpRCv7ZNfwQxURnDoZsQdJvd4XeCxzsXreAA/t/Fi2yPzARN
         Xqu3BDQeE/pM2HZcuaRei966ONeneNzrSw4OimquqOhHHOLEtC/tOtdhZjomqFRDp1ij
         2jbEZop7SbwWKyXYpEdYyf2TSa1mDGNvqh/Rb9EIkYdvFmJLTlhQb68Z8nMxRHRgPBo+
         8tWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498380; x=1799103180; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=70Lp/8n3+YS3CEsRkV5gz2CzCV4Yc4/xALzoXu9kghE=;
        b=s8pFlt/d8wH+rSwjK6WZ7qBow88+1GKV4Txwg1HdPtLvu53i76lt/QIkNd91qnLbJZ
         gxNdEtPDujISsG4wumV1/MQ7dCF9tpwkkBjDzmKJ3QObc1BbDCLh48cBcym1kRs4q4WJ
         zCjoN/djHwboRS9s8sqRfhWIUni0RG2OYHuEYtjnQyvVyiQvJM23K2yKV3isOqsww3x/
         Hb0dP/4RhR/ovWgfogyFhx2majJnh7/J+zoEi6lmBze32L7UGisd9TPsKYgzku6hZtQn
         hZDyf1MlZcRDwbMsoGv2TK2s+rF6mCaVTI51CFCqjpTSdOSTZYjUD+dkSogGhKa8lGjA
         eiJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498380; x=1799103180;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=70Lp/8n3+YS3CEsRkV5gz2CzCV4Yc4/xALzoXu9kghE=;
        b=1g8Fzh7c8oM3/AVHTvfzc/Wl/HZKRAo1SvSXMztUkacWCbSRAIhrURaA3oGlZAZLEJ
         n3AYYehtmZlpaSw0afTb7aHwfh/Z2J/J5MbPa9rtg0Voc+aod0U/1DFllMiW25+mx8bt
         ZYCfC3D27xGpcBbAtb0ovHhfmVM7xARITELfdFkujvD8CO7fktwVkvY1RrnlBt9HmHaC
         68/cj66WoulyAnJ8OurBU45W6tNLaGGvV6MCWKpakJecftZ0L2UJoMU9xppuGQNwD0CM
         zS4BalRimcN343hB4xP2jedoADXCot9NO9RQLlauEIK/fViUU4mtlWdR6BE/oKPna61N
         8J6A==
X-Forwarded-Encrypted: i=1; AL+hErEKp6Orajt0Tk9jJKK4HHYqtFYR81ejzP3o+vw9cx36p4blUGLzio6mEyLJWDnOd8DYUURJsaDQQeyerA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBYbfkiQwUg6P4ZGbOv06D1/nkHgv5VO4UUHB8+epw8+OKVHAK
	KK1smLwjfKy4EYYRHlA4oZck38ee6fse4GSmcC3ZZzy8b2Hm7f4gq/C/6CerLnkN7K6R0K23obn
	QCP1OyJr0edbgOeoy5KsL+GYoxcWkpjM=
X-Gm-Gg: AZFdTZcT7vinmQP10w9P1akEZfPdD+QBp02qu2g5Eds4GlZONIRhlfxKCa8vlm0dmhs
	mD+BMvRcN9618UhgnvDxA97bD+V9iCdAq15TIpzST2zqIcZMm69qrBM/wBZ79bMv54HfnoVskhi
	t9aA7adcV3VuwhGXmTCdO+8wniFx8iv/2egc7/6JBxWPFRxFBT+eE02j9E5DfJuoHBb83csL99z
	bDaHdH+i00WNRxQ5q4+fgMw2jnjClAuuRshlFrqA/6OpvmuPYY+OgUJBdIXlpZ4jP6xYXasgi+n
	bDtZXBGOvPxyBCrEW++yPpBfd2VJ4ltyjDL9pkG4QdqXQqZEegjPo2/SIx+36vPf916zIW/K7tR
	dUSDVdGJEVy+ZtKT0raOPtHUi+4cppP0aPWemIpBRRzcPJhGPcDydyEEu4IUjbCWtzpqokifQoc
	Dza6x2yJ49+37pPA==
X-Received: by 2002:a2e:a98d:0:b0:3b8:71a0:72d8 with SMTP id
 38308e7fff4ca-3c1efa31233mr45197451fa.11.1798498379916; Mon, 28 Dec 2026
 14:52:59 -0800 (PST)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228081652.222726-1-supernitsuasnowpee@gmail.com> <721399ae-9673-4e93-bb53-68430cefde3d@gmx.de>
In-Reply-To: <721399ae-9673-4e93-bb53-68430cefde3d@gmx.de>
From: James Poulos <jamespoulos113@gmail.com>
Date: Tue, 29 Dec 2026 09:52:47 +1100
X-Gm-Features: Aa3M54pFksa9GZ9Qd5jS6Axx5Pr5dE6K89GsTgbRp5wsF3wXFnLiS6tMEslYtkc
Message-ID: <CAL=YPnUJVaMH23dNdbd+WXk3waKwqAqos_Y+YhBOLpjssQzSaw@mail.gmail.com>
Subject: Re: [PATCH] fbdev: omapfb: Request memory regions for DISPC, DSS and VENC
To: Helge Deller <deller@gmx.de>
Cc: tzimmermann@suse.de, linux-fbdev@vger.kernel.org, 
	linux-omap@vger.kernel.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"

On 12/28/26 11:24, Helge Deller wrote:
> I really appreciate your work, but I want to have such code tested on
> real hardware. Too often I had to revert similar patches.

Hi Helge,

Thanks for taking a look. That makes sense, and I'm happy for this to
wait until someone has tested it.

> Isn't OMAP an embedded device? If so, then there are usually no possibly
> conflicting other graphic cards, so there isn't a real problem either....

Agreed, I'm not aware of any real conflict. This is only a cleanup for
the TODO item, not a bug fix.

> Maybe someone with such hardware can test it?

I don't have any OMAP hardware myself. If anyone on linux-omap has a
board running omapfb (CONFIG_FB_OMAP2), a test would be very welcome:

 - the display still comes up as before
 - there are no new "can't request region" errors in dmesg
 - the DISPC, DSS and (if enabled) VENC ranges show up in /proc/iomem
   (read as root)

If nobody can test it, I'm fine with dropping the patch.

For other drivers on that TODO item, would testing in QEMU be enough
for you, or do you only want these changes with real hardware testing?

Thanks,
James

On Mon, 28 Dec 2026 at 21:24, Helge Deller <deller@gmx.de> wrote:
>
> On 12/28/26 09:16, James Poulos wrote:
> > The DISPC, DSS and VENC drivers map their registers with devm_ioremap()
> > without requesting the memory regions first. The ranges are therefore
> > not marked as busy in /proc/iomem, and a conflicting driver that maps
> > the same registers is not detected.
> >
> > Use devm_platform_ioremap_resource(), which requests the region before
> > mapping it. The mappings were already device-managed, so their lifetime
> > does not change. The component framework releases them on unbind, which
> > allows the regions to be requested again on a later bind.
> >
> > The register ranges of these blocks do not overlap in the omap3, omap4,
> > omap5, dra7 and am437x device trees. The omapdrm driver already uses the
> > same helper for the same blocks.
> >
> > Remove the DSSERR() messages, as the helper reports errors itself.
> >
> > This addresses part of the "Request memory regions in all fbdev drivers"
> > item in Documentation/gpu/todo.rst.
> >
> > The code and this changelog were generated with Claude Code (Claude Opus
> > 5.6), which was prompted with the text of that TODO item. Compile-tested
> > only, on x86 with COMPILE_TEST. Not tested on OMAP hardware.
>
> I really appreciate your work, but I want to have such code tested on
> real hardware. Too often I had to revert similiar patches.
> Isn't OMAP an embedded device? If so, then there are usually no possibly
> conflicting other graphic cards, so there isn't a real problem either....
>
> Maybe someone with such hardware can test it?
>
> Helge
>
>
> > Signed-off-by: James Poulos <supernitsuasnowpee@gmail.com>
> > ---
> >   drivers/video/fbdev/omap2/omapfb/dss/dispc.c | 16 +++-------------
> >   drivers/video/fbdev/omap2/omapfb/dss/dss.c   | 16 +++-------------
> >   drivers/video/fbdev/omap2/omapfb/dss/venc.c  | 16 +++-------------
> >   3 files changed, 9 insertions(+), 39 deletions(-)
> >
> > diff --git a/drivers/video/fbdev/omap2/omapfb/dss/dispc.c b/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
> > index cbe3cc545131..3c2c0c3423f3 100644
> > --- a/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
> > +++ b/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
> > @@ -3902,7 +3902,6 @@ static int dispc_bind(struct device *dev, struct device *master, void *data)
> >       struct platform_device *pdev = to_platform_device(dev);
> >       u32 rev;
> >       int r = 0;
> > -     struct resource *dispc_mem;
> >       struct device_node *np = pdev->dev.of_node;
> >
> >       dispc.pdev = pdev;
> > @@ -3913,18 +3912,9 @@ static int dispc_bind(struct device *dev, struct device *master, void *data)
> >       if (!dispc.feat)
> >               return -ENODEV;
> >
> > -     dispc_mem = platform_get_resource(dispc.pdev, IORESOURCE_MEM, 0);
> > -     if (!dispc_mem) {
> > -             DSSERR("can't get IORESOURCE_MEM DISPC\n");
> > -             return -EINVAL;
> > -     }
> > -
> > -     dispc.base = devm_ioremap(&pdev->dev, dispc_mem->start,
> > -                               resource_size(dispc_mem));
> > -     if (!dispc.base) {
> > -             DSSERR("can't ioremap DISPC\n");
> > -             return -ENOMEM;
> > -     }
> > +     dispc.base = devm_platform_ioremap_resource(pdev, 0);
> > +     if (IS_ERR(dispc.base))
> > +             return PTR_ERR(dispc.base);
> >
> >       dispc.irq = platform_get_irq(dispc.pdev, 0);
> >       if (dispc.irq < 0) {
> > diff --git a/drivers/video/fbdev/omap2/omapfb/dss/dss.c b/drivers/video/fbdev/omap2/omapfb/dss/dss.c
> > index 3624a7fbdca8..172298a3cff2 100644
> > --- a/drivers/video/fbdev/omap2/omapfb/dss/dss.c
> > +++ b/drivers/video/fbdev/omap2/omapfb/dss/dss.c
> > @@ -1066,7 +1066,6 @@ static int dss_video_pll_probe(struct platform_device *pdev)
> >   static int dss_bind(struct device *dev)
> >   {
> >       struct platform_device *pdev = to_platform_device(dev);
> > -     struct resource *dss_mem;
> >       u32 rev;
> >       int r;
> >
> > @@ -1076,18 +1075,9 @@ static int dss_bind(struct device *dev)
> >       if (!dss.feat)
> >               return -ENODEV;
> >
> > -     dss_mem = platform_get_resource(dss.pdev, IORESOURCE_MEM, 0);
> > -     if (!dss_mem) {
> > -             DSSERR("can't get IORESOURCE_MEM DSS\n");
> > -             return -EINVAL;
> > -     }
> > -
> > -     dss.base = devm_ioremap(&pdev->dev, dss_mem->start,
> > -                             resource_size(dss_mem));
> > -     if (!dss.base) {
> > -             DSSERR("can't ioremap DSS\n");
> > -             return -ENOMEM;
> > -     }
> > +     dss.base = devm_platform_ioremap_resource(pdev, 0);
> > +     if (IS_ERR(dss.base))
> > +             return PTR_ERR(dss.base);
> >
> >       r = dss_get_clocks();
> >       if (r)
> > diff --git a/drivers/video/fbdev/omap2/omapfb/dss/venc.c b/drivers/video/fbdev/omap2/omapfb/dss/venc.c
> > index ed283029ad95..c9082689cd44 100644
> > --- a/drivers/video/fbdev/omap2/omapfb/dss/venc.c
> > +++ b/drivers/video/fbdev/omap2/omapfb/dss/venc.c
> > @@ -806,7 +806,6 @@ static int venc_bind(struct device *dev, struct device *master, void *data)
> >   {
> >       struct platform_device *pdev = to_platform_device(dev);
> >       u8 rev_id;
> > -     struct resource *venc_mem;
> >       int r;
> >
> >       venc.pdev = pdev;
> > @@ -815,18 +814,9 @@ static int venc_bind(struct device *dev, struct device *master, void *data)
> >
> >       venc.wss_data = 0;
> >
> > -     venc_mem = platform_get_resource(venc.pdev, IORESOURCE_MEM, 0);
> > -     if (!venc_mem) {
> > -             DSSERR("can't get IORESOURCE_MEM VENC\n");
> > -             return -EINVAL;
> > -     }
> > -
> > -     venc.base = devm_ioremap(&pdev->dev, venc_mem->start,
> > -                              resource_size(venc_mem));
> > -     if (!venc.base) {
> > -             DSSERR("can't ioremap VENC\n");
> > -             return -ENOMEM;
> > -     }
> > +     venc.base = devm_platform_ioremap_resource(pdev, 0);
> > +     if (IS_ERR(venc.base))
> > +             return PTR_ERR(venc.base);
> >
> >       r = venc_get_clocks(pdev);
> >       if (r)
>
