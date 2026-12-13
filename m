Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156351;
	b=xdU6y8PMj4LV4olRzadQUS9hVtXIJtviDetVop8f3xXEzECPZexPm39P3YkA5cu5k50E
	 9dJ4TV9YgsaegQvPTaBHSP9UBtARdpxiKliAdTFeU3vouFjgtY0y92K9kUqHRvOLM7D/u
	 ZEP2tppH8PrXwZ3tihpkxUHnv7zZ1bKdwKlHY1FWjJ3f5bQnzYwYn2boufPw/mvEzzJD3
	 LIjrGlVOmri8hDiZG39+tesUDduBN4pxMhVWkODvZ7eWEvMBE81Ajbr2LOQUKaeO322F+
	 QDRnVCB9iOLhn9URbGO8DUbJlL/W0kkURtPrRfKv5GSqz7TG9eYW33RiR43nf48ZVLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156351;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dp5a6rP/njrC9TFjzR86u/vHM/wRiS3QF95Sy7+XCUA=;
	b=dtDTkgmAZu0sLemnfj6Wz/bYhlziH745q6V6sykqwiVakWpwfw1zeAVk81fbDqFiWSnm
	 pKqGf+/fonZfRkjbdAOvkGtxF97skLmEfm4rXJNykjPumBCtaxlo1GVyVPMS0mnax+DUE
	 yGM+Kthg+pfWcSPpww6rhHBG+KVOl3Yf0cn7ex9ByhcktgIKEMXJybEub0/tCKwi1nN3d
	 BPVGHqNm6VMwwRBRcBd/OOS5qewRTCOyJ3LYbh/RyWXco28NMdjIOWtglJmhHJwiyJ9/f
	 UwXDgLeaRfy9ONF4xYaq4KH+ruJX4ms9KAs8crBg1Vtwe8RKrSV56gdstJX1QBX1Wkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wwHuWxBr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50023606A6A7;
	Sun, 13 Dec 2026 10:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wwHuWxBr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 476301F01566;
	Sun, 13 Dec 2026 10:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797156351;
	bh=dp5a6rP/njrC9TFjzR86u/vHM/wRiS3QF95Sy7+XCUA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=wwHuWxBrCmy4Uv80dPMvvThONYivhjFpw+u/Gkm1fC7CRwAFe6hTKri7tyE/9HdRd
	 ITG8az8Gg6boa405nReToFBt85B14wZC2SggsByxzSY4Qt9FGLnCG5ufHATZDjhnjf
	 sh0EqPBkvvxcFybKyrI9BhFguoP9EPn7hXt3xsCg=
Date: Sun, 13 Dec 2026 11:05:47 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Zongqi Liu <13343032355@163.com>
Cc: Andy Shevchenko <andy@kernel.org>, linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] staging: fbtft: fix unaligned access in
 define_fbtft_write_reg
Message-ID: <2026121308-gatherer-reprint-3f9d@gregkh>
References: <20261213033433.62324-1-13343032355@163.com>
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
In-Reply-To: <20261213033433.62324-1-13343032355@163.com>

On Sun, Dec 13, 2026 at 11:34:33AM +0800, Zongqi Liu wrote:
> When 'startbyte' is enabled, the buffer pointer is advanced by one byte
> (buf = par->buf + 1). For 16-bit data types (e.g., u16), this results in
> an unaligned memory access when dereferencing the pointer.
> 
> On architectures with strict alignment requirements (such as ARM),
> this causes an alignment fault and a kernel panic.

Really?  How was this found and tested?

> 
> Use put_unaligned() to safely write the data regardless of the pointer's
> alignment. The pointer arithmetic itself is left unchanged.
> 
> Signed-off-by: Zongqi Liu <13343032355@163.com>
> ---
>  drivers/staging/fbtft/fbtft-bus.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)

You forgot to submit this in the proper way, as my bot says:

- This looks like a new version of a previously submitted patch, but you
  did not list below the --- line any changes from the previous version.
  Please read the section entitled "The canonical patch format" in the
  kernel file, Documentation/process/submitting-patches.rst for what
  needs to be done here to properly describe this.

