Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431888;
	b=s8cUYga7T+FMURjGLS5Ap7ma6cTz9QNGEJdGRNEwm9jpYMdnzTr0+meM4guReiWkXMET
	 YjWz9j+ByR3oZbDoajrqUjpDwOzt4B8NZjxURRN5DIVRlEJGX1XJ30PB0aqKndl9yXy4X
	 e7N1diNu7SRMS4yrqHtXTRQh9xVOkTBxD+40ROS7UchyAAErbnD3PYzPBm9ywvvBt6Hbi
	 W5nofrt4yTU1Z4BETaLPLj95RAVDsB5WJ5LzA07zcYt//34EcBypqi6jG1ibPWP0x0rLG
	 2uuto1v0/zvW1p6bz3fHNvhBd0oyflKd8pWzdAQ6Uis2F9oP1ZBLTW1x0TqBI3y1/Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rZVBUu02xCI2A5MRbkDCsA9sdab8qJGqW34+A5YOA7o=;
	b=ysTe/78ISibVyDMvAN8LXno/72W3hZFFg68SS+GuicAqjbIDS5yXiBo/uh8gmXAs4EZm
	 hOpvJ3L1NOXmJRrZjWwlJ0mLMGZnr/Hhp/Ry1HUORkVGXLMJb3LRh50IqOM1MnTnH8VE4
	 5wUhkhUI+7nWPKJj9jggszdRCitfeRFgc4CArXsbJJRPothA/cjAJms582MnS7RzUIF8j
	 BGIl4g7MqepAPr5zESoauzkej8oG8m7p4vW+awYSPoQ3fYysYZaQXshpVKLFnJ/b7zfOh
	 KZzEsitdYi+QwzG921qrxv1yQIuR3BQdlcGPgRmeEzDhoaU8jAmGEGlxeeKva1NysaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7XqH0iv;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C461606A322
	for <linux-fbdev@vger.kernel.org>; Sat,  5 Dec 2026 00:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C461606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7XqH0iv
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490d59c3edaso986458f8f.1
        for <linux-fbdev@vger.kernel.org>; Fri, 04 Dec 2026 16:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431886; x=1797036686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rZVBUu02xCI2A5MRbkDCsA9sdab8qJGqW34+A5YOA7o=;
        b=W7XqH0ivE0BWFJ8cFBcEFD9ttJVyY6eI/Vq7nLOXCtVqr8i15OM3ojrWxzidD99AXG
         QeZl4nbQAhx8auIspangzPhvfMwaQd4auTD9yqseVU9lzIko5jqU+TUtxPUI61kabaIi
         22Qor1ZxMoxhoFgz+CL0Lb+cRcJT5hlUo6e+ghpql7bWVs77QdyP+HcCu0K+4a3naHka
         T47iPNMdWqWit4fUAZTv/qMwhOqmqwoqL9ckuSD8Y5sTd/ACRD+O2fwJQQkiZ9tCFETE
         fOxG2WHaKZd95hy9NoWxAJlVJ6UXS1DfMaVXHi2hA6HlnoeAZ8QMyNjroZrIgc8W7zaL
         w2FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431886; x=1797036686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rZVBUu02xCI2A5MRbkDCsA9sdab8qJGqW34+A5YOA7o=;
        b=eqyeK7vqV0kCTF4fbd33HPJMFxcd5FVWGx29aqF2DHPnuYQBXUSbf8HBxSjE/qKYbq
         iW34inCaCAxMhuSAJcsaxE9wR/+NwMCZ2I1iY0IbYWjbhrBy90PDv03gOZKfpv63q486
         v7W4RlwUfHNrde58W9h33zVrDVx6onHyNgHqoSR092cHSRQt6g7cjxbyO5oy+E+6NbA5
         ENmrO3tmwiM82BcmKV1jRaxOqUaRk2cSiHWFgHC7WH0VXJFeOuYLkgQwIwRVGP/NkttT
         3f21V9WDHPl0VNwGSB7hXe20lMEeuhbq+ZeQ4NxPnyla/VNdaU8e/cRzf7r6tiETXg3G
         TYTw==
X-Forwarded-Encrypted: i=1; AL+hErHIIddfdtSKd2IKMdTmEg1jyChg+rgJFN0GUWxwfWrpU/NRUnAb4S/hb7WP9JBRlam0e9GkcFa7/n9jnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBiQqPE5NgV2Vo0yEc7JPlCtQllumOJoN0pg3GeMeFP/trKnHy
	AmDZ1nuFE6q+cYlHZ/Ek82TPcc1lDCJ7f/pXFoPvjRpC7lY7Bt8siyN3
