Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798824956;
	b=nJ32u9jlRxDPvpSL+X/H1HRzYPJhRk5r5ftVxsA0z2MEkQ0JsZyQcllx9bkuJeavji4e
	 L9Kkg8gQrii3kyevZvQw+Bycvjq43U7o+0vcJFNhieQNCE9g5hg72W1ZOgJz1Mx3hvpfk
	 bR3AobiaOXteJsj1XtMb5dlG3FTx6b8EH7XoFmnPiKC2LqUNnTyBiMwXZsoQARwiV7xIE
	 Y5XarRHxngdfEXWfEYRzVlIoX2ppwUpzON8fYLAU2gVBBVg3w3dr4YIHbq8rXYmMaeRtb
	 jZ9t//rodwA6QtSM35rhU1GGZS30JCwlcYhhotel6lDQ0cDRWTZECVXIRBkFH9Ryihw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798824956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D8lWwdgtVrWr4YAN23be5n4czkKMk3AruZ20pnX1SMo=;
	b=YlfkLDqEa4qgv5YizvCKLrhsnAPylcz36Hex9Tvgm8wVbq3kRDnQhHaytETHrON3QW7i
	 M7KnTjXCc3uaIt8+dfSnft92MUzM72kzSNDXNorHfZeCiEBnjmhtEWnLb+FaFr57il/zv
	 AUGGo0eK8OmGvM8DCLOn5xt4+nqrnT3Dcv4/EIpHQ2yXKBijkd3Ro0fX/QntZYNuiCHZT
	 4G7VIQ55oFVwd4SyrR3NRWoIoQ+yHbsR6QBpUlQYbwCewdvtDcmOa2fohppH34b5unQbb
	 aUzvv+NOJrIINxxAmL4PIO/lLKyIFP31RbMRbfov+ifW+NI1vpwlSmedOkSRUbghteA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIHGv7Ey;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1FB606A31F
	for <linux-fbdev@vger.kernel.org>; Fri,  1 Jan 2027 17:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF1FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIHGv7Ey
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso62621415e9.0
        for <linux-fbdev@vger.kernel.org>; Fri, 01 Jan 2027 09:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798824954; x=1799429754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D8lWwdgtVrWr4YAN23be5n4czkKMk3AruZ20pnX1SMo=;
        b=tIHGv7EyU7sqdi+48aJufNNidBVp/f8mzJohvEazYjCpi4/Muf1Ln7imj7TZi1lkM6
         +/aI/DBM3or/iPDS+Xy6VO330jC/fjuMA5UI4xynPzQI6xAwgWbq24BtmOHhkVox4lsw
         UA9nVxTsjDmVEexdjtzoWhW5p9/g9EO4TRyerwg+qWqCkVS+x0ezDtLu4uZF+82jX1ey
         fkfuhemLbOJ/wA9LXsn+P1+jjbxXe3LFp/oJk3B7SZ1vPAoyPE3fFWmVufVNAVaoATse
         Ta9cJN1ZgJ/otPHuDAt1nAL0R+je31oopN9uxeKAQyYfTxJruvBws4KzFM+Hsn0DxK27
         YoMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798824954; x=1799429754;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D8lWwdgtVrWr4YAN23be5n4czkKMk3AruZ20pnX1SMo=;
        b=JpEOYXH7eCvf8c8IhYTtd5Kl9UmNI69jyHHZrl9wTYumcsPa/KXivE2S9HNt2CbUB2
         a1jO4qz6/TM8wO7ZQiQeKGetbZ9kuKMtbHMwZPtB++wHjcxrppJqrLDnjI2RkV9PupgS
         tqqTb+UweL3PbK3paGKdBafcc0HJDZb7SZgpe85GhrZRTrPsaSVnzmEKjUNy+d3FgQ3L
         zWmp9t2gG3YrwVggvBYCIODwjmi02Gu5q1429LuL87L0Ma4fdhf1TO1Nx5EfaAvwWeSB
         Mz/s1JmjotPAW8PgPGMDx9Wt157SCb815omtcBEfDLx2cr4YRIl/T/6G67rUHPzI/ltL
         ek0w==
X-Forwarded-Encrypted: i=1; AL+hErFWzmabo04a75YW9lOAWO+lzmOCKDeOuPVOtj0vL+HeLysv3MFe0EPDZLXfv7hXcwRrn762tM7o9wbnSw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFezBE5mTn3/p3Ts3xffkAn+1cduJsh5EPs9RpIsLXEMdRrnXUJ
	+RmLyBeAbysd76VZ4LTeM+f5QvoqvRYaMFCIcVajhnKULhU2m6BOiUQ=
