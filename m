Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563035;
	b=fjX9HuzeczMWP/Yxc71dsJy0U53qR6dxr9j/zyrw6stEhTSbk03pPgoxgGCuZAQIStPM
	 f+ePO26f0hylQ4peVj1ddPJ2Rzps75dwwDsVfnts0T5KH0zBs+JYopVgd2P+nAhJ700II
	 GU04iBoIgCC3RFhxsmAwVkAKncwsTxMmEI3ww/CXaUNv5lTkGq0sazdOmvmpS4b2GtKbB
	 iN6aw8PThoOxXXQkV46t7NHElVcYIDN/xKQL44S1h7SYVZUXOUO1lz83mJ/T+YdNUsZQh
	 wAbh/AHL7osUIlOKygxpkwz3n0XRlDgtpxlFBvx4mJvVtparH4iWHH+mJsWlKuri3eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
	b=QdkKK2PVRndNiigSpynIaff/7pggPqx3TG25XPlG6BddSFuwpphZVvuG6KN9sei2xlih
	 YwpD8SgM3EfIbnwq2Dq8MICDs23gA21w5jUJqkXLyfH5rR/nVuN66Woc31Tt9xBXda2zv
	 l4l3j41Gf8Udz4f4REASbKz6fU+aP/RnsednKMV8Jql2JQDRXFh6ZoQJgCPYgNpuF7XXe
	 7Vt8mtxkQfOL83shWa39F5HRapg2tpHQ69r55xcNq4Up1iVuE84z06BqmvGf/v41MfJPD
	 OXaUhllmxSI4hbskB10fiZ4ep72OHxwIHHsB8nojjb5ljahImbiVjdGC9THdAFUm3vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpJlNciA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hV3GKLOv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D8F606A687
	for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 03:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76D8F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpJlNciA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hV3GKLOv
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI1uo89710004
	for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 03:03:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nY83SnPD2qv2q1XO5McOE940
	6lYOsh2yIzBOk4lDjyM=; b=EpJlNciAfs7/5SzdJO0GCJnwxM2+vVWzQF7NH6bE
	qMpBn3W840Y3lPp7/vLsyF1fhwWN0d5waq+crw46ui8RFM5+mc3X2/Eum7NRJV8w
	QI4cqavJ10T1XpWfmMtm+iYxe3YXPzv/c+2mJFvtr/c1fSwhcJ8BMNLl1y98ip1W
	Yzmg9+tnyULnCDhaAZO0mWpV7+homD3o7oGuvy+0ClTFo3ptCSevQLmdnR6K7dZW
	UScof6tgy86jlxjSquSpp5avN4NESbysQmGj9MoxZrIO/S7zjY0BQUXi+lTXfAfa
	K2ccMsUG0XBuq3rWnjnMSaSH1S+IR2ZPy3fGlYslp+6t7A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5868g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 03:03:54 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94cf0da7f56so349729785a.0
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 19:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797563033; x=1798167833; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
        b=hV3GKLOvwxszKfaJ8iKJ3yhZ/rNDKWwwm/BHQnvp3tgTXbK4IFuTB2WArx7rvCJ49r
         BOlju3Kf/1SUO/2agl7RALP5+t8BgikXCL5inesXGy+EdhX21ap43JwjkNGs/UBLbGRe
         yPhHFqsBxIRW0GHvUut4/uuK1A2/yDW7OTB5SmBdk0xrKBGAs1YX7jbBJI86N+kd66Gb
         GER04ypNB54zLoDsWsW7jZ9lqgIM0r5fwEB04/wQmT8Ls6uPNC6XVw26jFFNicowCLJZ
         N8nVPq2Ot8r0h+0cBvgtCMmMc6/VfwC72xI8rVx6cIMtSkSYfBLfhu1jS9ZEnIrcYs75
         dixw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563033; x=1798167833;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
        b=Daf98k5MEzaToK+1tOEdsZRNyh9U7mY/SHioNfMocKo9C6skqVoxtlIkSqW7J7Gr7y
         18GGIkt7M4DC0JJWwnrQYN3zbTcHI6g2kSNsplx8Sh+EObNFvwwMkacUZKEWLFKe26WB
         QgckJe46nPRLiaa8deC3mJcXS66XvLfCaMy4NPkR6dK8oTCv5rkU0NZaFp50aOJQKmUA
         zI4og34op2lgWreqghKPUGKmRoVE0GYgI5wef7E8dG1cuQ4a1/uQGsJ4NprUOCRq36UT
         aj7MQBHDhZXQEcAHkJHynZA74RET6C0x9f6nFHr4vlnuhN8rnwJuae6T1FsnDaPkuc+s
         Y1Cg==
X-Forwarded-Encrypted: i=1; AL+hErF31u2N/cSNPT0Nw9D+ygTw48VoWjMkrO2hvj20bbHSTaP1zk86MIZJ28+HXXt4TTc4Z6+4NZjBZpcBIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJdNaUFszxcYldEGUti5fwcx3pcMrYUID0SRYxiqnHhOOBT6w1
	OFpUnQco1j+CnqgK4N+ijbl+2z3VsWNqh8l3flewmC8d5wFq3HJa5HskHLz10QBcJZiCHfMf35B
	M5/V5GBmIA4QDVEpv+Hoi6WfuxAVos0Yxx2hMqn7b49eLZeo01jO+Q6XOB6FlNE8STw==
