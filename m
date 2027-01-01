Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817225;
	b=aMVlYxt/4+YriCDX4AIwzMBACy/NyzEII01thlzNLx0XdkBHVxSbGoEOMdouJCK3VBIA
	 4GklLOJ9sq1PVDS4Wcv/dbA/vpBmJqpblBGgZzF63Wv1TjpFXdSjnKji2kYXxqLmVGp1d
	 kUgZh7nJWM/Dg0PjKmW5U9V9XdRPdIRO1tQeA9mmULLY7twbMY3BOHYmHC+x7GiWNQIhZ
	 qfIWXYOBMdLnHjUPPJjRT6ONFxqQikv4+aTI5lBcpxjpTdg6qb40aD4ufL3lQITWw222j
	 F+rWB2CtrU1tSlx5bLCzRBo5C+8La9JpBpjd2MRzfdwM6JG9A5uu3iaBRHhZlfysRHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817225;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Bi6xST1gc2AmH2K+d2piQqa8AA9esVVbadN+hfPX6N4=;
	b=IwNNwbitZFxZJOmk5sxGPaSrmWPgdePmFrj0W8/XJ+y7YPhKeQ5JNfRDvSRDL7E8w19c
	 p0uh84m235McRHGKNuPr3dbQlO+lJWIhPfH+aOB7HKtjd8AO019ySWGMB9aGP8xjXkAiZ
	 /4I8sfjEICzqkGWl8xxM2ML4A0zdy0dJqeYNEyaaMeVuqALLKveAGDS4hKb0uccNY+4uC
	 a4jrrT+x/lXhf340JEoJX48UC3cY7oaC9vlYpVaty/FzyiV5RSbpmaBGMVgctYqhSGY4J
	 nMUO8Zq4q8nyUrmLpxTjlJcZ6Nfw2+xoGYPB/jGoop2JamHQDLVvbGJCPqflY1MZtcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CfR3augD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E120606A685;
	Fri,  1 Jan 2027 15:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CfR3augD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A534E1F000D2;
	Fri,  1 Jan 2027 15:27:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798817225;
	bh=Bi6xST1gc2AmH2K+d2piQqa8AA9esVVbadN+hfPX6N4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CfR3augD168ba6VC1qZ2/WpyhPwswhPbvYrEvlOfcdFnvumOOYbKTmlPaSUhIszi3
	 NqSg0DY8dukpRqSjsYk9KHML/w/yT4k/a9a6C1seqVLMHFqcWvGKRnehB6OoD3wcbp
	 PgETeK+obl1yL99fCWfGyoHK9PxJEz3ftk3Zby5A=
Date: Fri, 1 Jan 2027 16:27:37 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: still_@mailum.com
Cc: Andy Shevchenko <andy@kernel.org>, dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: fix alignment in init_display()
Message-ID: <2027010123-feel-concept-59d9@gregkh>
References: <20270101-fbtft-tinylcd-clean-v1-1-359e5e94477d@mailum.com>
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
In-Reply-To: <20270101-fbtft-tinylcd-clean-v1-1-359e5e94477d@mailum.com>

On Fri, Jan 01, 2027 at 10:02:09AM -0500, Joseph Morse via B4 Relay wrote:
> From: Joseph Morse <still_@mailum.com>
> 
> Align the continuation line in write_reg() with the opening parenthesis,
> as flagged by checkpatch.
> 
> Signed-off-by: Joseph Morse <still_@mailum.com>
> ---
>  drivers/staging/fbtft/fb_tinylcd.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
> index afa8f1c740c568ae675ab1e658c73e75edbf3b8b..d58b1247262bd5459457b55e63388922181ffed1 100644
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
> 
> ---
> base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
> change-id: 20270101-fbtft-tinylcd-clean-83087a38c104

Please read the archives for why this is not a correct change.

thanks,

greg k-h
