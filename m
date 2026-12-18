Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580591;
	b=wgSXtQwDaGQY5fQ3APgZaUZ6EIBqszdZ9Q/QbhsIvcbw92JipP25vFuMETt39TzF6UuD
	 yQs4u45Nl02NmCzbLIOhbsEAThLZdB58tAL316SZCXBi8Tjmph68lQGsa9yK01M/AiS4V
	 gg+yf50E6YnBzXwQpmjwxRP8QanDo6z4HbeIRrF5iQkWlOX9t9vcqaIFHC6zArLrT0tPT
	 8LOD7bCqmO/mvDoXgxb4UmJ0Ls5rmZ/0L9aWMiAxrl1PJKxIGCnV2bekIbFdFkaX41VvR
	 tTF66/8ucfECOx98ivHsS/obljH2L0CWco7FkrmzoebS1qD/AjdaOrE4yRkosVE9hDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580591;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/PZtkFPlnDkM8PMlqgeEG6RuTEYnTEw9LMkdskavLn0=;
	b=UKM4IKKmHnP3zD2EUsv12EIl9h2KY12fClUK7k5JFPXdxU5idj79PxlkNk+HJoIGZL7e
	 RVs7/Z3ftthA0+gxKTQPiFvrsnjhfy2xXTkePf8UcW2/pxc7bu2d3QQAs/H448wSwF5mm
	 ROESuFc4adoxOzVp7jvgiO/RfTMHaaESfH5Z2owYoMI/Q3WLX4z/z5qpLjN9VxU7YcK+/
	 d3jG0eGMHuA8qOEYJR3ZAcBtiX+NdasSojov+HfX0gvMBkrGIHamPjBdw3czbtChVzxf+
	 28hWVDf9SLfpJkxskQgdEbuEu/2D3j9+3mLQfdaGP1UdzRmwjsIA/WBML/IGEbxZ+nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wLfWzLgo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACE4606A32D;
	Fri, 18 Dec 2026 07:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wLfWzLgo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30FD91F000D9;
	Fri, 18 Dec 2026 07:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797580590;
	bh=/PZtkFPlnDkM8PMlqgeEG6RuTEYnTEw9LMkdskavLn0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=wLfWzLgoBjsljSesJSazRg6/Kdkq5G1TwPKhS/BIW47pGjt9Il9pF+DeezRepF9cC
	 ks3i0kqD+VSm5XFCU/K5y4WKVv09AUTWlX1Xr1Iy2Wlrqy9lu+QC2WNmV5OHVt+kqW
	 GstkkJLz7bgMstLw07I8m7grGT+bhl1d9eAmDuu0=
Date: Fri, 18 Dec 2026 08:53:30 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] staging: fbtft: tinylcd: align arguments with open
 parenthesis
Message-ID: <2026121813-unwitting-clump-f4a3@gregkh>
References: <20261218013449.34095-1-danielgabrielteodoro17@gmail.com>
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
In-Reply-To: <20261218013449.34095-1-danielgabrielteodoro17@gmail.com>

On Thu, Dec 17, 2026 at 10:34:49PM -0300, Daniel Gabriel Teodoro wrote:
> Align the continuation line of the write_reg() call with the
> opening parenthesis to fix a checkpatch "Alignment should match
> open parenthesis" check.
> 
> No functional change.
> 
> Signed-off-by: Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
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
> 2.56.1
> 

Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- You sent a patch that has been sent multiple times in the past few
  days, and is identical to ones that has been recently rejected.
  Please always look at the mailing list traffic to determine if you are
  duplicating other people's work.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
