Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502160;
	b=gHUhfpkCEhHbwUaQ9yZPbjmoFpAnouI9MlTPOQHD1UESlk0cQQssNgw8sqZfNYGAM/mS
	 wfPK/51KjtH3hp5xuL8IkHuD9cUNUj/Qh31c4ytPYWYS1CwP+/+Wq91UaPKOEX08PQAuM
	 DoM5gaPRtrosocJO7FhDh3mFKyo8WcPT4pGmGbeFXdIyxZGAVSSB/c9GNc42wvT2X0zWf
	 8VbWZ/UYvfATF1QcOkC8n1QHvFTPvpk8A2vpSdJEfH3CB81pL+utMaaGn45/6isrX5qMF
	 MbYnYV/kIrNEtZ3ununVuJivsOs8kNHdo+jzAhpT2P/ylnq/S/FKNe80J97LfcHfCrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
	b=civOLKa3BezcoO05X6vox7+5kTyt7/PwBUGigha68izd1cSAAbCJpc6e38nJabHHPhSO
	 bwu9ipZ8x1eT7NbMZujez8cIrsrx2+hWNsfpkrahCduyr+fH9AeFlPt4Ys8orNorTBAge
	 cojD0XSQVyTibHxtSfwsHw7w5B5KWiIjvPqsfwHWO1Pm8tCeMrHYxV7Rle4eUbP3Ix1sx
	 +9Coyb0A2HB8wrIirsRwa2Okaot6PBXTYl22XagVh+bTjtG8ZQRlI3eyr/CSwa7S2Hz0c
	 3iYJgzhabZ8H03oSlRzSl3ZNWP8uDxc2M0xEpDTptX7H41Vvz7a9pIhp/g6UGJBbZYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqp58MMF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H6L0XuUa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C67BC606A33A
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C67BC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqp58MMF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H6L0XuUa
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9AMua1013558
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=; b=oqp58MMFZUKWqSJU
	UFwOTXC0BzqS9xBabBVLKDKc8GptUMsyEELs4v0LbRWZfzRz24+ThR6U9YnKfolY
	uxjfcWEB4qrdx2MVmKGPEWtrAn7ZbxAPC3M5PhiTQppIvvDPzH4qciLFstTnqFBO
	JFbvyGX1tTqj/Et4G5a7+01zmgQvqPN0rj2tPsLzT65fxcO6/njEnqauYLSplydf
	x66elJyZiMsR/Oikx6kQ440FQeWT9InYcwngulpJ1DiP8BAmLt5iHkrgDHqeYsS6
	8h1FGCCd9Ub3vKQFmyWADrQ2fLB/LFe8Sm0JZ+XGRMoESCgFCRR3j0TWgXZwX+lO
	O1KnSg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcveg7m8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:19 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c92342b0dso88026885a.2
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 02:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502158; x=1798106958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=H6L0XuUaGTIX8WgbfUAvFaVZXE9TQn4yQsXFzsABbY78WpEJzpKXJbfpC8XzcbRWvt
         Dojpr7xpaYXFChjui83QjB3MXllsfJTVwvIWmcojVnlGa2vLyXe6MvzAqkv/nAdFlxul
         K4r/V7LJXz0DjmJP9KH6J95aO3qDgLK6E/YzQK5T0djxq3G/YYx4ktqJvNFZWs1WvOqx
         k80KYyrmW7VrKl69jkZ6dT4rGibfKm7QpB5hcvv/KZmsyRC53fhWMOKSw5Q04Rt3NSvt
         y6X80HEtVF6zgUv6RvmvH49hLnlKBlA1r4fYpAVdR77cNgkQ4RRqbz0UsdkAE0KaqQ5d
         vRag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502158; x=1798106958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=k1gaMzMf8+/qOsjp0bHPk0BFwEY7rAVP28nrRg0tZYEL9vC+aYq9HZzlWDwXKDTLQe
         33ck12JC+5UUnDTaodor5kh23yi9pXcPkXhpf6hZFEAUkQ6umA+u5uwsgsskzKUoZYhB
         3IMi0Qz7UhiSD3S8oIQjp1aW3Fb7ND4fjgt2Sw1a8Tg0+iyNR3ktpMTzOPLMY2l23nAE
         hoYylJCk8KzyJ5hpV46R+niRMMCF5jFxzdqaOdw9o+Hhs+yLCXGDnh0DV3NelTcvvfVN
         zsgfYuZ7Qv6yGHaft8hf6YIkRSqjlmwnT7dIbqDCfswprYonSWOt4KaRmnJL5VE03Ce9
         ELbw==
X-Forwarded-Encrypted: i=1; AL+hErGDJSdx+PcJEJJ5xOBy1wMbHAifydKmYQYP3c6bwOFs97HHRv3c/roPN1cj23fIwcNPZaRaOJNt37ytGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHmLdyBS+MAiWwbJeW5gV37sfeXlU2tKGc4KAgy+FfM16wvmooL
	t3i33x0iiCLzk2C1aW4hCO0ch8jCMbljwq5ZVfPyOZrsv5UDlL/csrxZJndBOJAyWbTr016HOJG
	XYQDWXBiNtmy+Wb62pERcpruKk9iSfDpjfIQeNFb0TjDNjLwUY077Q6HGEJaqK/EOuA==
