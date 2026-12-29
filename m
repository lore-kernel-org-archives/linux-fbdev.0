Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798542695;
	b=FyOSdQ0rw9y+WL1SbHgj8AWsv+ftf1J4ZZWzetsP9PtdrBmzlhSzS/W80Yg+fTczLq3b
	 8de1JNr8U8LPdVjXg43gQogwZs+1acnCbwJYyG19Yxvf+CRpvGQXaoqU5AkbY9I26gzIA
	 t8t5nm3lFzZzAc6kYHvkjkH5LHmarXfi7238WF6NFp1+gImVMn92lHoyM1p18R8ZZ++MV
	 khtjScbME9OnCUuLGzgifdwJLM267XHjfJmjuH0RkL5meYpke8X1DkL7OCgAMBF0guBj8
	 ZC02d8BMo6emMi9WlxTdhpSZxGgdW2OtVDa/zDDCBWU5rgsIFWkoLHmlutZpWS8z4cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hsWQiwTAnc+aMtES17Buw048zd18uvX8QiqSNjNyyAU=;
	b=IJBXj1WhsHmcseDU6GbJfwjK4AegNc5/WGZn0r3OmUv3cn6pvPZ71bI+4BKmkuLlLatA
	 hC6h4ytpd4o5lnB6s4deHLKR3f6lDsgoxPKB7lBH52qfzEUW1pVZ7wdAjqLQm1Ll4WJAc
	 7s310aWzuP/BDWDvVPRqHLmO6+bjFrtwQNMWXPJCkDwZuYZLiKNMSlbw9901D60ZEnBWc
	 RaPaMgQQIHJp6Si51/VIE0unn4xBV8VVM3sKP1ZKWCYhslm7iN1TA2SEg/9C4ooku9qRN
	 SaqCKuf7SSau2HIHrebhiNWIYmESfz2jyV+Ssuo+UoIIfRB2ZZvPVAh/+MnrOaQKIkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKhy57xP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52A1606A31F
	for <linux-fbdev@vger.kernel.org>; Tue, 29 Dec 2026 11:11:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D52A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKhy57xP
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c5a49171e3so4448945e87.3
        for <linux-fbdev@vger.kernel.org>; Tue, 29 Dec 2026 03:11:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798542693; cv=none;
        d=google.com; s=arc-20260327;
        b=QfyU3o1oOlhItd4zoSSuJfCEv/xC6q4Jq4k3lkMBNS9ocBqIPPxmFQlZ8AoI1gmGI6
         G1WU1IQJXgNbmWqZl6X7rFw7IMtI3275kSmMztOdrJ4ZsyLsMq8ihUq2ZCvzDKb8ZbWh
         s9ndlK/poA0y8BfnSs2dnql8oF9OvgtJEfsnP2UdxTAA3DXWExHg5ER9X2HxqsgeiF4a
         8eQg65SPr4XSmD36ZT33DdbFIKqY9aZwzfJLnUiLuDMHpg51mN2MjaS47zuiqkKyWY+D
         WTLmJTMZvZjsEdMTtD0sS6+2+xPbRvhn06pDwCxoiUxQyhWoko68XihRubVVUa6TPLet
         EM/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hsWQiwTAnc+aMtES17Buw048zd18uvX8QiqSNjNyyAU=;
        fh=bN3WpkZ/g2MAUXs/mL1F5Gm/4ANNhth4QsEoIY8QUg0=;
        b=hqy30/i9i6Yomlx/oSaL2EhHcjFx1/WbRZVqTnX3gr3rVkaEFlHMlyYCG/jfOwKObM
         g6+x0OLwZdoh7FreohlKxHahaij3lVyq7nfjVQlKU64iOlAJupluNokfQWwODEDYrwOh
         8t53G4i3/fRIUQSQWKCWzsmHckWTan/s/YCU2nghx2y9ziravf2AfGeMY/xeMohjeWiN
         CPSkulrC2EjmVzIkI8u5HIYvSAv/mRj9XBB/bwA6USY3c9wrFv1nccAs1aqJJHXDj2Cg
         /FOZGhyh4t0HqT199UQm3qSCYNR0hIPpaol7e2vvsmlM1bP8qRHKQkbp66nX1IIOQjZw
         DAUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798542693; x=1799147493; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hsWQiwTAnc+aMtES17Buw048zd18uvX8QiqSNjNyyAU=;
        b=gKhy57xPtBMS2v2W/wAbHRzavlYObLjM8ijU1j6mAi2/aBCq8CxPw0Sb5/apt/gmz0
         P2VMcicavqpIbjXRFV8W6mBl7tbIS9wQ06lB48euoi8qQL/sfJr+NkRY1LnVd7k/uHas
         wHQDG6x1EBsSaWDiodOvHTXQGq+8VDB1eLn5P0+2gjxFVKbYcHKd4CNOoLrFAscaKqtp
         dTNMgMyooY2vhVJRsmpsxQcyMowtBZ/xUf2VCX3ZYe4ZR+lZIebpY1VbNvfHnVBcqRgB
         5U1sz8IChpbC1sYA0JdMEqjyDnOpoirF2u69ldG61R0NBL3qh0F7qsMlqMAvOBh7VpKE
         AnqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798542693; x=1799147493;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hsWQiwTAnc+aMtES17Buw048zd18uvX8QiqSNjNyyAU=;
        b=lKYrOjouUHIMif+TFnZXqIzoF4QGlHgHzx+ByRt4BMNMweUC0HkLY8SILOnepg/+YU
         Uhem58GvDqddAn38o2v/QgHe54vTlP9BrMM+QQbdLDgjaQJS6ZWro50opc9l4eKlkKga
         EzxnPanhH7+QPabe5YpneGVQAU1+O7sXVeHiBV3N7UVGIQjszoA5bwXC6GpCGB4grqGy
         E0dcAwayOMLKOQyQjLxLM3/yAlvnguqx52AASYdHdqw/YlL05AkVF87M1iUnZhalo36a
         b5Pb/Mf84spuK35xHcsmfMo592PYEs2HBvR392JCD+1QU3Bw/6PMDTcBe0atRrm4AUi1
         Swhg==
