Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563136;
	b=BYjqa9xh9+/jWgu6PacseN9zLFeLH8LUJS6F9EwZydZsZpcJI9HRpiel6IOPhsPB+lVV
	 AOqaTIvD28nYLZnt8auf9OBkamLu7S/Amdt1B7PvzqUEaC4pxLiUp7EIIerQN6HnCII7/
	 hqkGuIyx9eMCiAunbI2VHsjRztfW8pb1Yo9mJrzqqAfni7IHzTtoM62Mq8ctwqoHWwieW
	 uX/jOedsYUMWHJD+fBlrql8vf/hCwAipGwSjVqbsC3Dzhm5PMA3PKPBlnw2wZDvuiwBoz
	 mXJnb69Hpoy8xiT/80t8ip1YAaVBgi6ryv2Y+rrTZz+JPpgr2N899aMUcVc05QFyubg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4ZIVyzu7vZKXVl9Qo6E8GPEJfAazA7ZFzLQDg8iL03w=;
	b=dlJCskX+2blmENauCpl3C5nGBU45uADHkjw8pPbaNsG1C1kpVvHaPFCIWFosqOWQR+PR
	 qWIwktu6e06L8fqBCcf+eol9G4f0FAKQb3rVJUjA96CXRy+Qc1OamTYVV9SORVC+804Cw
	 4ItKFeW5b8MjKtWmH7LN3nt2jk7maPumdDAum1ecHhc984XSKR1n0y8NV1qkCB7bZH6wi
	 KrYh5Ll6Hpv1TIG1AR7uYw1tbshJsjCvjn0u+5jZobkh5sUFSNc372Fdfi97cNJVbdY32
	 4rcSztS1bKs7301si15rliSrZ5kzWV1NSIVmUpYO6PGsjHjC0Zlw/1yDO8PqVl69iZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DU7YBUFL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YL6FNnOg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39790606A685
	for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 03:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39790606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DU7YBUFL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YL6FNnOg
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI1uo8P710004
	for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 03:05:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4ZIVyzu7vZKXVl9Qo6E8GPEJ
	fAazA7ZFzLQDg8iL03w=; b=DU7YBUFLB19c0slZ2UrkEDP3W33KFFU++BisJe3g
	g4jfG8WThmgX7/ZT43sFwi88nzP0wA/NAsvHu3OY3kESDFh/q4jGGZrWrdSZBNhz
	ljylUN6AYjDH0kvtPWKOpHsG8h16kCCupcKFJqqfHUt7/fW5mL7GCanTAtkNM82h
	Lbc/ByUFVuweWPujpLOqeCOZRSOm9hO3p9Ggl0Ibx6g5uAc6t0chZ4DzxlR7JpHa
	rVYvsl6GA4darKFh6O+A0Vc/nDRlsF1NvE2psBFyPDwUPJDTpcxanNlRhPl8gSKi
	y9sOU4eBH6bQVArHGe/d0JuVIT6PkydY12kYtKoPVCEvxQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum586e7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 03:05:35 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c92342b0dso223428285a.2
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 19:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797563134; x=1798167934; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4ZIVyzu7vZKXVl9Qo6E8GPEJfAazA7ZFzLQDg8iL03w=;
        b=YL6FNnOgtobZK+NPkV47yWswcQu6jA/fIb+g1ttdNNS+okAnBHHW0TVJBRjx8vuejg
         JrB3PWxAMOcyKdGSajGyP0vCUHNOzxox4JFznA/ZFr7UFMSeKcxMJ+8Du4c/l4bqKFkq
         VvKbIZyNvJQiesaKebb9R+bkTA2wqlYfNydH3OVzbp8PlDBH+evpf47A+4+hr6WkHLQH
         SmmmOpQ1EZR5AS8UbacpFs2tf/MMmnn8zFq1UvjyVe25oqkiJTOHPcTv7a9u5WsT+psB
         5Tj5pq00XiZftjXktYC+rBcAxggDKflwMRTnxO51kT/sSzcIMDFD8BPIeoNQF5a+mqni
         SxDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563134; x=1798167934;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ZIVyzu7vZKXVl9Qo6E8GPEJfAazA7ZFzLQDg8iL03w=;
        b=CSTRCqZEiRxTWKUcFlaVmNydhBbpHOrXgzrpC2f/OF5X8igwJtLbi/irEJ8HDP6naR
         aGhVf7rxSg9KV/HA1qzgqJ7xyOk0qWrBc+yUEImvRWpOpoeFFEtBac2eA4OcZdyDBWJ8
         hR4i7VaZqMX9rb4J2kI+Myoy78GfaFO5To4wZBaLhf3vdJD4OqQADN6PPURLU/ZYhTH9
         bi5Nb3VxFnz4tOiVs0kdiuo058dwhpu4kUbVViUHG71lqLRWAE7zYw/Kb9AF4ggPDyDO
         sLGfe57lxWHiXVaS0GY518VjIOjFI0eFvd6JBQUNr3tBfMla2gsOqPtvo8T3NsLbQQHe
         j9Wg==
