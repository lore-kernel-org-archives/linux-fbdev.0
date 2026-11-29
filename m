Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955432;
	b=r0vBm5Yrlx2UFPXYkND5uYNlENwPk9chNRIfIV5UhfzsMyY7IkKicuCvoA3DUx69Kyc4
	 OGvhJRmqfMYvSq14ijqPK/LVyDunEKMWvzK01bMVy1Za62R8k59+705U82+dVlBuxKzsh
	 DNZL2I5VQ73SW346y2zGJTptrnYKpvYT5sthee8igyEsgWsOp8nUKd20gMqR90wIfnjzZ
	 5vs9mdBLoJwvjXKKg7cLF91ZHQbOv9rzW7QbWDLO5xthHM1PW554KSxevMHWPik3j9l77
	 7zFATzYamRPETYsSriHNEZHzCSa/U8+wf5GxaXgfIvNMQ+5w88DLzfjR6ik8x/fa68g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955432;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=w8+gKnt+CT2m4/Jba636KiYI/Ptd0Tx1iKM8h/7bogU=;
	b=X9gbIcKBgnmkK73ALfss+kRLKAfCe57TQxSCuwyzsJp0HscpNgbwprnkDVGU2/h1zsBi
	 wuBCuAzOZAEl46tewK5yPr36ZJ8xWNN7EuQ9n56f6nbiz7E8avh/XFcUtO15etDilz/+n
	 P5zx6Zyq9g9IQqFBc4DK/d0q3OuwIK88QCSBTaCuSjlmaUGm84j8XT36coDHGv27OrLnO
	 xzsBfZv4SYzgsczF5jHqJ6UWOzrnMFDzRQ9Q0a+GRCTY+Lmw/AmVfGOoZM7hZRC20unCj
	 cvHClvcnDu1y0NfNzHDP63mCUjGFJkZaFH6WgQ4ZtVJQUoFzNyYY7jJkIAUqdums3kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="mwVuI/9/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78243606A31C;
	Sun, 29 Nov 2026 12:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mwVuI/9/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D50A91F000C1;
	Sun, 29 Nov 2026 12:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1795955431;
	bh=w8+gKnt+CT2m4/Jba636KiYI/Ptd0Tx1iKM8h/7bogU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mwVuI/9/UfuyJx5CfpeOuaBC8cgGEQfHJFHs4cfox/yNsAOdKa2zMP+MrNUAjvLmb
	 LbjbMnF1ojN1oBr/m5vJ1ahC/vUqvmXaDNGgwO47DTNiHnne+Em1BfpA4WigtXmGz2
	 iAQXy7YdXNCalSzL2y8NWI8f3afrOH+8yffZM+nE=
Date: Sun, 29 Nov 2026 13:30:28 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Cc: andy@kernel.org, error27@gmail.com, cenzhang@linux.microsoft.com,
	dennylin0707@gmail.com, dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v4] staging: fbtft: remove unused fbtft_init_dbg()
Message-ID: <2026112955-revivable-unwelcome-6b95@gregkh>
References: <20261111163819.143147-1-himanshu.bakshi478@gmail.com>
 <CAGLmz9+PdyZbZ4u5UJ+n19nwoYKR4gOgVYMoogZ7CdmNG-=M2Q@mail.gmail.com>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGLmz9+PdyZbZ4u5UJ+n19nwoYKR4gOgVYMoogZ7CdmNG-=M2Q@mail.gmail.com>

On Sun, Nov 29, 2026 at 12:09:38PM +0530, Himanshu Bakshi wrote:
> On Wed, Nov 11, 2026 at 10:09 PM himanshu bakshi
> <himanshu.bakshi478@gmail.com> wrote:
> > Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> > Reviewed-by: Dan Carpenter <error27@gmail.com>
> > Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> 
> Hi Andy and Greg,
> 
> Just a gentle ping on this patch, It received Reviewed-by tags from
> Andy Shevchenko, Dan Carpenter and Hungyu Lin about 18 days ago, and I
> wanted to check if anything else is needed from my side before it can
> applied.

Odd, for some reason this isn't in my queue anymore, thanks for
checking.  Can you rebase it and resend based on the staging-next
branch?

thanks,

greg k-h
