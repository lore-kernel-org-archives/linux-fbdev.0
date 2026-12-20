Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=63.250.43.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769480;
	b=LVYnQyVho6tFmu0X2aWxWnJ4d2yuLwD3hqdd/5mGSPrCMaV+uklXEWd+YrzdJgfoMZl+
	 u89UEdBHlJfdt6Du28iB416j4d35LpuWdn1jiTFR3LZ0CiwIrxVfIkQ+RvPrzx4mMu04z
	 q+0pjLiE6odowuVdxGIwDi4M2ELcgE7oF+YqTti7Y9pi3C4RWhUzaoU5qe6g+sfcXwtj+
	 6VfigfT6pdpgp21uRt5Alem/2r127T54NTPxHu6/IhPcDd30XeOnwFAQd8bOOJg/LDIUW
	 kwc/n3Zr6f0U9ahwIjAFcgsGlrImLUYN9ZNhH1tLDYG3XYTjKuXZ3m4Qg+aNJf5oIWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769480;
	h=DMARC-Filter:Received:DKIM-Signature:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:X-Envelope-From;
	bh=EL7uWAAcAOTh7XUb7AiN3Y4xGRMYixBborsqjJaNqDo=;
	b=aHX/Mf4+88Wk/R1mREJi+CNnYfl2H/v9PNeeczBamii+hTnsgySEqeXzK6HDBa8uXVP9
	 p4F8lavQuF8O+ivRtMZJJPFhaQj4v/uXxh1R3hj2QngTXbi5fK+6Ac5IjTo0UmqQtwX/h
	 rG0J60Co/7Qi8Jmvr3E+yJN2Il1tPjLSSmzT+8KXMROWFEbdAqG+OcQ9Qs+S/w8lkrnGZ
	 pZArrW3KBxgnHmf9Y2vdpNTxhepLd67YKzYejcGTifFKqYuH4ynCXKLNnWFYsgSIW7gSE
	 G8S88u41KGLUTNTtcnPrb+OqKnHP6c+zPwB2XRfE+S2nPWv9D6yvLqHzL/2G0+oSJTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=Nsd5EzJQ;
	arc=none smtp.remote-ip=63.250.43.98
Received: from out-2uec-a98.jellyfish.systems (out-2uec-a98.jellyfish.systems [63.250.43.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5BD606A31A
	for <linux-fbdev@vger.kernel.org>; Sun, 20 Dec 2026 12:24:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA5BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=Nsd5EzJQ
Received: from DESKTOP-OMEN.lan (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jsgYk00Klz8sWN;
	Sun, 20 Dec 2026 12:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1797769466;
	bh=EL7uWAAcAOTh7XUb7AiN3Y4xGRMYixBborsqjJaNqDo=;
	h=To:Cc:Subject:Date:In-Reply-To:References:From:From;
	b=Nsd5EzJQ/iRGRykJcECSikt9DBdO3Vdr9+lw0xUuFB1z7KbXgD4m/60Ui4wBg6hPk
	 w4/Rn3pHDkh0C5cAFD617lwC0DpLKiNP44WSxK31aj7l0q6s1K/nYzJsB1WryJAzQk
	 hBE35ylITUYSt67g36B2SwrvZ7WBZvgX7GLml3u/vXgOzoJzYkt/rE0OfxE9QgtDVK
	 oU+3qx8zpawDbJrHMgqKJExlZlCy9KMrU3j102eohekDMhC/ThuLXQBpI82ZMi9lzs
	 JmQhmS5ZP81m0DOkCM8gNDX6FHW8OSHhyXRioSMYSmaZtYygJ+hebeq0wvJ2lrTXOM
	 uykP3AmgfMbpQ==
To: deller@gmx.de
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-omap@vger.kernel.org
Subject:
 Re: [PATCH 1/4] fbdev: omapfb: Copy compatible strings with measured lengths
Date: Sun, 20 Dec 2026 13:24:24 +0100
Message-ID: <20261220132424.11018-1-github@ilyasm.dev>
In-Reply-To: <5f3154ec-07b0-423c-88ef-55dc25d3139c@gmx.de>
References: <5f3154ec-07b0-423c-88ef-55dc25d3139c@gmx.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ilyas Mallah <github@ilyasm.dev>
X-Envelope-From: github@ilyasm.dev

On 12/20/26 11:41, Helge Deller wrote:
> has this been runtime tested?

It has now, on a booted kernel, though not on OMAP hardware.

QEMU 10.2 has no OMAP2+ machine, so I booted an ARM kernel with
the OMAP DSS boot init built in. The config is multi_v7_defconfig
with ARCH_OMAP3, DRM_OMAP off and FB_OMAP2=m, so only
omapdss-boot-init.c is built in and no DSS driver probes. It ran
under qemu-system-arm -M virt -cpu cortex-a15 (gcc 15.2). The
device tree is the virt one plus a "ti,omap3-dss" node whose
endpoints lead to an encoder and panels with these compatibles:
"panel-dpi", three strings, five strings including an empty one,
an empty string, an already prefixed "omapdss,..." first string,
and a disabled panel. A static init reads every compatible
property from /sys/firmware/devicetree/base and powers off.

I booted the same config and device tree twice, on 7c63fbf3688a
(your for-next base) and on fb23576894 (patch 1/4 on top). With
initcall_debug, omapdss_boot_init() runs and returns 0 in both.
The dumped compatible properties are byte for byte identical:
the encoder and the panels get "omapdss," in front of every
string, the already prefixed one and the disabled panel stay as
they were, and the DSS node and its own children are untouched.
dmesg differs only in timestamps and the function size.

So the patch keeps the old behaviour for every property shape the
init code walks here. The hardware paths are untouched by it. The
script, device tree and logs are available if you want them.

Ilyas
