Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516472;
	b=MnLhAVSAQOyNz/meBw0W+OMEC65GBew5vv0ImPGYJdre3LphpkpdKUj7gcRPGlYQmNd9
	 e/nuYwpPbY2m1q8GEOwakjeeMwIH210DlXJwxK68Q88M5pMTVRsKgN89Hy+kxnDi2wf47
	 ikNwBN1eT7gxl1t+cwBrrnWmFmbA6ZBRmk+b7cZbpRIu1oqUHIMjtzy8k/5ssaQ76Ucl4
	 e5BAeCO4tQSSWdrTPD6ljzRlp3goxVPtXOrxWWQiwBycsAuTGjk4KJ/ds5/um332OSi1C
	 nyPFHBNwIdS/A1ZffwmDLqYNcdFQc5e/nJj4OJuAtSaFkEVgpkxNmjAstTwNQ+u4FzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516472;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UDUyOMgL4uHIPHj657frR/PCpGBILxOLLaWn3haxU9k=;
	b=I6RfAh+sMf6rcQXIhuFUCW1615cIbyPE6xiL92dY51F6BXUuiqqLC2uEzi+6GNiOiTkj
	 Aem0aadY/VOO211fzdUP6auK+27199IZni0R8WimsYkTxI4amYGHMHhC8/FJmnR4CBu/o
	 HvpkoNq2LH686H1KW7Al+QNXgV3bIPoGK6+o+sjyUQoN+zQ6R++p9wIrIdJGKWqoPL88x
	 ra7rIjrmUviSSWliEitsgtit+RKw/FNqfhjbHclqRvp01p1z/r7wBQwPzspwDDTjWreVD
	 pSD7UHoCFxuo3OjpQnA6Zi86mwSBOdUVcQs6E/mG1yRbdhUkoFJWo4gknaGb/mbmo1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l2tvBRa8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E57606A31D;
	Thu, 17 Dec 2026 14:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l2tvBRa8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE7551F00936;
	Thu, 17 Dec 2026 14:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797516472;
	bh=UDUyOMgL4uHIPHj657frR/PCpGBILxOLLaWn3haxU9k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l2tvBRa83+/8f752NYIlK7A9UdayDTRQm5pa8IjqEtHvDcnDhlmCVQCplYaEhAFE8
	 Ahju7Uetr0I48cspFL0Nk2j63H4cKWuz/g2817OHVQdYEEP50n0R955k9+8Qn4W7JK
	 u1dB4fyfm5LGaTc9KiegB31pYv8nupyFhYITWga4=
Date: Thu, 17 Dec 2026 15:05:24 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Prapti Patra <prpatra1782@gmail.com>
Cc: sudipm.mukherjee@gmail.com, teddy.wang@siliconmotion.com,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: sm750fb: set color offsets on the requested var
 in check_var
Message-ID: <2026121706-rug-companion-6e7f@gregkh>
References: <20261217123033.45259-1-prpatra1782@gmail.com>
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
In-Reply-To: <20261217123033.45259-1-prpatra1782@gmail.com>

On Thu, Dec 17, 2026 at 12:30:33PM +0000, Prapti Patra wrote:
> Compile tested only; I don't have SM750 hardware.

You need the hardware to test logic changes in this driver, sorry.
