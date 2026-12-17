Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502164;
	b=Rps77GeIoy67NI9nfWMWazWtT4YJ5dJpr+fByytdcRtXQT4BlbO8b2BMMgRjBVY+ZE6k
	 d64q6j6Cv+N3Me3KWOeknnUaaP3lQirupT4ABxGApgXxOTWpx8FubEeq8697CJAGEALzx
	 UGifj8s4XArtXffl98e2ZJaWhJouJH7LcLQW5txLp6cJhn9tjzU02H2H8sNzFmHqrxck+
	 fwu+MY78OVP5jk61UYhF59uzbHbjv6jtV7sXN8arb0T6XGjzAhmlCPJ9nnlgXvEsMS/2x
	 2TadXMdLy1jWt5D9xcyyjY0jbwvu6zd5oTznA14Btzwgc6LQo+o8HRoWLtBRaUo2BGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502164;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
	b=u12PsIwo3MHoMYNMWlYi4XFfg3C2XF9tkpQK+hAx1K0IC1oAtcnxIpU5PU3Rw45BZJnQ
	 IgAO5OtOUTtkhJ03byXHjJuyI8VNVqiMWp1/zwPr/1RPhGOaJZYJK3BFwmzVCL+6SLo/k
	 f6bsqmLT8povuX4+8DuspPipNvVJzBA+uNEvpW2ifb8FqTA6/DLU0KNnhMFaYoO7/2qMF
	 E7e/BUCCQKASUnTNSyHTMYjr3p0drFjKu9VabQxH+se8dXjEl2mW/MUrRl3Pd2a5xBsS4
	 Uw5QYqwbCUHcv1kK/umDsJwpz4FZSgeoNK4MokVzyDAdRstoeIa8QOTHnkmTjU9+PJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DSj4/Y4H";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZZtHn3T7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5761C606A6AA
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5761C606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DSj4/Y4H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZZtHn3T7
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9ANle1013561
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=; b=DSj4/Y4H5X2iSdgo
	2CLDcDtkBgRlWEtezG3WN7SsOHfsFCBMoO3XHBFamzHMGGr4lQEP0ZKVmVL4FR3Q
	MIZt5FnDSK53a7kmTZSWujLPuJfaF+t2jcC3UKcyhs81tMnAqBy1/xxF8mK4Jzbv
	2PrdBOQ2Zf7K9zWZav9sIOaNhIxeCRxBgRjI/1xmeDk9GnSrfhSvKGyt+39g1OfE
	WEuYWYjXaonySa4qpKfR4Vek3rfuZIdB1j0EZJb2MQ2VltcMlDMafV0zZe1ZOwnr
	V0ceEEMbuy++FkSLLKI8hfk+1zfU6/x/mOLmJtg2qkcfMi7tw93sqweorZN24HrE
	fpdAtw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcveg7na-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:23 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2373e9b4so69390685a.1
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 02:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502163; x=1798106963; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
        b=ZZtHn3T7hUh03iH9wRnRmFu4ylSY9jamBAt1woUXJEqUJAOzwp3HUiZL0uquw4qyTP
         kpOC4l9JLE1DVzTtYt5W5B7kfplCdu+R7yA6BJS6/ndKM4qI1OU5KmZ2rWU4/mAD42QS
         hCwGfwbzOjdSEoACjVa9rQuWZ7x25LeNSVPqrkyldJop/nRpQJqGvkrfeFswOS4WHAlc
         QnWU60J51rcxBjEr3TVh3dp1GwC6EZp8tfADiKkc2vkFa+xgyrg1jYwFHUKYGIc1LS1Y
         3qcnCIsd4c45fWgKy8ydQLBYdrGiHWaI+ZTPGYcL1fDdJXduLtyE6zUNWw2qezC834c8
         6Bhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502163; x=1798106963;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
        b=lwqLf6A82yHyyVoHzCyNvop2ylOLrRCtk3THC2hzVZyjOrYVQzDsODFWbisLfo6vHm
         16TQcBAsmdRtyNr+jy60WlkUgkd3kpldrJS64gAn4gPifaVtb/cL2p3B/+vFAEfPZ4yB
         pp234ttliTiO8hQN169Dr3n/iFhJWB7pQfIgkmfgskSwwCZmy1YHzQFVtMpJeyhnsn0M
         /86dpMqszV8YxoMu2WtKUC5kI9BXdEi6nE30yLhTGitzcigqpW8RKiJKnLUQ2Txs+jo8
         gAgqZtgi7BXkeB8wFws2PprO7D2Sdx1pOKzt1L21+Cfuuw6L6mlzWjYpYSB7hMEa+8z4
         iVcw==
X-Forwarded-Encrypted: i=1; AL+hErGDq108m/11MTaL1KHvoYWrk2fBkoEvlTySeNyGJGPwqJhRWKsOwMf2+RT3vDadSIiAVo4JFwZ0Vrk4oA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE8TTz/w2PuQRYfKbC/HbFQLqgcBkGjAfos8OlJ/8NRMcV60CeD
	WSD6UFH9flLk4CmyFIrlCujbL6a0+J6VGDE93Hw69YC4HyltDvmVJuyj5CLbTeayjB/FMDW4yna
	IaTuXqgkfiPZugsOrudjlfLxLcZQO/fxQlmMtXS8mzALQH9YGdk5PuThNxcr/JvaYzQ==
