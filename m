Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336556;
	b=UWsiXgntdqbvk6BxGgD7QML+3yxaHRI1Yfk2nvPcVuRMNLJ/fI1sWwviO1S74DKj72VR
	 GBbHI1/gnxivmcO/0wbmtRtkPfoUdAITALIDh9eJIskQFqQIGqKrryWX3hCww2WkglZ+E
	 xeaKw+KdXzQm3fmWuw9GrFB27d6FkfUuZL7HBrCvw77L6coLLqkTUu2zKNVLS2XDkQMeU
	 Du9A+2WvULY/sUwgY7atDldf3u7Uu5fJk5nV51nMeaP825RCSmvXjNOoumflFeGet438X
	 3X0Rkgcfa+GADH4OYFm/kcSvyPA0ESjoM1tQf4He2OfEl8oHwyVAuKJpEwon0n3xLyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
	b=0d2YLWQQI4AZ301Ue0a3bhvOg29vfUotGcu/m31BLIH6Id12rGWWs8nmu51T7DCTDCbi
	 9kbOZ5qMKiLJAIngTRXUeZxGxBccZESw5+egDh7cjPgjrE4cASzI+tMkr7SMUOEZjOEuT
	 jLP8nWSwXCo6Fo+6ROsKh2ICtvEy/V3hNqy48hPFGeUUYVC/EFNzwkIqh+CcjOrdBq4PC
	 eFturdewoM/WD1IaQJI2Zf51A0GEmMhmCRAkfS1wjbn92i8v5dxWazX+DR/fq062ZUaTD
	 16DboZy2JTBcz7XyJKBDTZcuJp7SP4kyjB7azC7vUc5lQIw54kr+bfy8Rh1TA3n9jqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="f7/s1vmb";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmyV8kRA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138C1606A31A
	for <linux-fbdev@vger.kernel.org>; Sun, 27 Dec 2026 01:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 138C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f7/s1vmb;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmyV8kRA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0t26P682312
	for <linux-fbdev@vger.kernel.org>; Sun, 27 Dec 2026 01:55:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ZGjKb+lqdHe/NxGWFIkW2HaH
	enNGTEIVmbtEIZBn/tk=; b=f7/s1vmboHJhTjGYgdU9BzQNFmmeGdJoTf9XVHho
	VwlEOWr6gHMgsLtSHOVks+pygrbCHpCXsokQ4TU7MMrkQmjufDIQVzkxzpxVUxnx
	N40VOHV/LOeIISU7iAN+oSpJxiWhs1Dd6hOC5o9kNA6Ex6Kzlnj4EzCFUD+r5hlk
	WkLA5zWJZ454yGovGtTZD0VywqvwJee2qe+rrpWGGWWwrauAy8tI8sNZNuXeIQYR
	QM67/nF8BAlvZcxGubvvIdFqkuuvAMzxeXzB0H3Ryx83Yw0iZ+w8GbRnfPPvRdXe
	YJbIdvXP360kDHLKtBI9ndvQk2T05Z5b0tJjobMN4x4czg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns1pna-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Sun, 27 Dec 2026 01:55:54 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9531f865af0so816572385a.2
        for <linux-fbdev@vger.kernel.org>; Sat, 26 Dec 2026 17:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798336554; x=1798941354; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
        b=WmyV8kRAb8FCjfyY53BiwvPMTmgBigK9pAbPJgNMxdJP2IyQtr8iJN7beLglL3xOEI
         bbxNcRIxe7mtD4o4LLNuC/7IIyEzcxy8adiQFpXOiWGnXPXpERzje0cy3h0nbfOsAAii
         /pbFgkyFOXtp/Y2K+HSEgtDquxbmMUZKW/HDcm6xMkXyW2Im4+pXb+YhRDiD/lyV4Fc1
         OUn7HYG45ovnlSmwuVOAEG0t+sQGwDrOstYG5M3cxsaoxQy+w4vy6s3cFkMKPKZjES0g
         UOAgKuZ/OhZb+RPD5c3k9FmxnoaSbEg85GcPo+JnBFGZkHixhzC5+F/jwz8SLkCumlpZ
         l8ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798336554; x=1798941354;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
        b=LsNGWhVyTz/8aAFsfLmH2Jf6qs7VcQG3gYGTHiEjwVUkKOjUIvEZxXHqch0lv8dRhC
         CM+rYzITfN872qT1Cz5ejj1LlrMs2gf2QMT8j/q/6FctCh0SdOKPF4hu0Tfv2taxj+fU
         ah0qVjRIcFjUFsR/cjWBk+vr+FbpCyZz8hNE1ck/FFsF6/nzPxqyqmbOd1rGQaPKRK0s
         A1QUx3PRHYFTRtsJ1wMcHHbbGHF+crBV4LL2OVMwTpI17/zUW/zPmDhr3HAX4D/cbry3
         CQbop9tlJfqBcFr2J3OYzY9gRyYpfC2DXxFFo/wE/4Vt+dQCOHXQoKPG07NQYg61SOMK
         8bJg==
