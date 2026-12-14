Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234243;
	b=K/XuP7mE46fZgHC7988CPvRIqYAbdWgKUtmnGgFsb4omhZcI45vYdrbdOUZR1J/PDaOV
	 ixtrh2lQ9Ca9vfhN1DypwI/BKL3kFutlMNEDaEgm3p1OGBgvwemVo7PYJYfSMev6HmjNx
	 6dGN5ImZUjMCohPk0bj+0TOlpNTbz+Wsjlfz8ICL7qRPvwzkZ4weJQXD1+OoMkXaLpn3U
	 K7kC8Yfx+fX/LBqoJ9lhNVr7BXoj+CkFeiFSzOccksnFdH4POJOAWiMmDEHQ8CItdfTW4
	 thctnaEPtSTMgsp4IsUs7Msl7KXWsg4WMqNqxY+moNRbXCugafZIX9G9t0wysRWi2bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234243;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LklynFNosQsXSOAC/WHT/tc4MPtkh/CxAopKwt2I4p8=;
	b=QTvK7WIsKnORqhfUFrrg412Pd3vBsZjNamRWCqz1AmbM1bDlvA4WVHkiP1B1Qx6UwJVu
	 2roFBpXnIXgzsdKIrg5Wnos1PYA52hPYo9iY3OPxr0LfF77cYFszecSm3KSgi1nqmJzZ7
	 cf5MFHs081aZOlqGLeF0AaPl0bA/wsoXlyTWR6s295S2qeZ7VHdyALoUxbSmZxpv/G8aP
	 tXxwK/7UzzcWI+trxPQRNnqg0FnSQKj5Crll5+udFHsRtsjx59T3kNLCcZi1RMAxNIZhT
	 z83Hy3I9+eVRMR0q1jBIJt52wHC10yEeMboNYKRY8s66MCIJYjvkeckHG3WZhZM1hDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=boy8s28D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4F9606A327;
	Mon, 14 Dec 2026 07:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=boy8s28D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2041C1F00936;
	Mon, 14 Dec 2026 07:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797234242;
	bh=LklynFNosQsXSOAC/WHT/tc4MPtkh/CxAopKwt2I4p8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=boy8s28Dv8zb7p5x8y6Sz/TNw2Trjp1gqmrGYjC95EmbW+gy8D5lNboXy6bf7mG+i
	 4leBWz/yFlOnvmTpHjMjpAcTT0crEfCfIqOEOYVclE1ui2PKmnxeWD5UTO7sjB2uV/
	 V9y2MWPkUbk05pOEn8cJEWZKG3bnF/6id88TZrrM=
Date: Mon, 14 Dec 2026 08:40:54 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Cc: andy@kernel.org, dennylin0707@gmail.com, cenzhang@linux.microsoft.com,
	dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: remove macro trailing semicolon
Message-ID: <2026121428-decimeter-buddhist-8efb@gregkh>
References: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
 <CAGLmz9J5c+w4mmTmvrQUTT7hT+oX+w2wuTfLYkUHBnR5pVjjSg@mail.gmail.com>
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
In-Reply-To: <CAGLmz9J5c+w4mmTmvrQUTT7hT+oX+w2wuTfLYkUHBnR5pVjjSg@mail.gmail.com>

On Mon, Dec 14, 2026 at 01:16:21AM +0530, Himanshu Bakshi wrote:
> Hi Andy and Greg,
> 
> Just a gentle follow-up on this patch.

There is no context here at all.  What did you use to send this email?

Remember, some of us get 2000+ emails a day.

thanks,

greg k-h