X-Gm-Gg: AZFdTZcMUS+wOBhb544rauEcdN2nwyTpRMsHiICLGEKiAd+w/DYTXBuVYHzdtGg5DU6
	Kl3HvFnb8RdLi1AgcZOFel5cisHrtb8188DSDwLcpuzoEdAH8D/HRqvifL7BXP+Pqo6wwOqxD9t
	y/BKPcqthdcvuC6hgyHPTFPTKUyBAQCG1C55IX7Ssm6ZEif/r+KuisfiSQ/RCpoDoO/qXTYlzWZ
	lUgzs9N5VhUNg08cy5k4Tyf74FZoKSij9V48qOMyve7Eqf6GUwzy7QW37Mz63tyyT8IKM56GMtr
	NcEmoFMLUG79dqhMRUbKkKftMfMYPIWTVKrFbJlsD7EthwVqWVLpoTeh4Dqdu6hDNoXhuEBKue5
	aMI2AsCVZqZt1eBLm9CxRevGs+tb6giSJwS29JOsYdk05S4P0MQdsVijq5/9Ps0cVS0aXPoGfNM
	ZReO20F6jAY46Br9mI+oophx9V5vhslY4wZ/1XpB2ySPuZPx0l9HCy2IjsVW0DRNP/ExjX5gH/t
	m07Ia1hHUGPSJSxCSvslOfFH3is6MjwXLhR4aoOKlcq6qtNXrmLL48aOXm4Ftxv0U/6y6GeTc1j
	My+xVS/vORO/cP64TgGss6lId5mbrl5H0iCK1kxERvOjX9d4oeq7fPkjZBBxZUutPG51XseidDe
	ORqonZoal8sIlg6VU7AFVhypZobdyQSK3WtVHkw==
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr491772335e9.30.1798824953858;
        Fri, 01 Jan 2027 09:35:53 -0800 (PST)
Received: from localhost.localdomain ([151.57.72.156])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf43731596sm137783105e9.3.2027.01.01.09.35.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 09:35:53 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	kernel@collabora.com,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 14/27] drm/rockchip: vop2: Scale ACLK rate up for RK3588 FRL display modes
Date: Fri,  1 Jan 2027 18:35:38 +0100
Message-ID: <20270101173542.32845-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-hdmi21-frl-v1-14-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com> <20261223-hdmi21-frl-v1-14-ec4c74878c2e@collabora.com>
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

Hi Cristian,

On 2026-12-23, Cristian Ciocaltea wrote:
> At the default 500 MHz ACLK_VOP rate, the VOP2 AXI bus on RK3588 cannot
> sustain the memory bandwidth required by high-resolution FRL modes (e.g.
> 4K@120Hz), leading to rendering artifacts and POST_BUF_EMPTY interrupt
> errors.

On my ROCK 5B+ the boost is enough for linear framebuffers. With an AFBC
one I still get POST_BUF_EMPTY when something else uses the memory, with
ACLK_VOP at 750 MHz. So this is not the problem from my mail on patch 16,
and I'm not asking for a change to this patch. sway gets AFBC from Mesa
by default, so it happens on a normal desktop.

To narrow it down I show a still picture of random noise on Cluster0 (the
only plane, full screen, XRGB8888, no page flips) while CPU threads run
memcpy(). The TV is an LG C1. POST_BUF_EMPTY interrupts per frame, counted
from /proc/interrupts because the kernel message is rate limited:

  mode           ACLK_VOP  buffer  threads  per frame
  3840x2160@120  750 MHz   AFBC    1                0
  3840x2160@120  750 MHz   AFBC    2        180 - 420
  3840x2160@120  750 MHz   AFBC    4        911 - 930
  3840x2160@120  750 MHz   linear  4                0
  3840x2160@100  750 MHz   AFBC    4                0
  3840x2160@60   500 MHz   AFBC    4                0
  2560x1440@120  500 MHz   AFBC    4                0

AFBC here is 16x16 | YTR | SPARSE. Without memcpy() there are no errors
in any of these modes.

All runs copy about 10 GB/s in total, so the number of threads copying at
once seems to matter more than the bandwidth. My guess is that the AFBC
path of the Cluster window tolerates less memory latency, but I can't
confirm that from the driver side.

Andy, Chaoyi, Damon: is there a known limit for this case, or a VOP2
setting that would help? I tried these while the test was running:

- the cluster frame reset bit, which the 6.1 vendor driver sets on RK3588
  and mainline doesn't
- the "dma stride 4k disable" bit, which the vendor driver has only for
  RK3576
- fixed NoC priority 2, 3 and 6 for both VOP ports (I found them in
  regulator mode at 2)

None of them gets rid of the errors. With 4 threads I get 870 to 923 per
frame with these settings and 911 to 930 without.

Starting sway with WLR_DRM_NO_MODIFIERS=1 gives it a linear buffer and
avoids the errors.

The board has LPDDR5 at 2400 MHz with Rockchip's DDR init v1.18. The
v1.21 notes mention POST_BUF_EMPTY on 4K portrait panels. I haven't tried
that version. The kernel is Beryllium's 7.4, which has Collabora's
rockchip-v7.4 and not this v1, plus some patches of mine. Mesa is 26.3.3.
The test program is here:

https://github.com/dongioia/rock5bplus-rkvdec2/blob/a489d9a2fa6e/scripts/vop2-afbc-underrun.c

I can test patches on this board.

I worked on this with the help of an LLM (Claude), which also wrote the
test program and ran the tests on my board.

Regards,
Sav
