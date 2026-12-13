Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797191194;
	b=PsUvo3OalnFiMNy3+sbVIjCSvPBsxOrWdwuqCLnSfiSp64JBjoypx5RBATl8LfzFLrMp
	 HGyngFs0GnVclXl+LzkF46uFlbUPZgoerEeDVHbEicxPWWHJR3CA/oGybg/aTXgkKlUXU
	 XI1EzIujq28PQFLdR6/S+dB3RNLS74VCxmL6Gr/8Ak96pWgEjuuwu1X+OEg3jG4Iq2lTL
	 0Ott5BeYfd0To93hFa4TsY1JLnInDKe6PSm5K8T8GZbRRhPlytLK0o9s6ZLwLnG6Gq7nX
	 5+xe+v2ve5U6zT3A2Ln/RLdb+r/358Up6HAHbEQAr4LuIpYb8hmBuKQ+JZh14d9ufWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=P1nCl9DFxeeEdWKcRmInYbmDE6OAmH33Jxp1+QgmpNw=;
	b=Y3me0tBrklr/37LEObrfIywtiCpLnVFGtnbemAjoUGhc24qd25l3eeBbsYp8FXIdCl9H
	 Up5+w6s7D0tSChFZBxgQXtN3tSqxQLoj8UAXv2JLgqdiPVkX4TIwrKarBN9vQDiroWGxK
	 5DBlSHyNu7h4N3EZEB/w6W1CuIeq31QFa+vkGnY4as2BwhykDkC1U1TncVDQWF+mvquIY
	 2b6qVocASzx9g5vJ+AjGZWG/MUF0JZ/+Jmg2lcf/wAjyq1Ah6WONuAn520rXgdJ3Z1DBn
	 woFPE1Lb8OaPoegwH9Hp+1R4SiB6Zv4UmW44JItA0EG8LSdgSJ0Mhrq1rmnwqI7NcQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1D9k91M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D00606A31D
	for <linux-fbdev@vger.kernel.org>; Sun, 13 Dec 2026 19:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03D00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1D9k91M
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71ae5389c00so1808086eaf.2
        for <linux-fbdev@vger.kernel.org>; Sun, 13 Dec 2026 11:46:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797191193; cv=none;
        d=google.com; s=arc-20260327;
        b=G2zwVPSc3QMDEoTs6IT6QwlHuf0iw8Idvx/qZ/rdCrxWHv2MCsecrSq+VgfGdFrY8c
         FVEAWWny6SesOXzgBr3DExf5EP/C88cvkOPp5rEGHYyZw5gbqGc5+Ur/mLSUXSXXFQrR
         rk0uxXe+6ojGgDA9aZlpNWEd3ajHctoOpDGOs/YFbBAQaNgBhUGv/yopS02xgxP06R5t
         kq4ZrL22TgV1PgmNoOdDOK3qTK57pDxE05WWTvSyzrRAuYklTsjXK73oZKyp7ymJHBGS
         Bgjj2eOmliYx341p2aOO1xC0PqgXicKBEs+dZe1pe3fAjo03AooV5EXd5G7uCnhB/fKo
         kuIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=P1nCl9DFxeeEdWKcRmInYbmDE6OAmH33Jxp1+QgmpNw=;
        fh=tvzwMp/4PMs/A6tWe4l+7C2x5qekWy9W0RtcQ1+A8Kc=;
        b=OtKI7jwqoSOf+vPanIqd7KyFKCiEx1cuGB/FG5KPSIwUlbx3HBohmPdpe/zUIZ/wlp
         p11ye92MFXsl+C6siyA81Y5m4hBzWHKIhjFpbsu2vfmVfiJ5rdEWjkHKjl1zrlpzWPXj
         hpq3ddN+Ncuovm8f4z4qmuYXfeelEhKgqFQohdwGDyuYH545e+snvlG3DKuinC/6IPX8
         6QaRTPJ7jTOy7I8wmLUK62gYcwLJOllzwMZNamVfPljnzGjLDRlaYhNsvsi/4zuZ1cwi
         z24mzx3avnwt4Q5nZ5CjslS/HoNYcHP4pT75F9XEn097HsrOcbvIasZ7EMxUr/FGx8LF
         fyrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797191193; x=1797795993; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P1nCl9DFxeeEdWKcRmInYbmDE6OAmH33Jxp1+QgmpNw=;
        b=a1D9k91Mg+AJwQxKGRoiuAdgn3kFypBNNRzn1lNp6AX7YIB8rSO/F1fvLX3dYRSV/q
         nKhCL0rUQlMHZfiJr0ix1qadWeUiDshx56qSuST8PtEGOGucawzA4cj1TIZVV5GI71NX
         UNOV2QW7XfxuUnK0ZWKXesULMBDg+hSQQ50c+0bXgRDNZAcA5s6+JHzqcn52KDqhlwJ9
         xT/B9lL0BatPRFQ4dlmToknstlQADN9KXFLAe8Jykb5cO/BkDl5qxChDDQxzgGKjl9Or
         a0tkts5BWaLPei3aWBJ9/lUY0YyigFKTJxSoaQbP3ek1avpRs1qs19iDPbxkmAlDLsr2
         sFlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797191193; x=1797795993;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P1nCl9DFxeeEdWKcRmInYbmDE6OAmH33Jxp1+QgmpNw=;
        b=cgYZSCfpMdeXyQdd61OvKB1NQ4OMTzXxqReC+TCNmFkhqp1wzo/XRoPYIJ2YZ2J3R9
         Km/xGxxRln0KXLj5wDRWp7B8W1LmQnGUNxeqw8rpGXvXyATXT/d5BfFpaRhgYKqP/8E0
         VeZIQxbDygMuhowK4OZbU7n2a7ixPhhSD51m6zqUS4GOpQas1ddkQzlCiR/B0jDXJY2n
         W4U08z1J+t+JOzbA8bn3DPrNrLpfUxUaPqWaJXewdqladwbcULFM7c1UL+INeUQzXtxB
         YYOOkSh5vF3Yzo4AOemasDOS6X+u3DZDBNO+bdJ7UkvYBJND3WX3LVfBAlFQuuIlw5TR
         AbgA==
