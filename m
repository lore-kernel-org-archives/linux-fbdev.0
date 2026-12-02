Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252365;
	b=BtUqCEiPpajIWjFfJcV6U6YggVt/3SOpu7tYliA0Bqx28VJZNoF/AiGniSQ3k8bkuR1p
	 5iIfmAC+jeGPEvXB4coEK+fKzxc5G5wHMLtqA0c8TgohaD1CsBzLYuZTos6U6cAv5kr8O
	 PK/eSaQVgXdU3/whj+7Lix0v2+yO6Fc2Z01OFdhOevuPV7VSvuZeBxdPDMd51dlsSQ8JA
	 YlP7Sb6AmKOd3c5K4VwpAl4fIFFR0geDw4Z1PQ0/wCXgSpck6Qgb+fAXZzkY8z2NH0joK
	 4mJofkbn3rzfA1n075vy6xXDUvupsE+EOgAnIKSncEU24bwQRKOwBH9LZHWNdF3CSlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252365;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jvFNohF/umqR0hk5NcDW9kxGFF+5IyNjF3EZ+4I7gqk=;
	b=UVBOMpKlutkrQYbV/Ghb064IRWZdleBIlVY9+1hKdZLN4pidpsX9leVEKx5R7N0k3+D6
	 mpQNt/QDQbGhnGgr3BCgh6x2s2akNolWg4Wxi4dojU87ZT8/7QAkYvA1WoNfFpOijuSvn
	 miLNtMcvU82vPOAczPpf4d1mQ3ITOyyypq5ZuvvYrcplqBTakrlgA0pMFHJJCoyThXwbc
	 bJa1PGN44oZ+lqTgimHbyQGBTOnb4j+RF/zeaqGGGjcJir4KqGKuEMQQWg10YwN5x4Hd7
	 UrcOqaJZAXYuSOscjdXU1KA5Q6qb75iKsw4qLxyPPhZnXBHYItTzsIi07ejM/D0jGwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Ps966ZnX;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADE7606A32D;
	Wed,  2 Dec 2026 22:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AADE7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Ps966ZnX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:Subject:From:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=jvFNohF/umqR0hk5NcDW9kxGFF+5IyNjF3EZ+4I7gqk=; t=1796252364; x=1797461964; 
	b=Ps966ZnXj0j8/Yrea43Rdl2Fr2ma1eaLrmDqFDLmGFVwjoZXBDzF1YkJzSUGDEXSzVwgEW8Yjbp
	YqyYhekMPWKJhW5/ThNZvUE2JkQeOgul1UWhrjMfe8kX6IOt8TcpNZDCm9xpvdlaRzyVfFZp3wofy
	FV5gHx3ocvyTz0BmAQIKoeUJW99K1J9UhUgVfYHvqN4PatrEGFcwN9TvKa82tIf0qNJI92XjgCBjC
	clOuk8LPHFi6/K0WPhc7n0jzTOgrpULPiZ6RB82t5HflJGFg+iHc+5yg+uO/qLvIUg1vrr/9gaTdO
	6xAcKIEyqrs3GqRSZLZgv8zpv915zD5P/Bxw==;
From: Andreas Kemnade <andreas@kemnade.info>
Subject: [PATCH v2 0/4] video: backlight: Backlight for Kobo Clara 2e
Date: Wed, 02 Dec 2026 23:57:35 +0100
Message-Id: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGOiEGsC/32Nyw6CMBBFf4XM2jEtBLSu/A/DYloGGR+FtIAaw
 r8LuHd5knPPnSByEI5wSiYIPEqU1i+Q7hJwDfkro1QLQ6rSQutMoX0gvYw5qAyHLvYBdZG5mhx
 Z4ywssy5wLe8teSl/HAd7Y9evndVoJPZt+Gyfo169P/lRo0JzLEjnucqpOpzv/PRU8V583UI5z
 /MXlivCEcUAAAA=
X-Change-ID: 20261130-bl-aw99703-upstr-163cfacab9cb
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1865; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=nxABPUwPhAs84+0bnw7Xz8S/oiKgbH7rvJ6nb8+adPE=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrEKJzN4FCy02TmCNucDEWAZOFAzNsqsob6TR+h
 HZiHlh2zR+JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxCicwAKCRCEYUX6QCjc
 8c+7D/9/TSNryhoYUKtIrBDeLlwazt9aXkuF6RzAw/4wgJv62bkmMMrel2211yAQ9fd7z6ov7xT
 XbkjE87xKCDhZhcv4lw/DKQsC3IppJNN0u4uMUxj/InBK8fwrFHZKlaLCx8Mm8ltRcylAKW7Skp
 7YOz0g8hTWHH2TBnp/Pb2r0wL+qOteZrfje9V5knyzHFGBGI40w5aYtzDNv+/TQzU82EwVz1Kn7
 BsUaXEm75BbrVv/Fq14wYqpW1qYoGalcslScwpbetTK9xCANsrpNFUpnq23faruljwkRNzyVJ5+
 5Ep7/P9ydfTCotN9n+7Kmd1c6xfeKj0tdt32S5cf/G2b7oSBqP0smZsnnVSJjuAswo4UjEnCeXl
 KsaWmN5+vU/Sfdj0U54cpySADKInvBR/FVyIBkU+ggth04GWA1Dz0JD+MuJu7BeLBBPjPd5OtdS
 eMNbO6wI+c8r8BCmeclAk8/p642MPqBLVPIBaOPQId910pvByvHh9I2HIHq3vJ+dCpA6tVXZV+V
 Xr7W1jkpu2zK4F01VO2KEU2DTuOFLXKP7QfNf76QvBnUlxFrBjoCb6DMIjgjbZ5NpT2tNBYJ5yY
 oUxZ4802INj9y4CQKtWl/l/w3avglrDAMRiHz90E7DAFAVE/fircIu8xlnVI825OnaC5zU0Q84c
 PgINASEGMjV4GXg==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

Add Backlight for Kobo Clara 2e. It has two backlights with deferent
color temperature. Label them to give userspace a hint what it is and
avoid referencing it by magic numbers. It requires shared
gpio support to be enabled for both backlights to show up,
so if these patches are independently merged, there will be
commits with only one backlight, but I do not consider that as
a regression harming bisecting.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
Changes in v2:
- fix number of zeros in binding and code
- remove fading setting (maybe add bit later with a proper sysfs control)
- remove runtime pm and set regulator/pin directly
- use generic suspend from backlight class
- add some more error checking
- fix gpio error handling in probe
- use named intializers
- remove unused includes
- Link to v1: https://patch.msgid.link/20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info

---
Andreas Kemnade (4):
      dt-bindings: leds: backlight: Add Awinic AW99703 backlight
      video: backlight: Add Awinic AW99703
      ARM: dts: imx: Add backlight for Kobo Clara 2e
      arm: mach-imx: enable shared gpios

 .../bindings/leds/backlight/awinic,aw99703.yaml    |  98 +++++
 .../dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi   |  34 +-
 arch/arm/mach-imx/Kconfig                          |   1 +
 drivers/video/backlight/Kconfig                    |  10 +
 drivers/video/backlight/Makefile                   |   1 +
 drivers/video/backlight/aw99703.c                  | 462 +++++++++++++++++++++
 6 files changed, 604 insertions(+), 2 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261130-bl-aw99703-upstr-163cfacab9cb

Best regards,
--  
Andreas Kemnade <andreas@kemnade.info>

