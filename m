Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113607;
	b=dotlcK+2tUQ4ba/9G1qzUIJPX1sOYC3OuUt0SjqOzP2/RsdMhS4QqOR7IJQcawIMi2TG
	 aegPc88ALZZONlvbqk+nAe1wxtZA8bxsIY9SaJIHnP6klvhHQ+E1dzznh8iR2rz1QytgG
	 cuDk8wvZI9HuEC0ClC7fAacuFwFeGvBwq4YTUO7Lx0ztCA2KgL3dIN3HpBN18mxD7QamZ
	 sKbRtBeKO571v/fPK2DGM+40MluXxmC2oxItm5uu/ycsI3zYl0VTBvMU+Lyol6it8dtji
	 J9J8CtdDN9u6M0VOTE6mqtbJgY8NGHYZxkeJKXFttMjJws8WMnC+5n72/sTfSKkHqtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113607;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mSQfGwPkYFxReGUVFAQgTHbp79uCsQwrAW0Ea8ob2uw=;
	b=bxUFqdPUdJe3TgNBP7EtBSApn/Y2hZCBXcHM2Lhvsqcgwl5fO6rmZBXccM4lwD+Oc31H
	 fzCyyyZxup6KLt6gZUgb4ad7Thg0Xn1dcIUqw4n5fYT8mqBXAeSoct6/HNEhacxde6/Qo
	 T2zmMcrjv+qJ6qRzm2eeSXZ2WWwf0Vt/vu/myn0JAjRCVuozbBnKOxZvccbt+OCM/Y5J1
	 V7DV+zBoTqvOVy1lQtWo8hfADIKL+uFKeY7fgz3C803vMh43BIEr0zfX7ILQVqtR52sGA
	 REb75ip5LlNkJxNFJ/v98bN6mUMk8tD4GhVVY+CwQvWxqDd5NIXhc75tD2AytT/w0Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hGy8hpC6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56557606A33D;
	Thu, 24 Dec 2026 12:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hGy8hpC6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57C9E1F000DD;
	Thu, 24 Dec 2026 12:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798113606;
	bh=mSQfGwPkYFxReGUVFAQgTHbp79uCsQwrAW0Ea8ob2uw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hGy8hpC637aggUkhRwb8tkh9ptwXZCUuCLYdGqG1gOzfAniyyIcf9MCwZ89GDOsG/
	 Elw4/QILfU7umvAcsEoZbvw49zjoOWWzXTBhHzbdx1nlTH9+FDqUsMcDlK4+ADY2QE
	 D2+J0POEwqK9TZHO5sdmc+SdklIP8kgBFHCcWIM4=
Date: Thu, 24 Dec 2026 11:26:09 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Petr Nemecek <petr.nemec11111@gmail.com>
Cc: Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: sm750fb: simplify sm750_set_current_gate()
Message-ID: <2026122429-stimulate-shed-235d@gregkh>
References: <20261224095239.46766-1-petr.nemec11111@gmail.com>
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
In-Reply-To: <20261224095239.46766-1-petr.nemec11111@gmail.com>

On Thu, Dec 24, 2026 at 10:52:39AM +0100, Petr Nemecek wrote:
> Both branches call poke32() with the same value and differ only in
> the register. Use a conditional operator to select the register and
> remove the duplicated call.
> 
> No functional change intended.
> 
> Signed-off-by: Petr Nemecek <petr.nemec11111@gmail.com>
> ---
>  drivers/staging/sm750fb/ddk750_power.c | 5 +----
>  1 file changed, 1 insertion(+), 4 deletions(-)
> 
> diff --git a/drivers/staging/sm750fb/ddk750_power.c b/drivers/staging/sm750fb/ddk750_power.c
> index cd63f43283f7..01ac0ae5fe82 100644
> --- a/drivers/staging/sm750fb/ddk750_power.c
> +++ b/drivers/staging/sm750fb/ddk750_power.c
> @@ -74,10 +74,7 @@ void sm750_set_power_mode(unsigned int mode)
>  
>  void sm750_set_current_gate(unsigned int gate)
>  {
> -	if (get_power_mode() == POWER_MODE_CTRL_MODE_MODE1)
> -		poke32(MODE1_GATE, gate);
> -	else
> -		poke32(MODE0_GATE, gate);
> +	poke32(get_power_mode() == POWER_MODE_CTRL_MODE_MODE1 ? MODE1_GATE : MODE0_GATE, gate);

Ick, no, please no.

? : should almost never be used.

We write code for people first, compilers second.  And in this case, the
compiler should be creating the same code either way, so there's no
benifit in this change at all, sorry.

thanks,

greg k-h