X-Gm-Gg: AZFdTZfr/5LTsCkQEUbEI0AHPsoC7fIE1it0TopIXToyGjtYogvoR9z0nKJDHrnxgja
	shfqcm5j0gT/WPUlf2pQfRp2KmlJrGwFON9nyGqj1SxxzsUh/d7a8DRZ87OS0PWVcaxy9il2vI8
	wysVKf8LYiKZw+tMWEhNGCuaYfCLOFUCO81UtPNY7XGzg3Sya8hE9on5klWl5DnCbXXMtjQA2qS
	/lFKUEAdeo/E5aFoBl/M0HqfzXWSjVRe6bfD/WUPTBUPJnm4dnrDAFXfaRjOVxYbfHXO804c47I
	KfUks9rWLx6nu1uZMB73egmD4ss3SVyNk1cAdM/VYpX4fJ8lsWdcCw3IOWLtaDClZ7vnAnqOXyX
	kGyOl+IruqkjgBQi3wa2K98oSZXKzB8qB44vtNp17zWhtsHzAaKSRv/NxwUc13XE9BTWmU6fojK
	2UAM5zR1zgLgaXZ54+15kMxmgJsl7a0CQnS/tISsYjO1T23XRF3Xf6Geg6V7QKkqhd4IcRvNYm2
	rP+0dHaiR0ZfPvfq7QQAPJNMejMMbxiTEGp8dXjZxiBJzYv9fOV6Yr9jEyQKQALZeVRyvv1Qegh
	ZgY9sKG7IxjuFuWCPmNaQgfHNWPYjTtta6Zyi/mzyLGxk3MOMfdxaPpM7zUBrKYZvoDlBiNoAcq
	onZnj8OwnQnG2LH4fCYsSpHrLrHMunB28w4cHPxy7BudnYFESX3XmTexzPo5I9w3otu0mfrQNaF
	cyzVTba6mTd2BsxBCoH/p8WoQ1
X-Received: by 2002:a05:6000:1886:b0:4bb:5041:67f5 with SMTP id ffacd0b85a97d-4d1dd3af7cbmr8518558f8f.0.1796431886256;
        Fri, 04 Dec 2026 16:51:26 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:25 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 0/6] backlight: aw99706: Add Awinic AW99703 support
Date: Sat,  5 Dec 2026 01:51:12 +0100
Message-ID: <20261205005118.884885-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The Awinic AW99703 is a 3-channel WLED driver with an integrated boost
converter and 11-bit brightness control over I2C, used for the panel
backlight of the Nexphone (QCM6490).

As suggested on v1, this version adds the AW99703 to the existing aw99706
driver instead of adding a new one. The two chips share the programming
model but have different register maps, so the driver is first converted
to per-chip data. Following the binding review, the AW99703 binding uses
the standard led-sources and led-max-microamp properties, and the
AW99706 binding gains led-max-microamp as well, with the vendor
awinic,iled-max-microamp property deprecated but still read.

Patch 3 is a fix for the existing driver: the chip ID was read before
HWEN was asserted.

Andreas, your Kobo Clara 2e series [1] adds a separate aw99703 driver
and binding for the same chip. Hopefully we can settle  on 1 driver,
please test this driver and let me know if it works for you, or you
have any other ideas.

[1] https://lore.kernel.org/all/20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info/

Changes in v2:
- Add AW99703 support to the aw99706 driver instead of a new driver
- Drop the ramp, transition and mapping properties; use led-sources and
  led-max-microamp
- Add led-max-microamp to the AW99706 binding, deprecate
  awinic,iled-max-microamp and keep reading it as a fallback
- Read the brightness properties into u32 variables
- Assert HWEN before reading the chip ID and drop it again on probe failure
- Add optional vin-supply and label

Luka Panio (6):
  dt-bindings: leds: backlight: aw99706: Use standard led-max-microamp
  dt-bindings: leds: backlight: Add Awinic AW99703 backlight
  backlight: aw99706: Enable the chip before reading its ID
  backlight: aw99706: Introduce per-chip data
  backlight: aw99706: Support the led-max-microamp property
  backlight: aw99706: Add AW99703 support

 .../leds/backlight/awinic,aw99703.yaml        | 118 +++++
 .../leds/backlight/awinic,aw99706.yaml        |  10 +-
 MAINTAINERS                                   |   2 +
 drivers/video/backlight/Kconfig               |   6 +-
 drivers/video/backlight/aw99706.c             | 434 ++++++++++++++----
 5 files changed, 488 insertions(+), 82 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.55.0

