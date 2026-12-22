Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934346;
	b=SbVa6n2plfr2gN94GFJunl9QrLXT36mXdHkBGjnRt3X9FK1Bm/2TkE7X0tzlMJcHL1fJ
	 ulYbciiZL/aNpOShmf61QVcJR3IHMjQGjXeHVkcPN1XyXrsc7blsW+x/XhaikuHiVv+0m
	 vt0j2WimWKLpNn/jUoVfmPtcGpV+YO6Gc8tVGuvWlnVXkfPigkIzR4+qtvK9tFRthjH6x
	 th/gUOUU8RHd2Zg07uecRmHQdHUXOhIWOAaEjfteZJHqkCQfnnqRqfu7/DSwAD9h0IWoM
	 Wc1KmPtbRj0BQTfqKHEJq0t+6sv1pslGyW740QGSEps3aiLZR2ya6Sopcm85oObHnqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934346;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v5cHgaJeOplmKY+KcVa/aYVLpJrGYmHzHLvjykJ0uMk=;
	b=DFKZr1WLLGueb7wgJz2mt5jWK2SU6ihBYrpC/ESxyLcq0wEu0UypDcpfNxlasP+IZpt7
	 67A9BNRR2Gl+Oo9+w502vL2ecnQSclEbsRCM5huTQPlXy6IG5621DqdUDSer1Yc2pejiV
	 vpu12L0pBVzmBMqsSHylSjQhQ6FYZ4RJH6XeeluYPtIqOcPAnduisXiBCIUFGyrWiEgoB
	 UGHwtOgGlkHRkmzmRKrV9VXFYZO/sjqgDi5SW4oeScOm8x7oiTq0q8eMuW1spQtuhQ5yo
	 rlNdky4FPRLpv9IQ2ogcobRbfGWqJW8oaDl02VYqBKhbkW8mogOxXSELzjBcXvaXIHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2mdAwl1B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD1D606A31A;
	Tue, 22 Dec 2026 10:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2mdAwl1B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D4721F000DA;
	Tue, 22 Dec 2026 10:12:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797934345;
	bh=v5cHgaJeOplmKY+KcVa/aYVLpJrGYmHzHLvjykJ0uMk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=2mdAwl1Bx0exa/mk1jHB5ggKIWh456pPBwiXqUNq/ikyycCsBT6BBiPsyj+pEI+ux
	 zWfACNSkWO+xsPl2LmX13PzCSp9BU/cTl+bodzebVHlvtdcUgLbF5Jmdi7itbiYTEb
	 EY1ecM7sMcmJ0T/COWUQZRPP8byZdarR6HisjTNM=
Date: Tue, 22 Dec 2026 11:13:02 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Mia Kehl <miasophie.kehl@gmail.com>
Cc: sudipm.mukherjee@gmail.com, teddy.wang@siliconmotion.com,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: sm750fb: remove unused VGA PLL clock types
Message-ID: <2026122253-steadier-valuables-db52@gregkh>
References: <20261222100619.19269-1-miasophie.kehl@gmail.com>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222100619.19269-1-miasophie.kehl@gmail.com>

On Tue, Dec 22, 2026 at 11:06:19AM +0100, Mia Kehl wrote:
> VGA0_PLL and VGA1_PLL are not used anywhere in the driver. They are the
> last two entries of enum clock_type, so removing them does not change
> the values of the remaining entries.
> 
> The unused entries were found, removed and compile-tested with the help
> of Claude Code. Not tested on hardware.

Please read:
	https://lore.kernel.org/r/2026080354-skater-urgent-31b2@gregkh
