Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526484;
	b=vrh0nXqDywwpllqSOe6v9nCGgLBLhZsx0dK644+Lep6tNPZuw1ic4mX07w+cUNOiLLMx
	 DYwFM2xT0HJvinOdQq0Cf6XJsZqFoyt5ev8bH4pHBAU96FK9FiHnSCjtTZPEGr50ZnJw+
	 bP0T0muxrpeWxHL+Je7l+6q7lbTXrbfdrN6hwc6hupJap4iiQs5dQQt5hC41+iid5CH9J
	 E0hgBkAlKt4O6KOFpYOXLoyOHUvs27osHkDA4KxZXa4bDP8mZ9LUX93DE5A5bHyFBdhkz
	 6pGohatGZKFK6L7PtPOKVcthDQa2jId+ceuvC9mbnyPq6iGSi+okL6OfG6/h85DBQiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526484;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XXD8wlQNMbqu2in5xcxuEKe5DGPTu9q3Zh79Q4WfVmQ=;
	b=2ZI8hu5YIJ1sEs6P/pPO4qTbbjZNWwyBsPa1/zSfzl3/Z8TCu4EHF/WcDjl/637bw9Wj
	 Q1USFAHG2AVrq+y48KT7MP8oc3lH5JzW5wMCPRmD/DmVi+0sc79LmEqyDpYoL5unEs8xE
	 f4u53HJv3+UlqwxLnN5hhdemoLWQYH9WM9x1z9Mzst1weZUxgEdcww37N+hAImwZCzL8Z
	 b5jMF9xWXNFwXvE51eQ6W1kc68atgj0WJegESsg1souwbliWQFMc6DUMp/MdgG2Sy30N8
	 Cul2ciZMSojLTW5gIjmMBQXFRs+nyUX3or6ndiqkM1TALCQWj706E78bkQKfAvplTdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zs2fU3Uq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D332606A681;
	Thu, 17 Dec 2026 16:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zs2fU3Uq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B8541F000D9;
	Thu, 17 Dec 2026 16:54:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797526483;
	bh=XXD8wlQNMbqu2in5xcxuEKe5DGPTu9q3Zh79Q4WfVmQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Zs2fU3UqdvaOja6Nr834AYrRsCNtmjzgcdNxpdYQyYrDNDRWQ6c+We/0NapTp4CEw
	 HkbS2MznSU28UBcRvIDb/BwZJVB2uSiV/6zm/lVA7DghImPMBp3xUp7UwK9PLSuaf1
	 Rl0vaDvFrSkt7NxEO4KcZMvmmYvkZHmifzwtScbA=
Date: Thu, 17 Dec 2026 17:48:22 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ayushi Patel <aypatel@redhat.com>
Cc: Andy Shevchenko <andy@kernel.org>, Tomasz Unger <tomasz.unger@yahoo.pl>,
	Nam Cao <namcao@linutronix.de>, dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev,
	Eddie Kovsky <ekovsky@redhat.com>
Subject: Re: [PATCH] staging: fbtft: align continuation line with open
 parenthesis
Message-ID: <2026121706-numbly-freeware-dc4d@gregkh>
References: <20261217161416.4085215-1-aypatel@redhat.com>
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
In-Reply-To: <20261217161416.4085215-1-aypatel@redhat.com>

On Thu, Dec 17, 2026 at 11:14:16AM -0500, Ayushi Patel wrote:
> Silence the checkpatch warning:
> 
> 	CHECK: Alignment should match open parenthesis
> 
> Signed-off-by: Ayushi Patel <aypatel@redhat.com>
> ---
>  drivers/staging/fbtft/fb_tinylcd.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
> index afa8f1c740c5..d58b1247262b 100644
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
> 2.55.0
> 
> 

Please look in the archives to understand why this change is incorrect.

thanks,

greg k-h
