Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431580;
	b=jqmejvWUorFVV2qq1NvggNSxdUrfYQbD+3atFzw3a9jbB7rn52MJi2ZteoUpfF/4ui8v
	 4Ov46Ki/mn4rh6MVdfQl1DgRCab2fIfmZ8sicSITEbwcQ7fufgyRO4I/mv5LmAao5HLsa
	 9/egl5Fk/EKW0XBXDgbTcsUM1LnHxivA0rwAV70ypGwB49dXrkfKJUwrYVACa5uNopX8J
	 umTE89bwRxlnB3Y8Tp+PEQdcUwSfuZ9cnqU8yveLj8u1DNqMEm3Djrno5H57vzMwn9LWm
	 xlg9C4YDlPhp776+slGpWi499tjZzRn7SSgMjFAEZ2L25iAwQRrPHkmCq2ALVzCsCAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431580;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zaoQv16XB+Twgq/JAMEs6dHy9L4GWcZ7rC3L+YfI/6Q=;
	b=vih5HcY8OFa1B45FLCj7ZPa+H1iR3ZQrg4Afux25x6mFLKadDPMuoBurOk5l17X+qb/r
	 sYLTXZaCy5NSa6JvDkUHXEghC49+tmO7dLY6q9vWoy/ilksHwLwRhjL65n9airsaEjqcA
	 E4RiRcGIj+ZU0X9BGWkoM9XPfYbjRQGfHZ2enuNBSFmZyyzRO7xr0WwSkE0Zfv2BgsSS0
	 mVTTZwOfmqrJaOvuJp3XVvyRcyPTAN+mo8HH71KU0Q/mdU0K2AED3/vTpcAVmpidA8yje
	 ht2X0j4GMQcooNouLo+ashiT4spZEEqUwiEE0Ngqte9NzNujfhjAYd3dRzhxcTAWHqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=ri8r4uQ9;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559C4606A31D;
	Wed, 16 Dec 2026 14:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 559C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=ri8r4uQ9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=zaoQv16XB+Twgq/JAMEs6dHy9L4GWcZ7rC3L+YfI/6Q=; t=1797431580; x=1798641180; 
	b=ri8r4uQ9TuMVdTDzb50RPsyXyvtqAbzxUknDjp8EuiXfuBTQtvZjlSGaLktXRtpNnVdx3eaLo1V
	EfXJ506QHw64g3ORx0rFPBgMOO/Zc0iKU3aOraPi8EVw9tMfCQwFOSxHw5i/oCoKr7yNQ6ND+rMjW
	Wuztz0tcVyLEhM4KVi+wrYEprRKpfSPLK3UEuZdRzbzMUu0XP2edHYPY98dO4O4wpxSEBj3FZdte+
	NhOCdpY8Ju5LQ+UyElXAoEM/cl0Gq7Bk9NxNE7uULOC41dWS8YteXE3ZPCx0V3A6nnIGxjlQ2xzeo
	6okCFqyUdNFuxjAkBDq2pxzAZ0xXCvnPOV7Q==;
Date: Wed, 16 Dec 2026 15:32:39 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Lee Jones <lee@kernel.org>
Cc: Daniel Thompson <danielt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, Frank Li
 <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix
 Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>,
 Russell King <linux@armlinux.org.uk>, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
Message-ID: <20261216153239.4107a2ef@kemnade.info>
In-Reply-To: <179681574315.43862.5332645907446183833@kernel.org>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
	<20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info>
	<179681574315.43862.5332645907446183833@kernel.org>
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

On Tue, 15 Dec 2026 13:20:50 +0000
Lee Jones <lee@kernel.org> wrote:

> --- checkpatch.pl (1 issue) ---
> Line 497: WARNING: DT compatible string "awinic,aw99703" appears un-documented -- check ./Documentation/devicetree/bindings/
> ----------------------------------
> 
hmm, it is defined in patch 1. I cannot reproduce it. Did something on your
end mess up with the parallel submission of two drivers for the same chip?

In general before doing anything else, do your review comments indicate that
you are fine with having two separate drivers for AW99703/6? Looking at the
diffstat for adding AW99703 support to the AW99706 deos not look like much
similarity.
No strong preference on my side. But I do not want to continue into a dead
road.

Regards,
Andreas
