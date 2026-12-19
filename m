Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638983;
	b=ISxatZorTbiZPdruYqSPIozTBIWrJgp/nb/EGgoQBDsCqA188eBisZY75iMW+rRdsWGR
	 lKta0BqW8jef7Mo9e1N7acjNv5n7AKge+uv5Jb4Ccssfhaur/3HuXuWJux6birys/8XSi
	 jeeOX7ZxesvoCH8ZgZmzcXAC8KMpcuCYN9oRdsZWLeLU6BB/aw/2YmGNs2G4zmQ2XRWzB
	 Irm3OBmPT3u181nwkSVJnzZ/xMG1mWiEo2m8K0mqmdaQ5g74YkXMO8XTZGRQmtoACjK5j
	 AT0mWd6yIcTJg8yT7Z1gtRvlUA0UifnBBvuUQEvxN9j3vN+eNvE/Qezv5vF/BE8n8BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DB6vlTda/CNuf9EE3Wb20BBfr/Dzh+mp0mlh1kPhWSA=;
	b=zp0tX2PsyJrN+ckDXsj7HJ1LjpjusWclZL1iJ4/Bz9kZQGELUZEaVEPSj4f79vQTizf2
	 UnloHn8GZeGatCCOPH5e5ZQMqSCQsnmh4e7Pj7mlStF5knuwCokvh2E92riHSVS3HgCd8
	 tWKPGoViQMXhby2RQIVcyl4JoRcVqB7yAzYSZhHNOwlk9qMUg2ITDRhapW1ZEulrgxXAS
	 4R35kLd8kmd+LaKVpIiy6zmIdTokQTO/vQrDcA3emmJYCie2MvtzyT7Xi1wlUgbYi0dHI
	 ZaljlkUEXkj+NaBfTW0dkIfMZSBZX/Kj+t/y6sbc2DvKFmhnSn+RHS0CJkXAP8otO+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=arBzqPuP;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B02606A32D
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 00:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B02606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=arBzqPuP
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf160dso2258789c88.1
        for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 16:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638982; x=1798243782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DB6vlTda/CNuf9EE3Wb20BBfr/Dzh+mp0mlh1kPhWSA=;
        b=arBzqPuPCjyce9aaQSe6yZDj3wALrNmh5TeE5PSioIZFqqF6UWgiVVEltHrZkxVQqP
         iEe7p9HyOVckv2nuH3k1m9chNE0kVGlVIh1QHIZDOTukuHL7unNkQy2GbSbEVpxn4+Y2
         RgQ4r5qtirgnj8zS7lQA0UArf3D4euGQzvXesQESsC2bDCEcz5WgZnAU2VzMTC33PV1n
         IYPZrdY0fsmsS1T955JIwtUOo5yhibggoK7SeHDmuG6uktJiNrOuJK8a5j0frif2JaKL
         dFwGDcEoCiMNJAwrg1ubdEllCOmbLPv+82MwWxJgAUSPAbkSX5Gr32fdy41rUTVD5zMQ
         JhnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638982; x=1798243782;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DB6vlTda/CNuf9EE3Wb20BBfr/Dzh+mp0mlh1kPhWSA=;
        b=2mjCD+f6JP4b0qNBUFCEhFOKKYSKWuMObDPw6NwF5bAe2hipS6Ni2NAyIxtbwQbFCa
         f75XEUNaEfRTKn5lHuXUuuUoaexKQjDWa6TY1jDk6gRw1AKzm2dZVwsHCn+rf9vXJjL7
         Dk2c6vaHIlaHERIldDgMmUEP1X/Wsq0OzggIqlawNPcx+uvAKXr5E8vZbbJOAHSV8X7C
         zqB2DV5DRrmx+7oj9Ugms9p1upfZbiyEdeIcq9cmho1q4WE+Ft5wxqhSz2hoMJODUy7U
         XXNsEUajT1lxRLMO0gCXU2Pj22sNjbFVYM2MTCatldODbh8Tg1zchPPztUkcE/swYhEO
         G8gg==
X-Gm-Message-State: AB4q+uGmQigLaU7a/NwlWpiLQ2iWn89XajVuAfIV353R+RbHRuRmV1FU
	qbGo7uW+DEinsjXdBgmpsTGm4atB68Jcdf9nW/n3wnvObjLbiSV9TgcM