X-Forwarded-Encrypted: i=1; AL+hErHVMIs32nDIB+J+kt+fYuncNsV7/ZsNcAqTUZ4siCJzIbTMOP7VXmsDR9ci4o0KBp6Q561xiFbk9CuhlA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4i0iznxugwaFAtlZXGvczRAqtqhrtokAX5IawP92wkxs2zLug
	QG8clZDA2wl6ed2BvhGGCDOJMliKkuKtLQcWUbSrSbQAwkrRJZXznR5Vbekzcog9XqQzboFCVgB
	EAtfdV34snXvwMtmi4bAO17Y93OrvtCs=
X-Gm-Gg: AZFdTZdVITyCSD+LqjNG2DH6teKpDBxkSj56mWZB2fIDT/WYtbGkauzqLC//NHWewvb
	Yb9LG0mxuy6MiodzgUJEqCSIQ79XpOZYka2FdKFRr0/Azfyh/5jhUEb5SPR3JCdy0vZkVi6K6nJ
	/044V5CMptu0rYudcgkcmmHBEHhKlhqCBUO2XpMr/74lCELBwlJZRtqsxc+WRuCxcIOZ209et9x
	v+9uu10QuOGgwKTYqvYzrWP5P6xBDN4iN8YXpLcgXXRByvzxBWCLBiNih4aNMNCrnFle3ydn5oo
	SGNWnGxuKVDVVclg1GOImZQ4CEZgiMZ5RfbRtfmLXlzWbP2FpeM8IRWHk9Zobt4061stLSl6oao
	lBK+1U49rmGzDGFIbCc+jNuXb2KqNvyv49uWNYH1rxMQwUDs1DBjpjCQr/8rYHGECqcWA9lYuYT
	VoKMZAYwA5FuVr2fJyZSrs6qciopyqNQoU2MFo0H4OKMH/FslzW76beWD1dIGZRxk9SasZrwltM
	WawoAcHc5/qy2dsYX6laIc=
X-Received: by 2002:a05:6512:2356:b0:5c5:c370:a456 with SMTP id
 2adb3069b0e04-5c5c370a4e8mr4367093e87.46.1798542692659; Tue, 29 Dec 2026
 03:11:32 -0800 (PST)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229-staging-fbtft-init-sentinel-v1-1-eecafa1a58ab@gmail.com> <2026122914-styling-yelp-798d@gregkh>
In-Reply-To: <2026122914-styling-yelp-798d@gregkh>
From: Yash Dodia <yashdodia.work@gmail.com>
Date: Tue, 29 Dec 2026 16:41:21 +0530
X-Gm-Features: Aa3M54oWM1vQaH_IaDkuXWGlf08P4C8MDY5Mv7RKLsOE225pljRPIJKw3AlotWA
Message-ID: <CAMB3tSn5J_7PAS+59S6aJiyb_Tt3FJ9ik4oNGFdTuAT6kGJxTg@mail.gmail.com>
Subject: Re: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
To: Greg KH <gregkh@linuxfoundation.org>
Cc: andy@kernel.org, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"

Hi Andy and Greg,

Thanks for review. I found this while reading the code, there was no
hardware failure. I rechecked the loop. The extra value is read into
val, but it is not used because the loop ends on index check. So this
change is not needed. Please drop the patch. Sorry for the noise.

Thanks,
Yash
