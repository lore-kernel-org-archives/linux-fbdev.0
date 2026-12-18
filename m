Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563586;
	b=2UaooQvRpmhaiJlnytiLp1d7F+0TQowmm8vnjf2U+1vWdjI8lalBkgKD7tcapJcDt8yy
	 QqOPO/fchLQe6OKqdJ/skRiiSkmeb2AMaWxnQXBccsnbLaD9ClvF5UBOfnr7Z5fLXClCA
	 vUfLAaYNn2Q0LwlR6xpQ+GTY3oKB61XYUkLCO3THelQ7N6rxblpBlvS5xdw2sq1qcxoC9
	 Cu9rJY4o5AQ1Crge6T7h6+haB6McHlMr8RNZ5iS6Y94PwOuodSuUq0oZUGWt08wra+rgC
	 4quiKRLMKOUh3GYHZ1EipYXNKSVtbePWxHXMihSH4BLs/rD+WRwvbYcAOds+Hf9bicw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
	b=B9ifuYjHb8sqW+9wuE+bvcS6d6L2ggYx2wxnvcULiGST8ZngLmZ4+njHBHe6isTeCEhI
	 gSov4puxLgwUijX9IviggiJdBm6a+D34OeTBR80F3CJL0mLlgjc24G+ZxatbIeFOX9a9r
	 o//LVUVwqsRb1RvDg1hG25XCHrJviFgSUHI5RtHan/rTCcnN+cpWO3QT3m0I50ImOeqcd
	 5WhpKdwDfSAcB42dYaBiYS0EiDeN682wiumRw++U9zav4yCnqbkDf5B3J8JdawXP+0PT8
	 j45T5ONHYwI8XXbmlRL0WeaHEhcVtlWBa7VnucNKpbK6jKq2VJNnU44LqYVj39z0L0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZlzRiGt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3muagly;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBF0606A32E
	for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 03:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DBF0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZlzRiGt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3muagly
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNuHYW982908
	for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 03:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=0dRs0di3tCfETKBIb2J6cFUo
	aWB3QRhcYHtdL7z+sGs=; b=hZlzRiGtKb0RermkZu50v6kmXXFCkkEA1ZCzxyAl
	phEKXXkCAerBrZxI49bxi6DbZh+yg568O9f3AgmifA7IJgA7SUI4mX+hVYKR8m3A
	BNrfEea1eOWxsMbfwRXrhipxjoZieaf2DFZGhfIUHpa+Vxa7LMjk1AsGbmV5IF4a
	L5S3Cj84h7xT/SBOPackDcWYA2esqpj8rYwH6OPYLlG+zt3sSNB0CLWnVJ3YtwHu
	FuRfhMgUUqXvZvDSmaczlGUljAZ9wfd7WJflGsV3A2b1nqexLVBVFQAjg7uIsD3A
	jkb242unP+GU2i27NmjB3xPZRxEPadM/RLE/cmGrTJNk1Q==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7a9hk0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 03:13:04 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921161ab1a2so5772926d6.0
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 19:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797563584; x=1798168384; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
        b=S3muaglyLOjezTuDYMDQeL2hxbBFPr+b2qpKtkvT2YuZyYCwrYRCJ92grOzV/pFbIE
         XzjKhVaiCgIibAUlu7LiYMqrqS2XRxiewvgpKEZ50oXcFpaPIeeWbXNZ3/JL0PkPuO0Y
         luqFbwHO62EOPuli6cK7AZQYLdfQoPC36jBbABeSiTEfcx1Al7+6BH1CWvsmc3p/Adqc
         uevnVOnzatU56Wn+/Le3fbJlXuhqARdQZUNWJEvv7XDP04JjPKS/RR9ce1Jg3bK8LhIF
         e73HbkOVuZWs4z1wzoBoLW/ate141OrMCii9HkZGea2Qaw5vdc1fclK3Y6zcPCQiNEto
         lV8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563584; x=1798168384;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
        b=Q4MuM7C/WhQ8gx7Ph+w7gahCeBS2b0CrrO4KsKqCv7o6CZUV3e/Qf7Si/TYrbq0fmr
         J570VWkx7c3GRk4hhEboLp9RfyJMV+jQdNpoDmpcknuIawaXrisQaCUxMUJ4zrggxAMJ
         692Npvevp2sl19h0mPPMbMnkxurmhDSIMLJ4cHvPp+eUprEvquPFWGzbDPXpneNzhHJu
         kIBA3/04M4x9Ut3RvFGIBM6yUQwK+xsUD3BGp21AapPmah+IYHP/PdAPRsfFAc7wxFL3
         WxnpPiLyrHg4CtZO0ZhPaupC4sjDE1GoBgPJtH15cB2WWAK6srGfkhTgNypUhYBf/ppk
         r1ng==
X-Forwarded-Encrypted: i=1; AL+hErF1fXCTUqlvvCHm62cM19asW+Kiy8/rdXMl8L1ta5qwLfv0E4RVZMvUm8Atd9Tu/8XY/gVpPy5aydX7Gg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEz7EUkwh/YqdQsyILKZj9H9idTRAftxjkI05uIOixsZIO2MixX
	gs1PWFEsc9F9M14VNG9SDR8XDuEMYurJr9CGNV+l6VFto/hEga8y0xW6Kw9StGVB5pVjb9ySxdW
	4w5mQO8wmp/m3zZUTIUl3GsG9zASMFQt3shFSTKotn1lxrpdeha4leOv8Ho7wBIQLUw==
