Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.189.121.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853287;
	b=AzeMVgkIndx5HpGwZXfuG9NJjWRQwQuDMO1AsX3lUlKzquDjU9B4aSuVgTxyCe3XLjPJ
	 y4tvr3qQRAWSOwfEVjP2zvRu2Ty8KuWYMwORo8QfDNZ2AVGI7dRwNrThO7PLdrK0Bj19I
	 xKL8GDnZ5VFLzl7D8X3QFmYiMkExrmp9XDM/xvNSvVLQ6H0yRoc25AElqjer4g7sk2JMU
	 IApUwSJoGOiW2c55aY/+HRI49nKPhgZ7/nLL2kZzXalmdlzshkcOPZRIow72N6tMgUj/D
	 cTwj5I0hhRr/ijgq3igXfUPOJEaOfYvHwanoDtdoab4D2P+fPzvJmVZbuLboKY3sAhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853287;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:MIME-Version;
	bh=a0QQVR1KA3Mo1itiO8swYrzs+tTXzrdpaMQ/Pxf89eg=;
	b=WJS80jhy7C2sdl/oJmKzWt6sp0sSjc6Bb4qggSwuuI/jqm6DgW7KYfEYRJaOQXWUjKS0
	 9bfm8mvCXp5yBin4GizH7U/4tEvbllbM+0Ee7AXXPPQsI68nBK35pZ8haV0d375LITxxb
	 y9xpoiB31GkMs5yzzaP2Nx1L05rFyi1TgvAQseyaixY432OwtqeUZrzFvwK9gaBvV+PzL
	 vFFASVi/ICtzQiQyHZVQbLW35dX0s09QVBgjflrEAEJXCYs/o153UXxUlHKRoePGKfCmP
	 ZmZItN8fNbdXa9VYSw7nmkcrcQSCwSHyGHu8wQH/g/UOMyObK4ahp8FLSfTxcj1Iiow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=itx.no;
	spf=pass smtp.mailfrom=itx.no;
	dkim=pass header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b="FGr4cU/v";
	arc=none smtp.remote-ip=91.189.121.228
Received: from mx.itxnorge.no (itx-kvm-14.itxnorge.no [91.189.121.228])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D77606A31A;
	Wed,  9 Dec 2026 21:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=itx.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=itx.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=FGr4cU/v
Message-ID: <514652b0e449672aaea72d62287a75e8d1bd024a.camel@itx.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=itx.no; s=mx.itx.no;
	t=1796853278;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=a0QQVR1KA3Mo1itiO8swYrzs+tTXzrdpaMQ/Pxf89eg=;
	b=FGr4cU/vpgVMRxXV5oVbU1u/HD+grsgQBM0pf60ZFlnsuqGIozOvZUZ6YaInLWcbSHs2V8
	O6o/lRA7u75FHTlmOK8w4gwhdOzaZIS5ZW1C67RasYkV6hH1ZaxP1P9zx0EUwtIGqM9Oog
	0bXoAteX+R2PxCDb6rWY9DZUpU90Nog=
Subject: Re: [PATCH] fbdev: atyfb: Fix the pcim_request_region() check
From: Stian Halseth <stian@itx.no>
To: Helge Deller <deller@gmx.de>, Shixiong Ou <oushixiong@kylinos.cn>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 22:54:36 +0100
In-Reply-To: <0d2a0a92-41ba-4f71-a861-9a32db4433ea@gmx.de>
References: <20261129222747.499487-1-stian@itx.no>
	 <0d2a0a92-41ba-4f71-a861-9a32db4433ea@gmx.de>
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-mKkoCgyJNriXsbqy9oGX"
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0


--=-mKkoCgyJNriXsbqy9oGX
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Helge,


On Wed, 2026-12-09 at 16:59 +0100, Helge Deller wrote:
>=20
> > aty128fb has the same inverted check twice, from e36aa3669e0f
> > ("fbdev: aty128fb: Convert to managed PCI and ioremap API"). I have no
> > Rage 128 to test a fix on, so it is not part of this patch.
> Do you (or Shixiong Ou) nevertheless mind sending a patch fixing this?
>=20

Not at all, it's on its way. I can only compile-test it though, as I have n=
o Rage 128.

/Stian

--=-mKkoCgyJNriXsbqy9oGX
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTK1ph9OaYoND1R57zoeAEuJe36VgUCaxnOHAAKCRDoeAEuJe36
VuGaAP43OEga7Olr6fes6zoRyNXFjNGpTY9gCTK5CSMqTroURwEAniPc6rWp2Iao
tCfB+lkbxLYtMt8cFyEf1k1e2vc9FwM=
=saoc
-----END PGP SIGNATURE-----

--=-mKkoCgyJNriXsbqy9oGX--
