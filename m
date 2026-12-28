Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479091;
	b=BC9iTisvcFFigHB5y5SAcW7iYTSvy6NJhL4+BCPhX18f13sn5w2irbVYZCxRzKrfEd0q
	 gpY9x52h487b/kseISRxYomu8vtQ6SUm3/EtPpSMVoOtXBLdWaORLdppuRgfzn9LRLrZH
	 oV4s8/w16TQM4A3/nx3mgjJNfCq7y23fYHb1spFRm+CTyOBRZdQAVQXGzQ+NsLc4jfnYX
	 T7itRSLBg8k/fFlEVrKphtiYBcZdDbLSN0YoT6QAKp+z33RuklkhlcBkmaNRcCer1tPHU
	 lb98BKSzdMdkVbao1YkcBh6pKh5ekY9Ilq43H7DDXU9lLTAXRT5yfNizfEmp3udmyDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T8MNmiTBMiS/TyFB2+OAAYB/nd4JFj9hp92f/8CxuHk=;
	b=S2E7Mgrrtsv4m8pF1MgM+KujX7gpOiXZcG8TPKyrJur/Ng0AlyHBM/3u4gL/ATLQ0NFI
	 SqZnaNhisQZmCOFjZgx4tfj595UUgG3ES05SDSSDGPiX8SBVX0cgcP3rWxPIVWsqkYGZw
	 qkpKUy2ZFgXOVfQ+I4yqkrmb3iny26OR5vzXF71ThIYsxGNsA7DsjsqBE1WJpREdyyB/v
	 uuGwPLMtm065b/au/ZVtH8UlEwa8xRwUpBPhdWb9HqKGT4LFf0aVtALSDKuBU+PEHuQ90
	 D+EpfUFkf1fqUA944bzn65Flu1a8NP1vE/A3YEXJFRux9cHk4ZiMGw3wAdGn/NB+G2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJyZQjwS;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770FC606A685
	for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 17:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 770FC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJyZQjwS
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff4679153so4675860f8f.2
        for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 09:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479090; x=1799083890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T8MNmiTBMiS/TyFB2+OAAYB/nd4JFj9hp92f/8CxuHk=;
        b=AJyZQjwS2n8x0DWFi0EqKjdBlV7CiImjTfFYF8cUMD1WHuPSJe0uYbPTkw9RbtAjkV
         Rs1iR2lefQtTJ6hX6UpXQQgdTNJGKkou6syqMs7zIWBWXh3ezIQgYzADz8zioE1mklIn
         QMtd7t9N8Yyh+AbWftLTSG8To9DiCBZUcD+bZqhoV70oZURsCefa+Pp/e8rjvIYMR0h/
         IMocoWZqrlqmRYlJNWS1ZssrJRjer0f7YypZboDxDW3e2kgeX0N1Yue+BY3M8u6tJzaN
         iYktoal864KmeKzuSBVqatZBbEDKYpoK1mUX8vi7Psdrg0i3Lw/Yu1eabnkjDoVLkWEa
         6XXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479090; x=1799083890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T8MNmiTBMiS/TyFB2+OAAYB/nd4JFj9hp92f/8CxuHk=;
        b=lqGVZtaZco3bMrI5gwBFhYjtWlE2oYlcyznFDYGUmR0YBIm48bWV/cqXNbsy/naJKA
         r4SpR/OsOHmX2tAwDVJbJWpcBtx0EAyENESZk2W4n/DjLSceK/jEdNWHTacmRO8ZJkZU
         KK8y4IY0IA/DytlpzoCP3+QMndAYwb4nWrbrX8MgsTUuazebOfXgvBH8VeshG/rzfEEM
         gDDGFosJ5AnqLSyz38SD4BgP7fNOI4Upm8UfLIfl86Vyiht5N9sJoeBnPXn98M4WJPGM
         5Zz0XE2BdzGriU0NbO+zrQJkw2eXLkxD/tGSIRnPvD/TFTokWXlFu1EkzdbvOFsn1E4x
         quUA==
X-Forwarded-Encrypted: i=1; AL+hErG+ywCYFLsjifIlwdHhcQKayuwVuXwA5mp6U5uDZoygwEut12G9i5v2y536qOQt4t7py/L3XjMLVWHAcg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFLVe9BXjwMgXpQ3wVO77rQGM9/p/4P9hFfCR5vA5f7tKMq+1hb
	kitaCroEZGxQso0MRBrYmFzgf9H2F2VMbaNv/twEXOJOWC1zxiqV/C0L
X-Gm-Gg: AZFdTZfrPEVPAlIiYgAzrEP7/Y/kxwI0U0+fGV+E+uD53oOC8uXAJrOek7ZV4qzOyXw
	WK92hv4wEMfH7UmGZwbFPQd0AZ5f4ydwxJK8dc+sM0f1cQD8Hy48x2yW9AnjHq3jlla46KmLDv3
	EEokXjxLFwg8mE2iEiDcNuYPRwTPfXv36l0yj6Gqr4afTt3LAZcjV5L1UPJeW3gbmHvFOpeCuxW
	DIhjIjg1PxcqDM0Cj6yB9BL14kS09a+tX4qnXQQmi89fEugVyCVaKXs65zwqXJvHxasJ/RTjsjV
	XPF4ScgayR7PCmoy+XJ0gka9yp6NP9cKEdYuanYRPMad/+SbIRcJZ3y0rI4Hl3+KQ0+1PPWzrBD
	qjUQ/24blgjbKEi1CUIxs0sHHkkBeLPZIbXXnhw6xx+xTvmwcnZ08IEHRqQAa2idfP27vsrunDC
	BZ5R/vUr4iAt+EX2JlU39vOuANf11OTRzjU4Bw7QFESVZgynNwe+hAUmoJz08CEUsZMNvE0nlSt
	K7D+wyFRBeHM4uXU9VdMQksiiV19IiyVcaiKc3Arqlvnaa696mnVy8ualtr+4yrmKKY3aagKdNJ
	k34hPkGohKXlLqhkUrf21ymND36egZE60gT4Agjh4yAFk5sohkIVzgKbK2sdWoiu8uqyDJJVFQJ
	702h96fcwP/cOrEa+PE2LDLFZA3EL/xOt8H8FuesntDSzSIkMC3IJglzqIDMAaD8TpoTb/wXf59
	0Q2BQO7z1FsSWnryZznwlzpBi6
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr19643931f8f.57.1798479089598;
        Mon, 28 Dec 2026 09:31:29 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm59282957f8f.58.2026.12.28.09.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:31:29 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: krzk@kernel.org
Cc: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com,
	pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/6] dt-bindings: leds: backlight: aw99706: Use standard led-max-microamp
Date: Mon, 28 Dec 2026 18:31:25 +0100
Message-ID: <20261228173125.55896-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209-stalwart-flashy-rottweiler-11be2c@quoll>
References: <20261209-stalwart-flashy-rottweiler-11be2c@quoll>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 10:30:07AM +0100, Krzysztof Kozlowski wrote:
> On Sat, Dec 05, 2026 at 01:51:13AM +0100, Luka Panio wrote:
>> Replace awinic,iled-max-microamp with generic led-max-microamp.
>> awinic,iled-max-microamp is kep as deprecated for existing device trees.
>
> typo: kept
>
> Also, please explain why, e.g. you unify it with other bindings or
> future bindings.

Will fix both in v3. The reason is the one you gave on v1: the vendor
property duplicates the standard led-max-microamp from leds/common.yaml.

Thanks,
Luka