X-Gm-Gg: AZFdTZejdVQ68w+RdVZdgqTemS9k1ORHuXQknyc0f2M8q1/XtDfHf5yx8aAnbotcgBI
	WfvBhfuOGkuk+VjeW1ThVQSjFgTQxAJQqTu8AfXtLgJDFSGZYVAYyg8NBMvX4uVsCs5SCT7Y+v2
	VI3nVfNYCz8H8oexVlSLf8vzmh6ThX2CHz7I8jRiLqghWa3Wf7PSntQ8g+mgvkpsrS9xz4H7mqQ
	BDL5k+iZMnULvlSxQJKqXqcc9wgsD2+Nt2pja7bb2rrbL/qrR4jKLtpCEsHn96NqBLJYeAyUnPc
	yPvIiVhPydqRkN3qjdOtkjc7XZQTmMG6rRap0uTz91GHnm9yIiX2RWtwy9vLbREBDxJRfWluX7/
	nOMJI8C90lmh6kIlGBbtvjDUUqDADfc5Biqg/j+5EnbqSjDtpchOzO75A93oP99IsU3TuZeQhO9
	V9zlyyduDkZYZfStajBPL5D3ToUBFpNSm6xrb5ufGxmmKF+JMPh91bz5o/olsbbUF8p6MpNs5d
X-Received: by 2002:a05:620a:4002:b0:94c:8d50:b8ba with SMTP id af79cd13be357-94f12ba497fmr183621685a.71.1797502157923;
        Thu, 17 Dec 2026 02:09:17 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:94c:8d50:b8ba with SMTP id af79cd13be357-94f12ba497fmr183616385a.71.1797502157263;
        Thu, 17 Dec 2026 02:09:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:59 +0200
Subject: [PATCH v3 3/7] dt-bindings: mfd: qcom,spmi-pmic: add LCDB
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sm8150-display-card-v3-3-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=941;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bClCjUANdgTExybxvSVk38LxhiHJvTBw2gZJfaKrJQI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TBiI0H7+DOjTjsUr8/NO2YcrTzT9fDa67pE
 kHBsmIE/VaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wQAKCRCLPIo+Aiko
 1c9vB/9NgeE+ygFpxfPOO6ua+DIsN822lnRq/jeTL5/u/hFcsqrrn45MLiZUqAEr2rpB+JOsuuX
 JQ9uQEHsz04WO9kmSgOLgWYq3z91D2rutLqk/xRygCBHkspoogV7TlF8KIz9dcseorfpHwC0qSy
 6O4eNitd+6KsXh7iz+/XeHF+BrEvwKDTd7J46yyS9fD7ekUJpxcSFfAEpDutJLxYF51BnZNuUwC
 1MuAKRSjU/aJXBOh0LiK2xFgcHkq2Y8txnwhVWQ+3StgE03heIaKmfKtKUb5C+ycSes7rmi6Sdl
 aEHTvYfmmWJRBdBNQ14CGzGTvm0rxoOKER1E3fzydP3v33F0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX7IemMczDDBup
 l4PQop4HrWbJgH53Ih54Ffcvj6iPNzCJlLZmgu2qjE2PZpzdhHXB7vLdtYFifQABqRs4dj3zTyQ
 g/jsD5Lfsg3KKtzL+nKH8bLRfpCYxoY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXznvOKghiFcmW
 MhsRpHiLac82HUKBUUGh7fCMjbMAvpieSfLHfmUH8dHlhwRWWQw5plQHHuEHFmmFV3ZXmGM8VQr
 55MyH6IvhwonPlHMGWpRXxEnDQC2jXZEtr5RBo9WSpf2I1Iv/SnPrtmqypDl/kaQrTgMFkrt3hP
 w5mk9HehQEIj6pS2IpB0drK7skCS5t9AvUDrnx3Sx+9X59b49KDA13J172a6AjVi7P72NRKxUFl
 G8siwpNBugShE+VxwF2Moa0kp9QphCATgPJduL+/HI0NFbOhP0uG2UHu0zLcQ/kCh36bEIf3Gk/
 xvh17m34CorNbc8qlIYVnzPFmO91fAnkpJHFvNEK225bW//R7yrE15KonNWLvO1OtxAkKpCFXGk
 kCdR2KCUfzYoHMLQvDNbkw/2MotyAFWBr2YQbhdUfWVkXt4B1xkBXIFVOKlusAWGyGeaji7e8f9
 LWnOldacGsDx9tDw3jg==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23b4cf cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=h4akJDAI8n_uXVjRi4cA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: wTcWBt-qwsFHHmZGJhAdquFmutYeNi6n
X-Proofpoint-ORIG-GUID: wTcWBt-qwsFHHmZGJhAdquFmutYeNi6n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

Allow the LCDB regulator block as a child of the SPMI PMIC node.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..8f9beb283012 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -193,6 +193,10 @@ patternProperties:
     type: object
     $ref: /schemas/power/reset/qcom,pon.yaml#
 
+  "^regulator@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/regulator/qcom,pm8150l-lcdb.yaml#
+
   "^rtc@[0-9a-f]+$":
     type: object
     $ref: /schemas/rtc/qcom-pm8xxx-rtc.yaml#

-- 
2.47.3