X-Gm-Gg: AZFdTZeysc7EjClNjIiRkisOc/7VEuyZGbIV0AmJzzk65ioLTNiPGExMQXL68H8fVM1
	p8pJAiHHO/o/n0rVITkNhysbTlxcM7aKIB0L7jcWDGVunlrRthwbUBeHi1UrIbXx99Gt/3HqOlp
	/cyXrrVLyjoHUsbU/3G/7qxFRDO5bLRnD94PcGeXj8FAERzRmohFbCw/ISTShLRB/5orfi2pVRw
	Vj9UMAfT+XlJfA06TABJmQ29y7aUIdtz5sYoX6X/+gLB43IZlew7nNezxgvdI5dxQZUgAxCfOeh
	Uw2FAi+BY1iHLpklZDJkqtxSjmGf1RNqW1csT7JTiiMfUDfBevWDXm6sBrmZHxrYLDww6xtO3kI
	8JbX779S41/DSc5lkUqWxECK29/Rd9F1JxcENYJ5GZ6LJI3c8IZLnRs4KWlAGaEt4ho0Iite/w0
	d+blLjgqU6O3c/VVKFiyg/bbRuKPFTf5RobDIyy6RZ73s3g5ev7wSR7TPXFiZe/XNZAl7zPIWi
X-Received: by 2002:a05:620a:4809:b0:94a:d07d:2503 with SMTP id af79cd13be357-9504dec2688mr201771485a.59.1797563033611;
        Thu, 17 Dec 2026 19:03:53 -0800 (PST)
X-Received: by 2002:a05:620a:4809:b0:94a:d07d:2503 with SMTP id af79cd13be357-9504dec2688mr201765885a.59.1797563033133;
        Thu, 17 Dec 2026 19:03:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dbaaa579sm16232581fa.4.2026.12.17.19.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:03:50 -0800 (PST)
Date: Fri, 18 Dec 2026 05:03:47 +0200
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
Message-ID: <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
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
In-Reply-To: <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX64tfnMIEQWw8
 eL8tRFrnrFlKXFxcvWvdF2citF/hzaDOkoq0Kw2Em0GiU7/jtudccWDCZnLtw6eMPkdmD+aZqZ+
 IuER0IIPEM6snfKoC/eCjvPtbPv0DVFRGvu6+XwAs4i5dUjdXP9yDXlFYX96Sd2jelWkuHwZmrR
 JUgSEr1TKJ3f7ij7aQ8YG5ZRmQmep1iFZ9lGp6EdDGRX14fYwkR8rGzUvx+v7W77Gy1QnZywUuU
 2TzOFnjAdAXiXov2IAVOJ2N6yAbW+XCYjPhrn6w8EL5IyJ+nIpCTZK2Q0hC06kiaDONs/VfAcaP
 OkYJMFCCIpS56JpObh8YbOuyFdWZwMLD+7wS5uUFmSWZYEXIXALYwUCFdZD1Sr9AwzOsrf3RjzH
 pCiXW4zRldNh9S8uTrzlra6b9+itM+eDJBfQxlML6gE6dwOpKbiE87u6spjRU1NXU87d9SPHQuq
 SXdOxRXufhPOLCrRN+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX8UIJ/kQelAQI
 JipmJi2MMez6P7lJKnv20eURZHeMV0E6dvnASXdz1kSeW1N8/1/yEM+9oYNgzGRXGs7AfCojjuI
 MPrWkEbkkfyQ5cjZShGpSzpHMx8jJjM=
X-Proofpoint-ORIG-GUID: 51F2PGlS7w6une0EUkhRL2S86wMD5v2c
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24a29a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=_Ve3lMYfJlmxjfdNtfMA:9
 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 51F2PGlS7w6une0EUkhRL2S86wMD5v2c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180011

On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > The short-circuit handler is meant to restart the module up to ten
> > times within a second and keep the outputs off after that. However the
> > window start is moved to the time of every fault, so the handler only
> > looks at the gap since the previous fault: occasional faults coming
> > less than a second apart, e.g. one every 0.8s, never reset the counter
> > and eventually turn the outputs off for good. On top of that the limit
> > is checked with a '>' before the counter is incremented, allowing
> > eleven restarts.
> > 
> > Start the window at the first fault only and stop at ten restarts.
> 
> This looks like a random fix that's mixed in with this series for some
> reason, is there a dependency I'm missing?

Sorry for the confusion. The LCDB is used by this panel and it was a
part of the series. You merged the version from v2, but later I checked
the Sashiko comment and implemented the fix. I have been testing it with
this panel, so for me it was easier to post it as a part of the series.
If you prefer, I can send it separately.

-- 
With best wishes
Dmitry
