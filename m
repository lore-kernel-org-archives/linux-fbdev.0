Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681216;
	b=tjBf8/1J44e0WyASMs8cygoRS85CDbVcq2jJwMmvl5EdUNy5xX7t+1+TkLUcslR1bJug
	 05FBj/1kfkp7sAGUPOvT1LKgY7olKvc19mjqZvkRbGGG/eSHrGcHjheIwWece+L9hsDeO
	 iFj8o8SDPVUnnno5k5CQmBJw57Hlv7i56eu0PB45n17wanVpIOT5TMoMCKbzlmOEzegK5
	 Cgcw9QlvPICoPVz+2c88bTTYceJfI0jowid3Wn3bly1e9KCqu9/VZlPGkc1yxYFNKuzjH
	 BZk3OJ4rTGO3f7k3zGAgft+ZwoizikoaaSc8bqYuC8PTwi1Oo1v655dwySxp6uttQJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681216;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=klluWyRoMtfHeSJBvn250205kgS7ld8nsCvQ2HQVTH4=;
	b=0Zu1spvGve720EQ0AHMp79xrpkjBgVA/787LJKpbjULTT7BTkKZTc6pTJZJUNnzKMm66
	 m85CDTtKgdZKjft+rRoByf+vSzfad5yfmxHOFuB+5tFmSN6Shj2/KJpd/b4CBWWNmQ5jf
	 CODgbgrEC+Dig6kUfJgpi9zYebP3YPuq5FLmtC7fe6IsoH/KiX8TfEHPhh3F0p9gpXE2N
	 8DdkBmcCQeYt+Cn65WUl6Vjr9lhePWZTC3syDgIN0OjWWIkOc8QBOeAOzZE/rcHBaRc84
	 B0Ux1FcZCWZqgzWms6behoW5CqZmj69g6mrNUkQE2WnXBKBi9BU1vnBy4H8eJaKtEqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGCcv8lc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE16606A32F;
	Sat, 19 Dec 2026 11:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGCcv8lc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFCA61F000D9;
	Sat, 19 Dec 2026 11:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797681216;
	bh=klluWyRoMtfHeSJBvn250205kgS7ld8nsCvQ2HQVTH4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NGCcv8lclY7DgiyuuTIilmOyOCZlre01QhXfbE/SvMSre6iOQ6UjczdSG+eTocLJu
	 r/5IFgOVgsUhw8Ut4WO1z9qhbOgPdmQ8YZqVBes8+Pfi8Wp1jLiScfrntXcopLROuA
	 33sOqvSysoGis4D9lorDZbwgPD8KYtZEEzvhvOXk=
Date: Sat, 19 Dec 2026 12:45:30 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: dongdongcao84@gmail.com
Cc: Andy Shevchenko <andy@kernel.org>, dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: Align the continuation of the TinyLCD
 0xE0 write
Message-ID: <2026121929-rash-equal-e93d@gregkh>
References: <CAL-Ay8jXD=sVEBbwZF_bbZd+3vF3WS+T22PeQrUwHJBJL0=L-A@mail.gmail.com>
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
In-Reply-To: <CAL-Ay8jXD=sVEBbwZF_bbZd+3vF3WS+T22PeQrUwHJBJL0=L-A@mail.gmail.com>

On Sat, Dec 19, 2026 at 05:49:17AM -0500, dongdongcao84@gmail.com wrote:
> Align the second line of the 0xE0 write_reg() call in init_display()
> with the first argument. This resolves the checkpatch.pl --strict
> parenthesis alignment check without changing any register values.
> 
> OpenAI Codex helped identify the checkpatch finding, adjust the
> indentation, build fb_tinylcd.o and draft this message.

And it is totally wrong, please never trust tools like this.

Also read:
	https://lore.kernel.org/r/2026080354-skater-urgent-31b2@gregkh

And finally:

> Signed-off-by: minyu_c <dongdongcao84@gmail.com>

This doesn't match your From: line, AND it's not a real name :(

thanks,

greg k-h