X-Forwarded-Encrypted: i=1; AL+hErE5rtdWUCiye4ys8iEHhHFDm5MS5KphrZGSLjmWLcUVkwB1VmN8vIyD59Ysm0Sdm0Z11GTBnVqhmofk2w==@vger.kernel.org
X-Gm-Message-State: APuU4Z//s7I4YgMRpZiIp59qtIZ1e4EyyYJ4uj0G7qQaUsg5zW5I8SBQ
	9Blsok07BDHNZMUpLt6LP9OzUpb2bmSD3NaZdCx7KxWjAKBkmYdTE4fCEJ0K5s4T9VKa0wnTgQT
	voDTbFWMzCWKWmXT2BvDJxFsfwW5OOlc=
X-Gm-Gg: AZFdTZcQbOkXjANODg7XW1plmumovuAbQFfG9DCHR6EerODgH5le82xqDCqEKETwOjq
	CRCJ3+IxisJ4D93VDCPVokP0RjK1JLysSgdOALQuqgajU25H9qig55Jg0LO2E4PUYJzvUokEEIT
	F8Tc7HDhklkJF6qVgSDUkyVGEX8S5ybjFmSlvTfalIRBwpq181HAZH29t7FlSw75FGW/I2TVLxl
	eHAXV1bQF66wgjBwTZnzLZMjQLK5LfID+iTpCFY/quwI/kKN4SCEN+rRMbq7Flc96jZEJPfIQ5Y
	dyPWo2JRoOgrCI2yucxgvHnHHb+lFBiIA8WPrZSjREWQLX0hY9JKT8twtz5Za794auu6BrHpuHu
	yIEGbrh3Uu++mRzyfnYzt/10gDwdPqCZWEr4eJg==
X-Received: by 2002:a05:6820:998:b0:709:529a:478f with SMTP id
 006d021491bc7-71c623cefe7mr4346237eaf.60.1797191193007; Sun, 13 Dec 2026
 11:46:33 -0800 (PST)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
In-Reply-To: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Mon, 14 Dec 2026 01:16:21 +0530
X-Gm-Features: Aa3M54r4EzLXRtW4VMkNxIbJPnM3NNhVoRsbECPGLSTyYbfBhLyPEQw_ohMaSZc
Message-ID: <CAGLmz9J5c+w4mmTmvrQUTT7hT+oX+w2wuTfLYkUHBnR5pVjjSg@mail.gmail.com>
Subject: Re: [PATCH] staging: fbtft: remove macro trailing semicolon
To: andy@kernel.org, gregkh@linuxfoundation.org
Cc: dennylin0707@gmail.com, cenzhang@linux.microsoft.com, 
	dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Andy and Greg,

Just a gentle follow-up on this patch.

Andy and Ellian have provided their Reviewed-by tags, and I wanted to
check whether there are any further concerns or whether this patch
could be considered for staging.

Thanks for your time!

Thanks and Regards,
Himanshu Bakshi
