Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091806;
	b=ScqnildguQI+G1r/obzun4uqCglK7ayJaUSK+MX6jTSyqWKiWP/WZuJPvmbjDK+JJLnm
	 clyE5J7/IetlDhG4H2px5b1A/mIbfkstBzlfK2IKiRpFv8EWOsohwRCbKvs2t2JIyzIIV
	 ij/BwmA4jlHmww45+LYn9M9NzSLGDTuVEw0RsYCxOQlS0etwbXot2Okm9V8nWlptHNQ33
	 NjE2Y/QCUyB6Bhex9L7aCoTvB4D1YUo2/bXM3lYor8wxyoCXb9d0w2PrhEgVJy4VgCCxJ
	 UtiILBezq7e0idNzhvO+hTIJAMMMNIUmD7gkthUZOZ6hyOU/l+FsMo7zqqpJRMb6zSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091806;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=q7EdAl/qrypNKma3VXyo3gU797hUU3xsiuKJcw8Wvhs=;
	b=A7zYCPXmYtrQst3IMRT8Sm2fDc9sD3W9dI3cA9evjA7HvTscsTcxHVWyFWaPyQRRAqHA
	 +LaoDGczCvN2F8s1PKcOtKfdKK1tFofTQRrOw+tkbH34Lf2IWxaWxq3yEsGodojZnU4wu
	 q9fd3dvDENtLyw2cKjNEjsNp2jffeHcOTvn6IXTeyye/YgD4IFUwYVP6cVR601r17Bst2
	 d4JglGdOwN4vj5T8g5puwHKNp53USUnsQDkkJaCSr9/WaaRWC0gd2TmcZPA/fxlmKsFEF
	 2X1dtBBIkLPC2xfePF32CvNTbiq3jPYLzbXNes85slQcogs5VQBXuCr7a5a8FRMaCng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eaCg+jds;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B201F606A31A;
	Sat, 12 Dec 2026 16:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eaCg+jds
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A701D1F01562;
	Sat, 12 Dec 2026 16:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797091806;
	bh=q7EdAl/qrypNKma3VXyo3gU797hUU3xsiuKJcw8Wvhs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eaCg+jdsxCJooBJD8s6zsjevOaE0IPUWHSZ9qmADDia44kjlCKOkDJDJYlLFQ2xmz
	 Nlq8I6sJYC8lFcSQA/jI8cnVz1bHOXXOKsN/2ioR5GhaF7mUmCUK2qUegVuhLrNr3n
	 WpZdAiIyotv3FFR/9oMxMdo/Q1xZwPvKwBOm9uLo=
Date: Sat, 12 Dec 2026 17:10:01 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Kanishka Solanki <kanishkasolanki456s@gmail.com>
Cc: Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>,
	linux-staging@lists.linux.dev, linux-fbdev@vger.kernel.org
Subject: Re: [PATCH] staging: sm750fb: remove redundant assignment to
 info->screen_size
Message-ID: <2026121252-corned-deluxe-21ab@gregkh>
References: <20261212140701.156692-1-kanishkasolanki456s@gmail.com>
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
In-Reply-To: <20261212140701.156692-1-kanishkasolanki456s@gmail.com>

On Sat, Dec 12, 2026 at 07:37:01PM +0530, Kanishka Solanki wrote:
> In lynxfb_set_fbinfo(), info->screen_size is assigned
> line_length * var->yres_virtual and then unconditionally overwritten
> with fix->smem_len a few lines later without being read in between.
> 
> Remove the redundant initial assignment.
> 
> Signed-off-by: Kanishka Solanki <kanishkasolanki456s@gmail.com>
> ---
>  drivers/staging/sm750fb/sm750.c | 1 -
>  1 file changed, 1 deletion(-)

How was this found and tested?
