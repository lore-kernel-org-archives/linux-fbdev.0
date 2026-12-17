Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502599;
	b=wiKkUaz8wholVNVj3nCbqhfxeECwJW2fFIHGXsRx+qgHwhsXmDY1jXmkdAnNixHRejXr
	 DgqXMefLM3hpR7zWk3U5wAbEGNNMg1G/irXSrI97OfpQlST3G/xxOS78vUYRaz+ssT/II
	 N09xuahHWi96lCIGxXU3HmoTTOdHAF1eM//t+u3rTMfyiPAZ0SOYvVZbnBOEtVPb02Vr6
	 nT3MZ4vk5mn/bdklvMMUd5q4KfBdX3S3EqUT52F/rHmcFGX9Mmw8FOeBzMRKcdITQmj6L
	 GhsH1k2poHCYDoG4nPR5u3xgampUtSXIJQKcboqM2NyCVkycflh3g6DKonkqAky78iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502599;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
	b=CiotqB1hSVwSd2q0WvwYjm4OpmLgTsvguL/oB/RT8LNs7UPtxtBBMoWnYk6NfuCqKQZg
	 AZ7xW2E7ydPf+5OQBAJlWDb/97furHG2r39FwYPWHSKMIwR9g6HcuCGAomSe+3rAH4RZ4
	 ad6AnwzpYfG5v+ZorFdxv91hTHkUEHEVnxKpTvLwprdO7S2O6V1s0sJBpOwEIUIiD3BcU
	 6Umj7RFMGSazD1ilAYfwbdL9Ji19W3Z10VpaVcSwVG0n6xeDT7AOZukf1cZNylkwtfCRT
	 3I0iS1rOFVoqDum8wrodFwO8UNQCZoTn7K/x6rEQ6wkiQFWV9cqoWD5kT0lvbqEidxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnHgEQxl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U7uuoZVw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D7C606A32F
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D7C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnHgEQxl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U7uuoZVw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bcpH2773748
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=; b=bnHgEQxl7Vk2DiUz
	TO1Fo3FIjTCUAtTBS9BfeVcGR3mIWjXmvw5ranaViePXTrBtkh8fhfABMgyFrLU9
	dvulnOrOGXZKtMmbCyyJH2ZYMKgpsa44S6J8Oy4PdDRcZSOZykSEI2w+Ve9H9dm8
	nH/hNEQWaWWXcggMxcqWkA4NiTWSpR9sQZuqbyUWGvu/EpGDc+TfymQ7+foXqOYW
	EnXNaeC0C651GRO+rBNDeUj/jcQ1R47d0guWr9LYZO8ct9nRoZ61b/OuBHtcvPA8
	2Q6gaDTn95AaTvVnKO6O8fw+d9PAh1yruQoKw1f6ikHfY7LzEPJlrB1nJd1zqYeO
	4qPVmw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygq86-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:16:37 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55f5dd405cbso1676991cf.0
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 02:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502597; x=1798107397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
        b=U7uuoZVwWnJHEkMElJO6lqW6UjMR6igFzJkA9JfOJjvbtsu0PNuqeMrVvxSgSPGwZ2
         uotJ0CMqI00qzpUz7IfpT1nPpHDQEGi1pvJS1rxjWfCfuYRd+mbF70M5QC8aLnmPP0/c
         pX7XNzqX5tCMZmYtuTpDNwXLiXxE/Ewh+Mjiq/NF8SsXtz0aXG5CGnW2ZUmqLo8NjD1l
         2/+SFRR0LDjrUBYHA+B2s3cjUqOpcSBHdks0lsWAX+DrfOva3Icl2Z00qrirky1qCdZB
         AbtuLoiTjY9IuXvmuuB+8B3s5pMc8uaMoYWLFtZ7aW5oMEkCG44RDcgKSnfHlAKRGbWg
         xEog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502597; x=1798107397;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
        b=qUkRSswzjsXlwqBXh9cx1clG9DCae2a7JPKJ9xYyXZbdbjOxqWAvzTJzhsnosZqEo9
         z9ycyhE8QtjZu4OMbw/2O22piinfE1hXc1jUH7J/RZAOHSpZkYd9VvHDMaZZvQ7DPgOS
         aOx7H1KpF0fIGbr3WILyiSoPCsTcE2gVlQtRcl24UesMpK8dd/UDiKfczTsaZh8qNfD8
         QdqA7+HF4WZCmsMbrfsesIgl+2U2/51jOpRpM5jmmLlKeIQRCOtzhZhBoeVfYCUmpgbI
         oHnyN1ppeAkYQSXM8ZY3t6xmlLTlbCCdZm96kS3qcW4dbDCgJNrzCvQls1R9HXUI+oyx
         xYug==