X-Gm-Gg: AZFdTZcHocEvW5huGg384fyMb96oLkFs6614QP1OXksXxVlTbAe2lI9sD6tXFDjpARw
	Ff7d/hkrl/2FAXYD5pph/YGAtCRwQTNvq2htYENNwF+7h7U2CXumu/+DfL2ZZoBbqYDre6VHBc1
	TWtH911bQgpm5PCLpLXUVwnOsejQBg+aLZyWl1o2bgUZ17Y6pQBWAQNYiF2Bpdd6WznCEmZF0uk
	I2YXqwUTpW34UEJr39yuIcQZAM2GD21GBXkpAET9EWNaKHtDUZEObr4cLomwbOPlA8TglOUn1Oi
	yh1+64lgYgDrDRT6VbPZKE7isoT8p16V2HVirsBOLgoKnNKw7IQfqiqXKIabwPtTkSZTOAflP67
	kJdG8qJ2E7MQt32inM9DH5Y88inPjK9iNBMpacPxN2WH55fnOFlZCrDbrJU0yUnmxdXu8CWwOr0
	fWIw17jdpnOudc4j+CiPHcakX/4+uI4EGpBPmKbFtzWe73d8edHuWLJw43T7EPXr68+0+H6yXo
X-Received: by 2002:a05:6214:76a:b0:923:d391:e113 with SMTP id 6a1803df08f44-924535db3bdmr74106956d6.26.1797563584212;
        Thu, 17 Dec 2026 19:13:04 -0800 (PST)
X-Received: by 2002:a05:6214:76a:b0:923:d391:e113 with SMTP id 6a1803df08f44-924535db3bdmr74106276d6.26.1797563583495;
        Thu, 17 Dec 2026 19:13:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54d8b541dsm1418643e87.71.2026.12.17.19.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:13:01 -0800 (PST)
Date: Fri, 18 Dec 2026 05:12:59 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit
 restarts to ten per second
Message-ID: <w6aipi2y6uyyzkzv6dpzcqxkzypzren6kjn6vnsrfwiniah6pj@zmleuauhcgjx>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aySi-B5VE4TuSU1M@umbar.lan>
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24a4c0 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=WaJMy8BZJBJIDuFmuO0A:9
 a=CjuIK1q_8ugA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMiBTYWx0ZWRfX1wR0ZCnR1aBj
 mrPov6wKE6rCIz76JjKpv19/IYiZBU1pSxMclfox5kSi3At2P8vYAycFADi4HkahCQqSi+O2EON
 u8qxJjDeuTFYxrUcJuNsU6EJB5rH0dw=
X-Proofpoint-GUID: fuQ6YaX_wHy3deM_IRo09LErwHb6dquC
X-Proofpoint-ORIG-GUID: fuQ6YaX_wHy3deM_IRo09LErwHb6dquC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMiBTYWx0ZWRfX4Rfgu0aZUEdj
 dMObLr3PPEM8+giZ2OAA9cl0fORFauXb889hWoYpbiHMsCycuA+aD4/KGfYYiBQOaAIK69yypGw
 ZoUTSFwOpEMpCBPyRaJBiw+xeeyYR6GPT/TttFH37H0j3N1vM15ZHPr5+S+hsKzqXJIXwKvKOVe
 iOZtUnJKSB+QUR/WbAwryL6v7xUPX0dE8NsEwklaVTFNzhhyIT2PLylP+Zudvf35Q6A75HTyKps
 haWSVvZYfHTEfqt1GHI6Tl2953wxwWwZfc5Gm0+qZDL5L5VEduf+sNiZzd/zzilaoiDgCFO2o1d
 WSAJn0lTci90KbmIwVG/eL5HhkXpZM7RoK+M5uhYOb6QMl5AArV+RMp3EthjpwxcRa5CXOrgQW6
 M39LmKiqArmJd3He5NBf2pNmDclmVokLNBLNGNuZra1B8od5K3c6ZJ/5AzkQxgmi5Vscr5J1Ehn
 h1SmW7m6cdRQufsi+VA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180012

On Fri, Dec 18, 2026 at 05:05:33AM +0200, Dmitry Baryshkov wrote:
> On Fri, Dec 18, 2026 at 05:03:53AM +0200, Dmitry Baryshkov wrote:
> > On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> > > On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > > > The short-circuit handler is meant to restart the module up to ten
> > > > times within a second and keep the outputs off after that. However the
> > > > window start is moved to the time of every fault, so the handler only
> > > > looks at the gap since the previous fault: occasional faults coming
> > > > less than a second apart, e.g. one every 0.8s, never reset the counter
> > > > and eventually turn the outputs off for good. On top of that the limit
> > > > is checked with a '>' before the counter is incremented, allowing
> > > > eleven restarts.
> > > > 
> > > > Start the window at the first fault only and stop at ten restarts.
> > > 
> > > This looks like a random fix that's mixed in with this series for some
> > > reason, is there a dependency I'm missing?
> > 
> > Sorry for the confusion. The LCDB is used by this panel and it was a
> > part of the series. You merged the version from v2, but later I checked
> > the Sashiko comment and implemented the fix. I have been testing it with
> > this panel, so for me it was easier to post it as a part of the series.
> > If you prefer, I can send it separately.
> 
> And FWIW note that Sashiko has flagged an issue in the fixup, so I'd
> need to send another iteration.

... Or not

-- 
With best wishes
Dmitry
