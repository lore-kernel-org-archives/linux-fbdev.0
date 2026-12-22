Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946760;
	b=TqdTMik3ilR2UtsJ/QgKlLBeaqS+4nhIm4dkLdVYrfrQ6V4p0vsOOpRykQh1wZ2Gc44W
	 hcGDOZlN4jvvf4whBjKdUV+UU5NHhVlpzvd/7KlT3gj03WIKfjzOxN/ueW+JCqg6jGY+U
	 ZiBAGbJvJLCfSlqB2nDDPeCGi1jWVNoRyX0ckwAWaKTRL4h38cJAEH6M2y6qo4Lf7JoyO
	 HM/oHSI2eo+yDITt0cghcrz7N/ukVwmoGkbdAIkdnKx1r+mG8SQE3e4Lm11hmAn7Mz1RY
	 CME9g1ULvOVUBR3Pt5PcaYhI8KXRp7JtSo4lZwYgGZUEQR4eXTzdrahTzkhNga+4R0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946760;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PoRkQoHmrBRvFZBkgJA4gvTwxWxQkaJG825WK9pnd0M=;
	b=qxIiKtFmJRndN6Na70F7fMy6N0QOxNcL8PbONqwSaudgREQUH1Epr/Fpqo6waqpJLOTu
	 vC5XviAuTTUbvKEDnL/4Pxs3VYNiPosY6u8/BV5tYIQ0eWSiQ/TtkLJCDE3QUVX0AcOl3
	 U0oZL01pfOsLYNT5I5L6S4B4ThWigw7kQO8K8Y9UJm09MD+W0xeooLKrImdwFWnEm/L11
	 9y2zsaFUM+aHeYLhzDoRwBpjqQiF2xHlSwNMlE2aGIHFuB865mi1B+7zZ6TJ0ADJFbUg9
	 oRNiZG9o8qk4ZJEMhcEUfkAWdLpcph8rT1DQl3I8JyniJg9K2B8LU72OW2rCk3lxZ5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y88yffZp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0D3606A687;
	Tue, 22 Dec 2026 13:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y88yffZp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D16F81F000DD;
	Tue, 22 Dec 2026 13:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797946760;
	bh=PoRkQoHmrBRvFZBkgJA4gvTwxWxQkaJG825WK9pnd0M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=y88yffZp5j39fQf9CfO+oyv9JvTNaq9GEl0dkH42sI2cnNoDhnpSso9R7Ec87Fm+3
	 ssv0bavg6m1i0zqQovFt0DWnckhTkTquJJeVTaaGtjYfeY4VlpDJl0Xu0el5/fAb/y
	 +sZHA2L6MR0Y36P830Hplrodys0pmaX2TO3H731c=
Date: Tue, 22 Dec 2026 14:39:56 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Lorenz Barta <lorenz.b.barta@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: align arguments with open parenthesis
Message-ID: <2026122243-talcum-violin-dc65@gregkh>
References: <20261222120516.21812-1-lorenz.b.barta@gmail.com>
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
In-Reply-To: <20261222120516.21812-1-lorenz.b.barta@gmail.com>

On Tue, Dec 22, 2026 at 01:05:16PM +0100, Lorenz Barta wrote:
> Fix alignment of arguments on the second line of write_reg() in
> init_display() to match the open parenthesis and clear checkpatch.pl
> warning.
> 
> Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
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
> 2.53.0
> 
> 

Please look in the archives for where this keeps getting rejected :)
