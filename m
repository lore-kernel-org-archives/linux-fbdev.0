Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411721;
	b=gSF5Ri2FShXI0xOc33KlzUYK4qEpyVwFbWEetUf+9U8EbutEm16Cd3oZeJCswf+/GaJG
	 CtLpG4OpmnG+5yXjt6kcnZab5hd0GatIf/7Pt9//CGXmpwyskjTJzcfxjLxl9zYJAL3Mn
	 5TVqm6J7seIESpvlQwNdOQr3yRVNuGKd8rLOosktzyTxcptz1Rh4F+I5V4rLF55HhAZW3
	 K9/60dPSRARf+zjyfWB7ZiL79hjRKLWanFbJ7RNELka8DS5SonKsZg1NsAJq/PjjK7za8
	 7GQVlOSZb0BVgiFSUZ9l4ZWYZQfrRZGHnMnSV5eEi519DTZqF5ygM6bay+BP+A1cFpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411721;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CLNKaKKaKue/OeCbEspT6DCWAxj3sdCxOu9MgSMAPAU=;
	b=bR54FXUIhHjNJwe3h8rJiZY8ACweYtzRVe95KoSEaifpUUFfoy13JpbW6YYY7Eyji9nc
	 R+q04LlLQw0esO6fYvQ6fgBEOkDzQKzr0xKy9XEgz041ReV0bzniujPqILq32T7QxGEH1
	 7NufjWkhuIn97GBBKxKMAe1S7lNnjxHG3tzd5ugVi2ArtyJ+Ob8RmlSOk2Ov+Ib5P+RFZ
	 QNEwnjSGo5S/ltbs0ufRuRdN4KmwWh0lJhqhamEdsIE5lxArlK/eb6pus4SsZrjMsPHi0
	 j0ctsdUnca0a6dqOi7aQVubHCSOVsN6Q13XF+3/12CUmxFkARcSBs0RluyGasa8HQKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWyhEkiW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC93606A31F;
	Wed, 16 Dec 2026 09:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWyhEkiW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BBE51F00936;
	Wed, 16 Dec 2026 09:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411720;
	bh=CLNKaKKaKue/OeCbEspT6DCWAxj3sdCxOu9MgSMAPAU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HWyhEkiWTSfluDjRSkiQ77HDw8dOA4BhUu6GW5gbs5qyXHY0ZY0s59BWfoSrE8ZSs
	 QcSRNWsE5dvK8Ihz5p8bWk4RI3Mj86RibgSWlX0vkP34ABbrXcdkbpIexCSp9nAjf5
	 wD5UVHuulRGo60tInqdqlY92d/9LYDolGWSC0tLf7OBQ05dHnRvesDjdjPiwATPz56
	 mzj20wYWi1bi2/gdrCrzIpYlspgYOYt8BcAEnwMvWXW02vJ0o6rmhU4GmSWUVXe/Wa
	 9kRQHJ1nBfyTXgUR0jBNwllbx/wR/ZQgyqkGLylHds5iib1qg9+THBToGeEWLpreev
	 xxi9cOaGdDrWA==
Date: Wed, 16 Dec 2026 10:01:56 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Sam Ravnborg <sam@ravnborg.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, kernel@collabora.com, 
	linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 04/25] drm/display: hdmi-state-helper: Reject
 connectors lacking HDMI funcs
Message-ID: <ayJS-IbSPrGdVwPP@houat>
References: <20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com>
 <20261202-drm-conn-hdmi-cleanup-v2-4-ba7d32550ea4@collabora.com>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
	protocol="application/pgp-signature"; boundary="qaxqgihlag2lj2im"
Content-Disposition: inline
In-Reply-To: <20261202-drm-conn-hdmi-cleanup-v2-4-ba7d32550ea4@collabora.com>


--qaxqgihlag2lj2im
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 04/25] drm/display: hdmi-state-helper: Reject
 connectors lacking HDMI funcs
MIME-Version: 1.0

Hi,

On Wed, Dec 02, 2026 at 04:19:58AM +0200, Cristian Ciocaltea wrote:
> Connectors not initialized via drmm_connector_hdmi_init() may still end
> up in drm_atomic_helper_connector_hdmi_check(), e.g. when a driver
> reuses parts of the HDMI state helpers.  Such connectors used to fail
> gracefully: with max_bpc and supported_formats both zero,
> hdmi_compute_config() found no usable format/bpc combination and
> returned -EINVAL before hdmi_generate_infoframes() dereferenced
> hdmi.funcs.
>=20
> Upcoming changes replace the max_bpc and supported_formats fields with
> drm_connector_hdmi_funcs counterparts, which would cause a NULL pointer
> dereference in hdmi_compute_config() for such connectors.  Preserve the
> existing behaviour by returning -EINVAL early when hdmi.funcs is not
> set, along with a debug message, instead of running the format/bpc
> computation only to have it fail with misleading messages.
>=20
> While at it, fix an indentation issue in a later drm_dbg_kms() call.
>=20
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

I'm really not sure why we care. All connectors should be allocated
through drmm_connector_hdmi_init(), and if people want to use
drm_atomic_helper_connector_hdmi_check() without it, then the least they
can do is to set the funcs pointer. It just cannot make any sense
without it.

So I'm not sure why we should have funcs pointer check everywhere,
especially as deep as hdmi_compute_config is. If the only reason is to
make sashiko happy, then let's ignore it.

Maxime

--qaxqgihlag2lj2im
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCayJThAAKCRAnX84Zoj2+
dpZ/AYDOpQ51yWSz3e2ZlWId5lmkmv5ooQYxeqkSBvDlHafdeWfnQDW7IWAmGjpO
CFMW9bYBfRbYsQBegBeR0Ee+LSr9sq7t9DJ0UdRJSjvkNhLUb9dsyQxDJds8IkMh
bnt1VvHncg==
=l2YO
-----END PGP SIGNATURE-----

--qaxqgihlag2lj2im--