X-Forwarded-Encrypted: i=1; AL+hErFaMC8cDB0eA4Ib/FAmpD7FKFqQexrtjVu1HRmSI1Q/+M5b6IIsamRe0MNfqnbt7kwehe52556u4SEJyw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEY2Lba9YzTUluQYmFBJC3Dayq6vGoncZmpZr+HDw7X4gYOKkns
	j+FMn1OTH4uaufagbOhOzkMEcn1JDoOMcBwUjyowDLM/kZtv8jfhVDlHgCEGYEKbZZryUp1AKfJ
	dnNBWdzDBZR8MwWP/XMZKtO/S1MUP1ITros2QK9Jbvtl9UGhFg71NkN3JzhEwmUmf6w==
X-Gm-Gg: AZFdTZfd91iW8fIST7KnE98S1aHGKrTYl/Paq+gV3Cdsj1rurdgZTzjngSMdV53B84W
	w1oSoahAwcVnvsaOF6n4D16OjxGZZLMtcoUiW93qlCswKr/xXBFVObIk4z17whMYFg38073dYtT
	01d3aXvTRTpgnSdG6awmbJGi+34m8pntoSvA8BhGu7F4EJDl1VUZh5kZfS3+SBrbXha1TJCbqBN
	022c7TBmyykqhLFgRxta10Bl9oquDsvehLXMWXBLy3r/l1OPpU5YTbnYJkK7qCyJnfrJaLWlrIl
	7S6bX0Mfn47bTFGTbeiaiLnEFBqvrkTOYdGk+OoMKMs8gt+HrBNKd/ZQbz/523OcQVDRN4v//y4
	WcLcSB8wBWG5sJ167/j89f60BXY411+WM5cRDYjuvrVaDBywpKql4F9N9LircjGmyfHu+mMxXtL
	xCPi6kXw==
X-Received: by 2002:a05:622a:a8cc:20b0:55f:df53:2577 with SMTP id d75a77b69052e-56050a29c82mr17951411cf.5.1797502596733;
        Thu, 17 Dec 2026 02:16:36 -0800 (PST)
X-Received: by 2002:a05:622a:a8cc:20b0:55f:df53:2577 with SMTP id d75a77b69052e-56050a29c82mr17950861cf.5.1797502596124;
        Thu, 17 Dec 2026 02:16:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm162039566b.12.2026.12.17.02.16.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:16:35 -0800 (PST)
Message-ID: <d377711c-5e7d-4dd8-91c2-fc28e2cc68ce@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:16:31 +0100
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/7] backlight: qcom-wled: fix string detection
 brightness on WLED5
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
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
        devicetree@vger.kernel.org, mfd@lists.linux.dev
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23b685 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pR8HlTViKUemitO5yZcA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXzJC1OnYS4yWw
 K42/4tmImgUqPsePD7u5feT+HcC2NJvqnKcEpElFmBsM1pAlyorCUbHq+19PCxgKiNypUeWbZ6m
 0lLqmpQNXSNYljdi9i4hiLKBXtTflms=
X-Proofpoint-ORIG-GUID: qhYROfjcUsdpnhQDtpXNAp-nrM2atfOM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX3gP6i5KrgvM/
 6XiQqGRmL2po4Ik62kmI6blE8cRPZaAYO39ej5dIiSOe7oa5VDWaJmzEG6FZqH21n9L6ezNobYH
 nUbYcCYjf1EGv1llbHB5b42BmIvhiP9slb4qk1EbtvFH39ZHkz67TZWhjOL/wQShCLahHqhdCG5
 G3txzM9CyANMF1643BgQjMhKiRvB+y8ksMf4JP+WRjjoQLqEPdzyTeRh9UiydH3gQYUPsEDSG1m
 ajT0062QSTjJR6/vUE+wzEnOg7tIDuuMIFott+XqevT+TQRloaLZPCfIEwq20N/MMOf1qByJiSz
 CFITkli9LUACwcNsJmScW/iXp6LbRn+DxbLCBwa2QlusEDR67y9qt3pWCS2X+au9LVvnfMm+qVf
 /6hOSelL35lRmrTMazO5epFaw132GEJTK8IL4GQlyLvAO+tdvw47Xd9uxMsNIRK4mxybSuNb8PJ
 25HWl+DWBJ5/BqYy/7A==
X-Proofpoint-GUID: qhYROfjcUsdpnhQDtpXNAp-nrM2atfOM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

On 12/17/26 11:08 AM, Dmitry Baryshkov wrote:
> The string detection sets the test brightness through
> wled4_set_brightness(). On WLED5 that writes to unrelated registers and
> the detection runs with whatever brightness has been programmed before.
> 
> Use the per-version callback. A WLED5 brightness write also only takes
> effect once the module sync bit is toggled, which so far was done by
> wled_update_status() alone. Toggle it in wled5_set_brightness() instead,
> so that every caller of the callback gets the new value.
> 
> The detection runs at probe, before the brightness is read back, and
> restores a brightness of 0. wled5_set_brightness() raised any value
> below 0.1% to that limit, so the module would be left lit and the
> backlight registered with that brightness instead of the default one.
> Clamp only non-zero values, as wled4_set_brightness() does.
> 
> Fixes: 62a1d3f623ac ("backlight: qcom-wled: Add support for WLED5 peripheral that is present on PM8150L PMICs")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
