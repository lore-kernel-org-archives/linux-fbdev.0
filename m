Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592185;
	b=xzBWa5GLifVW1hFUd6RARrd52EXMBrD2XXIu3pCWH0XEV6+rYzSjg8jh4qgs9LTGxfF2
	 +slLz8oEhL7geo+BYPc0WL3mRTx7XYEKwsxnRDi8bl8bgGdnOHH+6m5iJ+VGxM9MaLtV5
	 kkzegNsz66uYQfiXK3mXe5CwMBANQ/vQ16Wnfl3GvzCOwT3TbQjH6rMPYqPvFt51yjWkh
	 oRHsJe0kjaFgD8Rjp29H7yNHIOMvczghM+WhIhOVY/+sX33z8tXC2jl8Bp3VNBefKMgVS
	 NZADrzu8LjwE4JjfhE2lj4LaMfffbouOIZpQEy+nyL+TYTEB/Vh8ugyxd6cJNYYfZ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592185;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=fIBLTxmylwp0fGIwc2pOmiePiBUBvmFin0c4roBm7zo=;
	b=cvcyXuH+N6wflaLM61XdHl2IATE77V5rLfDXv3X5YPw54V0nTtu3oMYNn67TX9xDUdlS
	 1qNap8XUWjz2mVl3YvyTmSei/SYmaujdVZcmk+Ej5UQbJOt47VSECvhlW0DBt79khX8Mb
	 HbK3xTIhi/svZGCpMh7GlC6sIWMRp0cL5Vs0vVQDim52K4DlDMH1737xnemj74L/Z26zC
	 e6GccvlYph3u0WR90DT3yuuRMNFSp1Wxn/zu1bskyOL6EzD/aqHIsrE89H1h+tl5yuniA
	 rXKsVeNuy/CCiDaq76WwOhvyKYbFiSsZlBb8lwZTlhICF6iDCKO3kRQpt053iartTUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkcAM5Br;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC33606A32D;
	Fri, 18 Dec 2026 11:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkcAM5Br
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B74371F000DE;
	Fri, 18 Dec 2026 11:09:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797592184;
	bh=fIBLTxmylwp0fGIwc2pOmiePiBUBvmFin0c4roBm7zo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nkcAM5BrSOTaU4GOQaMbFRQJqg2qsx9TXyjcBD5t9/wyVAH06CwxD41QlxQpZE4Fj
	 ii9ggv8wT2Q1QidBfyJC6gbyQGNdLgqiArdV2V7U/LKG22aHufC/QVnE6eVwaayZlw
	 AvE7K/NpkEJUt0C1mL2Vleq5iT9oElxrwt8EZCCA5xASoUz7pVFKEBExAZ8Qk0VSWd
	 GA2ZawZtI7083kvSQXTu6juIOVJmyWw2jzyaaXUPsIhop86Cb/IGz5L/mWgTIjoiG5
	 zNTIf6tNHNcPKFvULuKvKkxGaeV3jX/3lErt7TnfFcFHREw8QcUczpfL/ptdJ+5KbL
	 UJ4yk7EPAK25w==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 1A92938FFE44; Fri, 18 Dec 2026 11:09:37 +0000 (GMT)
Date: Fri, 18 Dec 2026 11:09:37 +0000
From: Mark Brown <broonie@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
	Kiran Gunda <quic_kgunda@quicinc.com>,
	Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
	Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit
 restarts to ten per second
Message-ID: <2a55da83-360d-4bc3-9ab1-69c17b5d7b98@sirena.org.uk>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
 <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
 <aySi-B5VE4TuSU1M@umbar.lan>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="cECjTTnIss1VBmeg"
Content-Disposition: inline
In-Reply-To: <aySi-B5VE4TuSU1M@umbar.lan>
X-Cookie: Phasers locked on target, Captain.


--cECjTTnIss1VBmeg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 18, 2026 at 05:05:28AM +0200, Dmitry Baryshkov wrote:
> On Fri, Dec 18, 2026 at 05:03:53AM +0200, Dmitry Baryshkov wrote:

> > Sorry for the confusion. The LCDB is used by this panel and it was a
> > part of the series. You merged the version from v2, but later I checked
> > the Sashiko comment and implemented the fix. I have been testing it with
> > this panel, so for me it was easier to post it as a part of the series.
> > If you prefer, I can send it separately.

> And FWIW note that Sashiko has flagged an issue in the fixup, so I'd
> need to send another iteration.

If you're going to post a new version anyway please post it
independently.

--cECjTTnIss1VBmeg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCayUUcAAKCRAv73Ows9A4
icQpAP0YzQQvTZdUItC07oWsHNDzH5lqTCURXmFtGZWVOsCdZAEA7gxqYOkUeX6Y
Mthi0urD+6zFAge3IigHm5Rb+75T3Qw=
=cgui
-----END PGP SIGNATURE-----

--cECjTTnIss1VBmeg--
