Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356352;
	b=h3IouJuhIn4WVckwnSIMlc6LUgVEcivEUyJzBYnJozyyI+LjvbC4IEswNwEOpyG0YB/P
	 CTp41HyQo/ovnTXrfRwavt7QknLw5LdlXmP8R7SGURhlWqN1LTcPwH0uAcUu1wKamR+G7
	 kof2CfdOEwNKhfCpEER2lVo/BFZXLMSkfTVWIskqQTGE/apIkd7fLnuBCGLAokwi9dZfR
	 zB1d5pHPYuwI1ZC0BDzryejhLPtLpi3SgMbPTa8Qf4Tj7lAasw8OSgIopqnHmUtgfNti3
	 O2/doR1Pv14lhksZp32sp41FfPy5PazgeVJv9PKES23ZXX7RQcmikt7UOMam7iMzhDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356352;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Cx0FC9I5cwlBynSOjNczf2HWWdWtjqL+08FM3Cv+mkY=;
	b=FlmU+VUMcAQ4qJs7xdPIPpt4TsWCOKWraR9iLaiu0EaAaS+qm2P0vO4iBSXifrXNhgkX
	 rVpWKWEGb1hzwaICn7v854gRDVWHy13jIxExBhhq9zjwoBZXW76iYMJVhf8ooHt7OCGqp
	 oAC4pOtoKNp+4J2GIG7Rlt1bjr+RzUwqKKPrJtDoIEiHkhbAzgHU1EnE06R/qgvbR+Co2
	 VYppGvB7bOvrGkOU8A6sBNkXTpVUH95jhih+2OeleDk5Fr28Ii0N6Yyq0MDmy3LOr6jj6
	 sAsw6CpGYWGYnCLSuJseObP64u0Z4jIfXkU9ZvvEn5E4UiZEvk95HQC8JtBAuSfwUYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YIOtkZah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9B0606A32C;
	Fri,  4 Dec 2026 03:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YIOtkZah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1BF91F00935;
	Fri,  4 Dec 2026 03:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796356352;
	bh=Cx0FC9I5cwlBynSOjNczf2HWWdWtjqL+08FM3Cv+mkY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YIOtkZahRT6G+KBGEKcHx3a9p+TKWsFDF8OOZjm3VUs1S93zGHmiY7BoTmaeokNll
	 9r6Bebejdy9me1s/hMJid7AKrqh02MExK9UfBCI7qgP7d8yMI1hnXPnOE2C92V5A0O
	 Pa32nEslCRfTvaTeuqVYfHx6cB2peXngBj0LSTOs=
Date: Thu, 3 Dec 2026 23:22:18 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Mark Brown <broonie@kernel.org>,
	dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: fb_ra8875: replace udelay with
 usleep_range
Message-ID: <2026120359-superhero-shimmer-ac1e@gregkh>
References: <20261130182913.247536-1-vineet789thakran@gmail.com>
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
In-Reply-To: <20261130182913.247536-1-vineet789thakran@gmail.com>

On Mon, Nov 30, 2026 at 06:29:13PM +0000, Vineet Thakran wrote:
> Replace busy-waiting udelay(100) calls with usleep_range(100, 150) in
> write_reg8_bus8() since SPI transfers execute in sleepable process context.
> 
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> ---
>  drivers/staging/fbtft/fb_ra8875.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Please see the list archives for why this patch keeps getting rejected.

sorry,

greg k-h