X-Gm-Gg: AZFdTZep7KIKYmzlGRozARi5mRer/UAgQ5L+nurU7OQ+bhfs4zg3UvQGbGtrF4WLiyN
	FgXzLUREevoLUAXQ26bwF9uJDYXt7JP3mxoHexujy9aWmc1rz7p6+OmKWSI/FTpnEC0HuDABLox
	Q4P4XMc6kXhlyQ64pMOv0U+7fhhMTXVHEWbI/HUmXMkRwD/00sj5rtQXPh1qCHjTiDgmQ87HOAj
	zKHMJbwPeP8m5yrUnYXwIoz0ZsdkOh3maAqAkPD7ylZ5eCYo2V9fessg2YKVlzIjd9hTaZ8oTkA
	kK1kGvGiuiJYQ2ya7bCzvIJAf/miKfIkDJz9nUjU+A2Pc8AaW5cCBbqdOZW60YR+m/xm/U2kvdi
	pFjq78uROUpiRZ23gkYuLB0yigU1vTk7WJKIqaiEp/HFvBHnYTRi7dbzkmfDnpGNO5milTD1s1t
	FWzr6KBhSe15D7uu6EI1NNOV/GA2t3Xk6q+ER15lTV/FYygUVCL7/gffhhlDPnLKNGnZxne3huK
	UAeW7T0vUeRN6U73aqXeDujGUZaxYWB3FJXlleOriAL+PvHfKdaYAq4y9dnxjehJsQV2LsR2GPn
	Qy8XyDiqHYi9NKS4JaWS+fCocpBOcDYhzktfeIHLqgTW0T/oeKCtQR1C9gXfiTOyfWIj/pXaPGi
	ImLM9OH74+1M=
X-Received: by 2002:a05:7022:299:10b0:1b5:8f84:57c1 with SMTP id a92af1059eb24-1c1506ba29fmr330874c88.21.1797638981604;
        Fri, 18 Dec 2026 16:09:41 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac0:1000:dd7::198:ee])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm602382c88.9.2026.12.18.16.09.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:09:41 -0800 (PST)
From: Clemens Zangl <clemens.zangl@gmail.com>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Clemens Zangl <clemens.zangl@gmail.com>
Subject: [PATCH 0/2] fbdev: tdfxfb: Preserve strap bits when booting and enable Banshee
Date: Sat, 19 Dec 2026 09:09:22 +0900
Message-ID: <20261219000924.53230-1-clemens.zangl@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hello everyone,

I tested tdfxfb with a Voodoo Banshee (16 MiB SGRAM) as a secondary card
on a UEFI machine where the card's video BIOS does not run. Enabling the
existing BIOS OEM config table boot path for Banshee revealed that the
card was reported with 8 MiB of SGRAM instead of 16 MiB.

The reason is that the BIOS OEM config table does not carry the board's
hardware strap bits (physical resistors on the PCB), so writing the table
values directly overwrites the latched memory and PCI straps.

This two-patch series:
1) Preserves the hardware strap bits in DRAMINIT0, DRAMINIT1 and MISCINIT1
   when booting from the BIOS config table, and masks them when checking
   whether the card is already booted.
2) Enables BIOS-table booting for unbooted Voodoo Banshee cards.

Tested on real hardware (Voodoo Banshee PCI, 16 MiB SGRAM, Linux Mint x64,
kernel 6.14):
- Stock tdfxfb: card unbooted, /dev/fb1 readback mismatched.
- Patch 2 only: card booted, but detected VRAM dropped to 8192K.
- Both patches: card booted with full 16384K VRAM preserved, full 16 MiB
  /dev/fb1 write/readback passed, RGB565 output and fbcon on tty2 verified,
  and module reload no longer re-boots the already-initialized card.

Clemens Zangl (2):
  fbdev: tdfxfb: Keep the strap bits when booting a card
  fbdev: tdfxfb: Boot unbooted Banshee cards too

 drivers/video/fbdev/tdfxfb.c | 36 +++++++++++++++++++++++++++++-------
 include/video/tdfx.h         |  1 +
 2 files changed, 30 insertions(+), 7 deletions(-)

-- 
2.56.0