X-Forwarded-Encrypted: i=1; AL+hErHjMXCeheDdEZ4trmzIwzPIlNRcbZI/sMji6h4fErO+JGZw7qK4pblJtrdw2CrZXrv39HM/mp2c4O62zw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFe4tpb/jzvsF2IsBUHJk2uy8rpX899W5y+3aLezumBexsHNcRT
	XyeCvzfALiaK1AIuXjT8l12fRGlJlZ/K2s1B61cDrDc0ckoqJ0t4WNpcgBSR5JJfnB4pdeOYnF4
	gqFn1dXoyCZr62Cx+C73ZIovr976lDHBHIiPeEGzZmBsw7wX49GHzJdSv9LwkiOqIdg==
X-Gm-Gg: AZFdTZenB90CEHKXHLGXo7NDN2KOqLk05iRawlIthz6ydysVtSWJDWxTKw5t9nZuWKn
	nYK/4GHjwmF0lR29Q4yNcGpZj3sKskfdzMeNik0pCXhGyRqPChdW7rYREwz7Xx3faUl2kvjLRst
	kQb/ELiYypoitwiPTltPk/FHC4d18rVcLvoPRX9FsGQwAb49Tj9oUJes4/Qrt8oDVR2wU/4Rwge
	iGPoUTb2IiA7MARgz4q3EEeaNoKjaFGqHU+/wWobPBFxZHZgFN/CX6NzDcNcP5qT1C/ickigMPp
	O4Xu6kt3YaEK4e65UzzgmyOynWlT2HbkUtbgSZ3l2s3Zt3p4hOqSH9iSnwUzgY+fPH6DWh2Gdmw
	dADvvpJtvyvvM4ldObXO0NIRdA4NgAfAsgXhRWXFgC6n7aPxJR/N+aOgLAQVtVILTv6qMx9WMfn
	rUeu9OyqYdipPGrr5cO8dU0luPm0KeFJctasQBecp+5v3O4G31shHRz4Wy0Hx4Bt6mRbTXVwc7
X-Received: by 2002:a05:620a:a404:20b0:949:6193:acc5 with SMTP id af79cd13be357-9562b93e360mr1959129585a.74.1798336554210;
        Sat, 26 Dec 2026 17:55:54 -0800 (PST)
X-Received: by 2002:a05:620a:a404:20b0:949:6193:acc5 with SMTP id af79cd13be357-9562b93e360mr1959126485a.74.1798336553618;
        Sat, 26 Dec 2026 17:55:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6842sm4395287e87.6.2026.12.26.17.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:55:52 -0800 (PST)
Date: Sun, 27 Dec 2026 03:55:49 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v4 4/6] arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
Message-ID: <zrqlip7em7ey7hv2kt77f2x2hvdcegmsv6whwwa4jcqbxsya2v@qq75llsanjlu>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
 <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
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
In-Reply-To: <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAwNyBTYWx0ZWRfX9T5qOaV6uywn
 TOOCRqo786T3vDf6J+VTTtAl+0SO9CA45pYiHRPBO0MpcJ2ZB6vL07coC1G210P+KN0OBfr9jsu
 DpL5588d1PiWUwPBmMAVAoPlgDw8fxU=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b30702a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=7xGhp1MdaaFubPLcB6IA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: nG7eTW0uRCirz1cD0aBvSfQ0TSlrHWGS
X-Proofpoint-ORIG-GUID: nG7eTW0uRCirz1cD0aBvSfQ0TSlrHWGS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAwNyBTYWx0ZWRfX/sz4HCLuKMsL
 v6Gz+VO6cJA024M8QTLCxBXXUBopYPw1X57k7vKExg7PtGLQ94n4gx7vA7DhyQB/h4Tn6ydNfe6
 uOkAKknW+KpLXXDwBLml83hIR0UcLGD6VwPfpYFEonspI9sbT9x1E+uEEzP8KbJVJcSmdCcgWUu
 KaAOVKqNRQySC0Iw4u6oDonmZqZVkUPd3dKmsoQhnBh9NfNPyhNvufgTbcS+WH4O+sUUbwKOgtw
 BquXSbVYc1GP/JQGXPCkSm5l9SDBXGsB0sWIzOCZaSV8KLRt7R0XMUJCju1WQLaEmExgc/Nq+oz
 0CTRRyjqaWoBbtsygUu06g5dYQeeAmTg3L1ni0MG2eprswtxjAlhQQjuaQwRtXjfkUIUETiL9TN
 XI1TmE7D3Klu4+QJwUWNB0SFse6ojBWRFELAYDnBwBadQ/WUSir+jgWRTNJm7F6EC/Y4TLASNdR
 AON9291gZDhMIInWfbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270007

On Sat, Dec 19, 2026 at 01:13:00PM +0200, Dmitry Baryshkov wrote:
> The FSA4480 on the SM8150 HDK responds at 0x43 rather than 0x42. With
> the wrong address the mux driver fails to probe, the Type-C controller
> and the DisplayPort controller keep waiting for it and the display
> subsystem never binds.
> 
> Fixes: ba712fd55c7b ("arm64: dts: qcom: sm8150-hdk: enable DisplayPort and USB-C altmode")
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8150-hdk.dts | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

FWIW:

Cc: stable@vger.kernel.org

-- 
With best wishes
Dmitry