X-Forwarded-Encrypted: i=1; AL+hErFGm8PkPgIpURp9K+b/ILOa5MDiXDRhX4pkXQ8iITS7VPNrYbEvTe0iKU5atzlajMrLSqDykMMF9tp03A==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5m5nXgNiU3C6R3gJh75nntwX0k3IYtYbbV0pv5Bm+MrgKxt+u
	XbAEZZGHiGmuBRNNTSVJQ90JeAQucEH12EAoYyw3N5OM6cgM7+ILUVqPXQT6Ukp/XQqBAnOxyWI
	9JUtSq7sBZBTmcRLdgazgilVjpUBj/kkhtrdTbejpvtJXyOoO+SHFn8o0K9LRd8cwkQ==
X-Gm-Gg: AZFdTZfxx7k4392U1nx/5aYLWNTcAok7SIAlP4Ud95kv4funNm6SPsxuPlVSJZHjpAz
	oSnSvcj3ph5EsQ+eV0W3RseWG0cpYsKXn3EpLT+vXDnswmp+wRe3DkmWhJ9939tILHbz5wY9BHk
	hQPI3o617rfQFQHO08U+hwIZDw4VTxcSoll4QUce6+V8xzRtI5P0pP4tsnbejGp+BAb5avmpg9W
	0yY2FFJ5JUQRyCBWCl+ZWrfIM5zpA8DOqNm2NVAa+HHQDVhETzNxR0mH0CN6f+cZD9w4JfY58OI
	eJDlZ+HtBXxFb8BbWkaOBW1wAnSFJIqDoyXjkn0Rb10EDUkl3IyCX13wUqe9AD/tsod9D9p6EFm
	SPOzQFZl9bSGeQH3j4qVnNUthccE7HMxkR9FAPLHc7wmekrn0M3QHPaY6NKml9pozCm7xNh7ZMG
	fPhp2NyItEYFBEsHni2T8ZkzOQZ0S9D3BXnQXBwXEewkZiPL0lZYVyRW/r7Uv2IU71pLPaSGSk
X-Received: by 2002:a05:620a:a18b:10b0:949:3066:5551 with SMTP id af79cd13be357-94f12f83ee3mr578812885a.79.1797563134243;
        Thu, 17 Dec 2026 19:05:34 -0800 (PST)
X-Received: by 2002:a05:620a:a18b:10b0:949:3066:5551 with SMTP id af79cd13be357-94f12f83ee3mr578809385a.79.1797563133701;
        Thu, 17 Dec 2026 19:05:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc43bd1281sm4910761fa.31.2026.12.17.19.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:05:31 -0800 (PST)
Date: Fri, 18 Dec 2026 05:05:28 +0200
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
Message-ID: <aySi-B5VE4TuSU1M@umbar.lan>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
 <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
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
In-Reply-To: <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX32z4YCA743td
 Nww6PM2RGC1VTx38h4KXpV3hTPQn71KTXg9aDHxk/ToT3QroyF5nB0Yu4utI9mBNXVWtf9SJq9e
 OXNdq8eIKEmHcsB/K4y2ebUkRPthKuZMXe7iEBVhbbra4L1upAx525aX/7FOYb96ehuW0I+28V0
 V4qnMsBwsOzQxBUl2YuVt64dzi7bkEics9Z1ygKOAo/u8+NLKCYvkgaExS3whp0r4K4wvdeL1qg
 87wrJCmGUuu9qKVEA085xI7QeLxTStT1Auu7PJop3wIW4asv/wntkjoKBkQccvFm3TkYMXy7UrL
 6KmDEeor2c1bAOGuQUY0p70YkZIXHjt9JFEHtOD7qfydUakki/llfNs+SjemH4VmJBqlA7Uo+0N
 JerJq2+hejES7g6WsFP9RMdVg7mCdcwH+IKT39/MRZbb+ZTiN/ELogth+IRr7R8hxYpEogePJ1k
 S6RDDoKNQQPEWffvpoA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX9iWI9w/jnn96
 3TeROqZlgiKiD+aw+uEbnPLF0DXe2kldYkBbs8Cz2r0G9fTvOcmK9hDjtpu5QDFmxA7vixciSDP
 ZMNQLivadkPikY5KitgWqkJghAnoGlU=
X-Proofpoint-ORIG-GUID: LuyWWo9f-AK1TZv2j9zCVzubl8xLUYJI
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24a2ff cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VlkEdRcKNTlNkFRgawkA:9
 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: LuyWWo9f-AK1TZv2j9zCVzubl8xLUYJI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180011

On Fri, Dec 18, 2026 at 05:03:53AM +0200, Dmitry Baryshkov wrote:
> On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> > On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > > The short-circuit handler is meant to restart the module up to ten
> > > times within a second and keep the outputs off after that. However the
> > > window start is moved to the time of every fault, so the handler only
> > > looks at the gap since the previous fault: occasional faults coming
> > > less than a second apart, e.g. one every 0.8s, never reset the counter
> > > and eventually turn the outputs off for good. On top of that the limit
> > > is checked with a '>' before the counter is incremented, allowing
> > > eleven restarts.
> > > 
> > > Start the window at the first fault only and stop at ten restarts.
> > 
> > This looks like a random fix that's mixed in with this series for some
> > reason, is there a dependency I'm missing?
> 
> Sorry for the confusion. The LCDB is used by this panel and it was a
> part of the series. You merged the version from v2, but later I checked
> the Sashiko comment and implemented the fix. I have been testing it with
> this panel, so for me it was easier to post it as a part of the series.
> If you prefer, I can send it separately.

And FWIW note that Sashiko has flagged an issue in the fixup, so I'd
need to send another iteration.

-- 
With best wishes
Dmitry
