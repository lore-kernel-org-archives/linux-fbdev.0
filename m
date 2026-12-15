Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316838;
	b=boRk0yLPN+skJDBl6yB5JrT52tAfZbQXj+5poqCl/O8vzFPGSHQSTtsRnQKMdCdAH9Ly
	 rzErnzh0tyujJfAOb+2WT2FTI/o+stUw8Bl53srHXCrbEiZHaRaEK9Xw++3z4ijeL7VbP
	 lWNPJSGFQY8QC/e78ue8fvkgBJPqVpArYM2afLexc5VywP0gCn/EGfpRPLDDe+kMVSdoG
	 fTRLffRrnknh1M0DF3yzrAasXBSSkGiiBSRN7LediRYwWLAX5/1gmpX926P1mRurH3nD6
	 bz1qcSQ+hC4ZeNpHZpUx2YFCjzVPNN/s7l+uUH3mJZOKnvdxJ/JDnZPTLoh0YzJclOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316838;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JKGzv2Nx77rVmdfQfBXm8hLykr7Z6QgnmXlAhVQTuII=;
	b=Dc6TI8Eq2MIL/k7l9ifn5AYK6f29NTFaglM2wWmNDmUkPMLVawzVL+eUFeI6fMcciG36
	 RSm7VwdNIF1RhCD08NuEVU2QOMd+ThuXIcjIqHg+EdKSdJ2Fxh2ZHxr6TzirT56C03LzM
	 lM57Wor0akPKG4VRFk4eYehgEIsalN0ntO3wXS/J8eNUyJ4/R7hdLwcP3MidOg+e2DcVt
	 TqJ42k5SyPm92lRJixANWHX49raGs5YHtSjBCdO8kegQOxRz0M3Pn/vo13qN+avhcN01e
	 gKZuOyVVBLeWUPxSQUErkAFWzOVuVla8+VVXlmBf8iyyie780fvtRMRltUOp8ncLcsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ihyzYKxS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 118FD606A31D;
	Tue, 15 Dec 2026 06:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ihyzYKxS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 098AD1F01564;
	Tue, 15 Dec 2026 06:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797316837;
	bh=JKGzv2Nx77rVmdfQfBXm8hLykr7Z6QgnmXlAhVQTuII=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ihyzYKxS7WJFXeIelwTGsR1/nulRzQSckUsnXxcra3l517kuaF4VLleZKA08U+pp+
	 mH3N9kA8XtCRllx9fHTV0roEcvXhORFnTl1Pckrq4C1mo9eLmBjm0V67oJkG4xqquS
	 RR0E0MeHcmqiWMOpm+pSwi/3WqBZIjpt+Q6RdhoE=
Date: Tue, 15 Dec 2026 07:40:18 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Muhammad Saqib <saqibscientist@gmail.com>
Cc: Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: sm750fb: remove unused variable tmp in
 sw_i2c_wait
Message-ID: <2026121503-appraiser-cherisher-232c@gregkh>
References: <20261215063332.118721-1-saqibscientist@gmail.com>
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
In-Reply-To: <20261215063332.118721-1-saqibscientist@gmail.com>

On Tue, Dec 15, 2026 at 11:33:32AM +0500, Muhammad Saqib wrote:
> Variable tmp was assigned inside sw_i2c_wait() but never read, causing an
> unused-but-set-variable compiler warning under W=1. Remove tmp and its
> assignments while keeping the delay loop.
> 
> Signed-off-by: Muhammad Saqib <saqibscientist@gmail.com>
> ---
>  drivers/staging/sm750fb/ddk750_swi2c.c | 8 +++-----
>  1 file changed, 3 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/staging/sm750fb/ddk750_swi2c.c b/drivers/staging/sm750fb/ddk750_swi2c.c
> index e63f3b00ec4c..55623ad35be2 100644
> --- a/drivers/staging/sm750fb/ddk750_swi2c.c
> +++ b/drivers/staging/sm750fb/ddk750_swi2c.c
> @@ -92,12 +92,10 @@ static void sw_i2c_wait(void)
>       * it's more reliable than counter loop ..
>       * write 0x61 to 0x3ce and read from 0x3cf
>       */
> -	int i, tmp;
> +	int i;
>  
> -	for (i = 0; i < 600; i++) {
> -		tmp = i;
> -		tmp += i;
> -	}
> +	for (i = 0; i < 600; i++)
> +		;

Please see the email archives for why you just created a bug :(
