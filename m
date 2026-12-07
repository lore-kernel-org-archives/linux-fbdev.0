Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646866;
	b=m8/jA7XGkyuUE6Nc2SlFY19PglA17sUBJ06B9wnmRRJreWlobsi/3PPVwbqGjNvuYw1I
	 tav0CjfITFSsKDcDXK5y5qp4I8bgyv7sEDOKKBWivpdRFORcDRZgWtoTvq6dUrwXCChgo
	 a4dDADvunTMRBuFJVLmPXZ5fEPyUgxnfRrJvrEiMrYwv4Jl5qp00gU/f9bMxPVARrm6iQ
	 vxgXem04Pt60lbDETSb/eyYvjRNpQXBvgnUmB5YL1vx7gtiNXCswtCAaBYNWqYbjNxBaT
	 AGb7Ou+GBx1+kto06x35PYhY+gdF+jmUrbGkZV6RN5505KWSchF3OUV+1ibh2OnNyIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646866;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lrO3eQlqRQxAbubvnQ7TLUL6+V4MBrA8gKU2zT775w4=;
	b=ReL8apliUKJu5EcmPhyPVJL9FYgGS9StKw0fUfzjNo/VDmtWGR+31pDknyh5d664drg8
	 6ueaGw6aXC8Qayxh/tdAdyFkn5ZYWNEP2Sv+z2xnoh/WHuyuSPhuKsuMD3QlOux4Xj4Fn
	 jOSJ+gZosl4l9eV/jSO/t4kGc3lUI4UJjRt7wgGZYKtsmj5enq7vu4Yr0EfE9VEMASkXP
	 MQ0xIADzvRjXTguRE/DLIAZi+hUzguCB45tZPcbJq2/W92to24i4gqxmrSALPFpj/04Ey
	 VLY1/nCmuEV5KEeaih2tdn31TXirIDQt0LUqnjEL+r/0y/VaImTmXp+8Am3//6LbjcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C1OFw1lw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63404606A322;
	Mon,  7 Dec 2026 12:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C1OFw1lw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E7EC1F00936;
	Mon,  7 Dec 2026 12:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796646866;
	bh=lrO3eQlqRQxAbubvnQ7TLUL6+V4MBrA8gKU2zT775w4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C1OFw1lwtM4Ng9WDCg2UEIG7O7ME7eFJT5PEnQlS5+VL/YsykyroVRUStq/N3GuN4
	 h+3slDFkgNeoA3mT5WiIm4XHsJkS0dyGz0F8VUDvSHzV281VB0tEp417/DJfknsHho
	 pGctKi68ryapLD08hnaFwYoaNH2MwwVBOwMkZ55M=
Date: Mon, 7 Dec 2026 21:34:24 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Alexandr Pogorelov <nert81i@ya.ru>
Cc: andy@kernel.org, dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: fix alignment in write_reg() call
Message-ID: <2026120710-amuck-renewed-a493@gregkh>
References: <20261207103934.2020368-1-nert81i@ya.ru>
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
In-Reply-To: <20261207103934.2020368-1-nert81i@ya.ru>

On Mon, Dec 07, 2026 at 03:39:34PM +0500, Alexandr Pogorelov wrote:
> Align the second line of arguments with the open parenthesis in the
> write_reg() call inside init_display() to fix the following checkpatch
> warning:
> 
> CHECK: Alignment should match open parenthesis
> 
> Signed-off-by: Alexandr Pogorelov <nert81i@ya.ru>
> ---
>  drivers/staging/fbtft/fb_tinylcd.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
> index afa8f1c74..d58b12472 100644
> --- a/drivers/staging/fbtft/fb_tinylcd.c
> +++ b/drivers/staging/fbtft/fb_tinylcd.c
> @@ -38,7 +38,7 @@ static int init_display(struct fbtft_par *par)
>  	write_reg(par, 0xE5, 0x00);
>  	write_reg(par, 0xF0, 0x36, 0xA5, 0x53);
>  	write_reg(par, 0xE0, 0x00, 0x35, 0x33, 0x00, 0x00, 0x00,
> -		       0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
> +		  0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
>  	write_reg(par, MIPI_DCS_SET_PIXEL_FORMAT, 0x55);
>  	write_reg(par, MIPI_DCS_EXIT_SLEEP_MODE);
>  	fsleep(250);
> -- 
> 2.56.0
> 
> 

Please read the mailing list archives for why this patch is incorrect.

thanks,

greg k-h
