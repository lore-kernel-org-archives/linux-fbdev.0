Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139175;
	b=w0gq2JQpqf2VK1Ex7j3Y31+0K5xImwI9KAg9+4/VLtoatWacl4+99DdlnFW2rf0GTOLL
	 rxBToGXtVVMvw+CgHu6Dcc+t0gtJSQNsB0IA0qRVlgozh3n0q/h3Un4yPTWxYgH0hOuzL
	 q9kf9TD7PXDxcid6HzMsPCkbmzuoFx/OL8I1sQ+o9f3ckKnyEFV4uAGqIGdEabVQ/huYs
	 /a3Gstosg8YxXYDf9i+fDX/MN3K5lcXi2bJ2hAFYEuj4RVTFm0WZDGn81ocmKxqT79r04
	 77Oz2XSbRMWaU5QolMMlJL1smQYH/KzDFlpfZ/EHCIY/lJnoLXsAWGztpffl0RGMczQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139175;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 Date:Message-ID:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G2lRPGir/7zo/5C4cJ1rySpB9W+KLvSOaKdXB3qQHRI=;
	b=GWtXL1fY98tpDbUfMmxkOHPH0JQ3xfLMbuvafnfYGgJo/sC0ItT26Gr/7IgiGOh2v8/3
	 BYKPFGINIDfepoWCNu8H7pXs/3ul3h/m1gqxefGI/j6/6wOBdnUHigsxydeIymKoXmGVs
	 f9exbrEVCQnJdY6BFqzhvdfH/xz4B/gSZ2fW16op0CKKmCpU75sHM6+p0tD9vIpheAQcH
	 5RhwXrX3Yr3raafvOAoSS4wowD3WqSP8bpFfl6LxGiDGy1xp2TZK6+tDi+UXVZ7k0GP5D
	 DzAI0HIN2JUfjv6SSCMJFsdHolvYAUOi1UPTlzdSWU9HZVZXMZfARk1yWXKB74yB4Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=JeeRI1xB;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E3E606A31A;
	Thu, 24 Dec 2026 19:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E3E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=JeeRI1xB
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xgo8f-0005Z2-IF; Thu, 24 Dec 2026 14:06:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
	From; bh=G2lRPGir/7zo/5C4cJ1rySpB9W+KLvSOaKdXB3qQHRI=; b=JeeRI1xBAI3fE83DXM4i
	MXMjWdCOwb0wNfkOmqui8+8SPL8hqHtSdFSJeJoC+cyKT3jy/o+y5pn7uJ7Vtwg4yyIf31n3ZaFKj
	otpmrvZvNk+wP4eXM4wAnQyoGRM9DQ6G7zh9ihC5ZJzEnvwb5SV00iF7bbNXT5vrIU7GI0xptRYpW
	LAKmuAdnztsV6XMVQSxeVrdKFr+6dooDJWhPyaRm7JOUI8BIykp/sqXPJcWEel34zFybRwyH+sSCT
	w/CVtSxBwG/L6tzaC8BfX4K36klIA4l4hZbOvTDito1kHmVpKuHLu8DqUjpNJk0KBSHuxviDnRfMm
	O51pudo82tJaSg==;
From: Anush V <j@gnu.org>
To: John Mehawej <john.mehawej@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,  Maxime Ripard
 <mripard@kernel.org>,  Thomas Zimmermann <tzimmermann@suse.de>,  Helge
 Deller <deller@gmx.de>,  David Airlie <airlied@gmail.com>,  Simona Vetter
 <simona@ffwll.ch>,  Rob Clark <robin.clark@oss.qualcomm.com>,  Scott Wells
 <gscottwells@protonmail.com>,  dri-devel@lists.freedesktop.org,
  linux-fbdev@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/3] drm/fb-helper: Keep blanked outputs off across
 restores and pans
In-Reply-To: <CAEdMny6Uonw-scd-vHecywKqhJYrD2tp4T9PerxumzyE7PtWcw@mail.gmail.com>
Date: Fri, 25 Dec 2026 00:28:42 +0530
Message-ID: <87cxqqbj4t.fsf@gnu.org>
References: <CAEdMny6Uonw-scd-vHecywKqhJYrD2tp4T9PerxumzyE7PtWcw@mail.gmail.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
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
Content-Transfer-Encoding: quoted-printable

> From: John Mehawej <john.mehawej@gmail.com>
> Date: Mon, 21 Dec 2026 11:29:23 -0600
>
> I tested the v4 version of this series, backported to 6.18, on real
> hardware.
[...]
> I have not tested the v5 split itself, including the
> fbcon blank-state patch and the oops_in_progress check.

Thank you for testing on i915. Patch 2 preserves the last close
behavior you tested. I=E2=80=99ll carry your Tested-by there and note in the
cover letter that you tested v4 on 6.18.68.

> One request: please consider Cc: stable.

I=E2=80=99ll tag all three patches for stable. Patch 2 needs patch 1, and
patch 3 needs patch 2. A backport to 6.18 needs adjustments beyond
the file moves.

Regards,
Anush Veeranala
