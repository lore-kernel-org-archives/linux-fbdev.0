Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808611;
	b=TrIXiG1e+izmRC4J4ud8i+lEAAfVA86H3C7b/GiXKBLn6b0oPbamsvhl7PAB7UAf9ivf
	 LRpNkAFZsAsE6wVKUfXdK2p85cxIM+EUWJUEzrBkLgfxQmreqQEG7qfQIL4xOrOXX8T6r
	 Jjyx37dmDMvGVP4J4LV1ihAZk8JAuh/Ht5uRohJuBmqXI4pL7Nx355lbSaoHTvra3jIN/
	 lP1VR6SHrrTrpvJ8dmun3qk7ItWoAy3cdeMTNGtw1NZYoKFikFBoaGpeP7Jq1rI1cCb46
	 JdLA7jAYi+7Mtd+dua4XvBtAkXPP7oZYTYT/BLaCP8otec3GFveCh1gBfIL1XZ+dO+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808611;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=U66vRqVm9oAZjdV1Az7zSw1NLkcPnopifH+ZKl7uA0Q=;
	b=SvRDhCCrXfiTiqKopcGcXyFYiFU5hXJB0aIItSH+V/E3dbpmJKQYDNAsgLv/+1nuHc4Y
	 0lvuYvUY+rfVogT9OSEOnq/tDl5Wf3W9BzekS3AT4PVOe7iTr3+PR3J6yHl+KcbtsqULG
	 bQyuN86qCJOD8qmJ6miKoN/gmlxYS60MVmANAcKjpuIoRm80CvgJ/sPMs9r8S1LXxEFwb
	 RfcLjV1DNH2Q3PYGMz5XzK4g8YNsY7gZGsHle9gDryO1T8KQczr3cLmp7p6MJnLpnis6w
	 torRkJxPJS3Ze0Cc1Thx9J3GWxSqH60PGOhDfr1Lm/Qv2qyKIejJSBIrJXYdnpMCoBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUXfbLgK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFB1606A339;
	Wed,  9 Dec 2026 09:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUXfbLgK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C7751F0092B;
	Wed,  9 Dec 2026 09:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808611;
	bh=U66vRqVm9oAZjdV1Az7zSw1NLkcPnopifH+ZKl7uA0Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iUXfbLgKIL6Slysg7e0XexUmbij/HfmcZTpuO6G+YNviIHYpR0vPPZlGcIsHgjUfb
	 kV0A1SjCXD9QwGaVE92lyg59oPOZ4U/Ir+HhhsciFqgzDr6xV4PjAkmTnxVV//Obte
	 aR8olBhUD64vhGjuNCDDSilPU0Pc48nZx5Bk8lH2lISEUWGTDI3azzu/G8a7cMPg2s
	 BMCmxZpjSxY9zZKkFi0FceiwyUMDndjoraRnWbWEh9Nagl76b3HM+pCjRBkK/Ogks/
	 cPODP4MTksWR62w3rSoUto1ixfS+XnW4p5w+JgXQo3YEc0f8qlCSqDnfawmowPkSpC
	 mgJmEhUPsD1kA==
Date: Wed, 9 Dec 2026 10:30:07 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Luka Panio <lukapanio@gmail.com>
Cc: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, 
	pavel@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	deller@gmx.de, griffin@kroah.com, junjie.cao@linux.dev, mitltlatltl@gmail.com, 
	andreas@kemnade.info, dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/6] dt-bindings: leds: backlight: aw99706: Use
 standard led-max-microamp
Message-ID: <20261209-stalwart-flashy-rottweiler-11be2c@quoll>
References: <20261205005118.884885-1-lukapanio@gmail.com>
 <20261205005118.884885-2-lukapanio@gmail.com>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261205005118.884885-2-lukapanio@gmail.com>

On Sat, Dec 05, 2026 at 01:51:13AM +0100, Luka Panio wrote:
> Replace awinic,iled-max-microamp with generic led-max-microamp.
> awinic,iled-max-microamp is kep as deprecated for existing device trees.

typo: kept

Also, please explain why, e.g. you unify it with other bindings or
future bindings.

Best regards,
Krzysztof