X-Gm-Gg: AZFdTZdZO/NKRs/y67aBLIrZhNlJJFBAxmNYDd1rzUymxWPB+1BQ4Rw0uJ5spjAvSf7
	C9yGOFXGKBnwqncyRyWx8b0H0pimp+LV7/YgnG0jzyYpxwDfSzE63Q8PXzIibMTlpUQbhWJN+aE
	qOnI+pufi0gXjfB0x2gBHtxl3husR0O9bJpJGHfWCpA9l+dmc8xqyTJ942pWaJ4RHaTvQ5Lb3Zs
	lW0mnc1/eynOAoNgB//Sarv7PGnkRy9QIa3lfFYVPje10VbeCZBD45u/rIWpM+747ujWDjrttBY
	NdNyUfi/NP9N7JwSZoplCbEXWWZFXMhTl01YMzlxKzX3nUrHLsfBxrGgfNGr3ANAEjd1UbsZ9J/
	SBuKe+l5KrVsUZ5DTiSUL/m0rLDyoIu73l5i5CHkhh1FiwkrbgZuY9CRLzIdrIdCnnMrJ0s/M2+
	RjiVTtbqCZiL41MNfHdsuqH6WWmvu6j1chbP2UNMwbdmrSgyKCdNwdMYTyRP3A2hKMstk83VRg
X-Received: by 2002:a05:620a:4083:b0:94b:fe90:86ab with SMTP id af79cd13be357-94f0ea77d6bmr222649885a.7.1797502162690;
        Thu, 17 Dec 2026 02:09:22 -0800 (PST)
X-Received: by 2002:a05:620a:4083:b0:94b:fe90:86ab with SMTP id af79cd13be357-94f0ea77d6bmr222644485a.7.1797502162183;
        Thu, 17 Dec 2026 02:09:22 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:20 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:02 +0200
Subject: [PATCH v3 6/7] arm64: dts: qcom: sm8150: add MDSS reset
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
Message-Id: <20261217-sm8150-display-card-v3-6-19c16f1f2afe@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=922;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=7Ha6ZUJgTdpjTWQV/iyxV1r5GbJunwW8JqkvzZYGBsc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bylsPKc7YtfsjM321vvyNzwlX9bNUFRy4KXoqc9qryt
 mBFmX9EJ6MxCwMjF4OsmCKLT0HL1JhNyWEfdkythxnEygQyhYGLUwAmsqWQ/X9SUv2hsOhj89RU
 I8oV7jcHf3pwzL7qhaJRwsmKzcmZm7mifylx7ckOTg/LVF46jXV+V5/6t5aozW+u/9er3LAqSGF
 3RmRpUNMcli/2pdlX8uxzerv3VIcoiK/sjHtT7u+mu/LMPU/GRM3zxvfd5lVOmD99sXWK9U27iP
 Q0rsl9wVUqhtJcnILTvLU7a6SaPD/67uQ+8G/z+pgagXPnKmrnr1xqPufmh6iXM79vZzzS1391k
 rX5hkepkiumq/O+nfZpvtFtkZs5DN0pjAnpwQaMoRYrejdpijyZptf3xMNa8G3j6iXfv79VOSmU
 krrcV+j83fT6tCzuZ+VX54hbrG+4pOg5O0HwU3bevv+qAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX8y0cJxwyaKJS
 Ey0JVcvqbRcrBEIA7eVakt3BEQYmdSOIPeBVq7FfFjGriB6o63RVEFzZ8i9XFkOs9kqcupR5bTH
 t2GSQVYakOANtLRz8eISraneJ6bP6po=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX0iyWZo16mXAH
 HAcBbBP2IRKhPVhL2EdbqdZbiUtaPFiYwHEt3D8ikz0Yc58skAmI9JmJXj1xBCfYQ9bo058ss0V
 l5obzfc2vjpfE739+AViSXhuWSV+2Qa0DlNfWgNvimGC2GQvpi0ObWwCPjhfMuukUSHPazDATaW
 RFreL3b8vOMG2PSRxkvxUTUp4dktDsVa2Hu28a9UznkWEf7znBvkeRV3IiJQsRCt1s9FC1vKsj7
 PY3tdzF7ubdZQmTw19vONg/cwuwXDnjoieyG9y2F0wFh7Dib8TuCMWA21kOqCVfmQwgq3YQMV/p
 ffKAJeE/HF8lIJIWoBx7c37TLVfmBilAqgKU1pr0gabjkXBXAWOececd6LzwUXrIfknk0Cj2bkW
 JgL1/YeqvUvraCzx5Ozsnpnny7uIQ5KpNzA6Chyx1+56e1lbLb0ALESL48ilqPdVmIxsAObLTvs
 8xlF1cvPu5KGjuHrvoA==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23b4d3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Bz10KyuN3JYNdhx7gBUA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: kH_5s2UaTRySjtbzGTJ4LMAelj19XBAd
X-Proofpoint-ORIG-GUID: kH_5s2UaTRySjtbzGTJ4LMAelj19XBAd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

The bootloader can leave the display running, as it does on the SM8150
HDK with the display card attached. Describe the MDSS reset so that the
driver can bring the hardware into a known state before using it.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index 5bf385abb1e6..d33846b7ace7 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -3832,6 +3832,7 @@ mdss: display-subsystem@ae00000 {
 
 			iommus = <&apps_smmu 0x800 0x420>;
 
+			resets = <&dispcc DISP_CC_MDSS_CORE_BCR>;
 			status = "disabled";
 
 			#address-cells = <2>;

-- 
2.47.3

