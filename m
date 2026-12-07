Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669160;
	b=l3/+xonSk615Em/0aqwVAybszfY4r3vexwW29+mTLUbcMkQnS5k2imj+Bt5+gWkFt31y
	 1BTljnDPCmZCyOWVK8IAXmXtl8iDU9Y8izqRmP1B66cM0ma72nI64asv9F2Adt4h97bjA
	 x3VZtHZdw3C4fT7ZaI/xa0FNuxFycSMlsz/tZ70XX2nYrEmq86gBb/rLota7rtMddw/uq
	 nXCAjGOQFsXdyXHTIwK9meqt0fjp2qRhTuEPenqMEDBu+lqzeaF9BsdXwDVJ1188jek8S
	 ItZcA/6HqqOSJ/ajri8dPcQxlb1BTHpd2uf9Zt3oHQb14zmny49KGmWS2hsWjySu/sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669160;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1fKoM6vOxPewR0YWJ8l3DTzJlLRFHIBg+4/q1FgPiwU=;
	b=re4/wh0YSghupfCbGn2GHDNUf3obeh38DCOn5ZkEGDP+VnARHfi2RaOBXTUtvNtdskcv
	 vozJVVQNGYFzj7y866Qx91KpokzZjLD+ChatSDs1U19dBaLQzOxqtMrLhCJHB6aZY3KsQ
	 5T8P2GnOnNDqTVf/hmLPehYttjLbCkknlKt2gdVtP9DpCr7ACwZta0Fv7+DLM9LI3xsLC
	 PWydGOns2i9A0q2Lg7bLsXP4CxEM5YvSt4vqbEYanQ7zjYAM8kN6OoeWms6qHjyp65f83
	 wonjEILm4FS3DR3pJI7N0ZeT5qhIWnHL+5TW0EdvHu+3RjY3M3gr8ck4LexDHfdXRlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=65ncGnNv;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D7A606A335;
	Mon,  7 Dec 2026 18:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D7A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=65ncGnNv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=1fKoM6vOxPewR0YWJ8l3DTzJlLRFHIBg+4/q1FgPiwU=; t=1796669158; x=1797878758; 
	b=65ncGnNvrZJzYILeOAS5QVElIbwriK0M7PKYDB3uEnkk4pGtAo85V6LXRde8va05TzG26K+A5KE
	427qRSt2RqiB06FCWP0sfYQAPkosfiNc8RMvXjSENero2YmyTkGgKfuBr3jtOPgiydLO6OA+t90ei
	fjg6lqSg2XvVvmpMifwMPoHssQecYyM20/6maLjKB9n5ZOHSqcs6P4dEKbmiT1siUFvYGJj4tKNXG
	cQTteeMkthgMvzMnvOWuuwMIDkXv/8+RbLrhkjAzn0qhTgNkqE7sEKRD91k+fnxM8ghiPezyN5Zj8
	/YIjNxJ3yEeAfd/FlSpZ5CmL/Ld+NjGoxRvw==;
Date: Mon, 7 Dec 2026 19:45:48 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Luka Panio <lukapanio@gmail.com>
Cc: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com,
 pavel@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 deller@gmx.de, griffin@kroah.com, junjie.cao@linux.dev,
 mitltlatltl@gmail.com, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/6] backlight: aw99706: Add Awinic AW99703 support
Message-ID: <20261207194548.065fdfaf@kemnade.info>
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat,  5 Dec 2026 01:51:12 +0100
Luka Panio <lukapanio@gmail.com> wrote:

> The Awinic AW99703 is a 3-channel WLED driver with an integrated boost
> converter and 11-bit brightness control over I2C, used for the panel
> backlight of the Nexphone (QCM6490).
> 
> As suggested on v1, this version adds the AW99703 to the existing aw99706
> driver instead of adding a new one. The two chips share the programming
> model but have different register maps, so the driver is first converted
> to per-chip data. Following the binding review, the AW99703 binding uses
> the standard led-sources and led-max-microamp properties, and the
> AW99706 binding gains led-max-microamp as well, with the vendor
> awinic,iled-max-microamp property deprecated but still read.
> 
> Patch 3 is a fix for the existing driver: the chip ID was read before
> HWEN was asserted.
> 
> Andreas, your Kobo Clara 2e series [1] adds a separate aw99703 driver
> and binding for the same chip. Hopefully we can settle  on 1 driver,
> please test this driver and let me know if i  t works for you, or you
> have any other ideas.
> 
So the initial state problem is already part of the existing driver.
I have sent a fix.
PM extensions can wait for later.

So this all is a
Tested-by: Andreas Kemnade <andreas@kemnade.info>
