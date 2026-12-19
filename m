Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797703237;
	b=DpB4lr9JDm3moq7bWnVB37M3/zAtzUO409fiSnkA10N+5iTfT4BaK9O2UH9u5Cx/JQKG
	 vNPE7Fbm61C21nRAo8rmZ+VlefADqXhny0m860Am+oFQ8pXrkHwzlAnolk0vUdFXSzykB
	 SZOXevC+TYm3oGCz7ptgBumt6iTcP+wf9I2gWBXTB9XM7vVcWKFm56cZEfkmjUw2Rq6RG
	 d/n4uqk6vBpzypWRkUfDAwthk8MXCwVF9jfZCUilyB/GfUXmUhBM2Lkbgob3qTOu+/Ppy
	 V3QU85jixFm01u2jB1LdROg4PedYZoR76zDPPxW/Bl0DFlEc7OIYhgu3qnyaLMB1K+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703237;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=MCtP2HWcmRfJn6/4tQNdJIsoxbvN43gCg0hsxutiLFk=;
	b=ZVZA35xVE5l08ueAAyUc2G1u6wrIFQZ059u7YUlqn2rN6azebbYDtbBoYw7gIzlNarJD
	 IkqOqpnfdZaDB0W1SRnf0XH19gMIK0yDXZXG/kZQVYKxoS5pCMnrl+K+F6h1Zg8fjLGJ3
	 HfogS1ZKiJ3HXDWby5HYDq3FArQu8zAyXR04F8lKqq48QiAQKpcxQGbFlQaaDIrRe6yaS
	 vu9Rf5DI7IiZf3s32UB1L2MaG2964dedhtTcor2CqAZlvD3Ab+qEZZ1w9EWFhSum9mqVO
	 HZ6G/j9G96kGLf5MZQT0fTPnvyvpzHjXJXfxBuCJMyfL0KIHI3RHLoMtH2n99clexhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=MPD7CYlF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.33
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010033.outbound.protection.outlook.com [52.103.10.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794D7606A332;
	Sat, 19 Dec 2026 18:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 794D7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=MPD7CYlF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l9AYiWNnK0Sptjv/jr8iZlnJU0Erku1h6S/SWaOCNo4pgjixL5hVF5APs7BcOO2NgSWuadzHvUJ2BN5notHaQvyiJgkSHC6n48Cidb8X5qqcBPZ+cEkmbwBBj5a0eqjhywzAS/938wVFurlcWFJvTjYG0hWyDmZqnSCSgZIOfNKCjYZ/5RktF9AiwX9sIHhRbPCEf1go8jnW2Mf49rUjKyfY5gAOq6zPrXTK6twcZNea3bTbSuF5zLZAsXxg4dDZNYFr4TFJqbm+mrW2VyQ3vnkFHaDYoRTZjV7vR+pI9i9bCoCph0Ycdixfxk1QvXInSQMW/HJ4TYeDbtWGQKqGtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MCtP2HWcmRfJn6/4tQNdJIsoxbvN43gCg0hsxutiLFk=;
 b=ssrE90NhFh3FbqWMfIjBKjMzZREjWHZpN5psNPKFJpDwrf8sK8U0C7+l5P5DAQC4ccbzF0EdtDWA9CH0pP2+yT2BXOoMJIwdj06W58IJV7LTI/y5hjKO5p1RNo2wBI3t3fFMcZbczM1wMLqCGcPfXyNJKpM3FacYc9I8MM4dIRGq54n5yid9gZlPCsKl/F+HPirB23j0FwymeZaDIvciqF0Fdmw5L9I10+nNKVE8nM1j4D+JVdEJ1N8wMxgwJ5pgJHNu/MWAKEwiFj09U+7lB0u9P+1kdhiMVgXdQQgMOfxGeu/k4ZRm6M+fXzg4pRQf9wk4Uf6lwORGr5jCUj4xTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MCtP2HWcmRfJn6/4tQNdJIsoxbvN43gCg0hsxutiLFk=;
 b=MPD7CYlFsOZkh/UJRIIJkA4SRjdpeiC8nEhmAZXx/VYMCtfpR+YBrMPAr8+mB1qk4qI4yezSysD/Zg6rNw8AFevxPcLNHqjYcRaoIUAmXURnwJQ+0o6k9w43Nw1owoQbl6g/mXfmnhNmMF+bShq+zr4NlonTfkY1KR8Swu+lHe2wEhpjcl7y2xtxPfDF0o2B4P2j7/X6jbkt/KTKEPrcRWkcWosp1wgzATxjGz1ia8JXpMlOwUNwUaPCjjixPExCLqicFpW/zHZQQrLj4vDyId+dZZA8Eq5QKj81nt1f4WWRBd96eeKe4Vo2sI/xlvp1WS8l7sAlDWZSpljPR9M/UA==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by SA3PR02MB9327.namprd02.prod.outlook.com (2603:10b6:806:31d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sat, 19 Dec
 2026 18:00:35 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0709.015; Sat, 19 Dec 2026
 18:00:35 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Mukesh R <mrathor@linux.microsoft.com>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
CC: "haiyangz@microsoft.com" <haiyangz@microsoft.com>, "wei.liu@kernel.org"
	<wei.liu@kernel.org>, "decui@microsoft.com" <decui@microsoft.com>,
	"kameroncarr@linux.microsoft.com" <kameroncarr@linux.microsoft.com>
Subject: RE: [PATCH V1 3/3] x86/hyperv: Handle hypercall timeouts on hw
 confidential VMs
Thread-Topic: [PATCH V1 3/3] x86/hyperv: Handle hypercall timeouts on hw
 confidential VMs
Thread-Index: AQHdjarkOTPWnO7FOUGbvKXZu3oD37dkqlkA
Date: Sat, 19 Dec 2026 18:00:35 +0000
Message-ID:
 <MN2PR02MB68638F31860EB054993593C5D45B2@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261216221443.1983133-1-mrathor@linux.microsoft.com>
 <20261216221443.1983133-4-mrathor@linux.microsoft.com>
In-Reply-To: <20261216221443.1983133-4-mrathor@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|SA3PR02MB9327:EE_
x-ms-office365-filtering-correlation-id: 6a933dbc-e564-4529-817b-08df5df9fb41
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|15080799012|8060799015|19110799012|13091999003|8062599012|31061999003|25010399006|24021099003|12121999013|37011999003|41001999006|12091999003|40105399003|440099028|3412199025|102099032;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?vaLm7Mt97TEJpyy9sj28KESqPMpQQYGTYRPvwEw7cLY3wkxBMy/sn6qKhHf+?=
 =?us-ascii?Q?sXVAqTc93GLB5A1i/fzkscP+npIZV56tcyyUNkxmi2/dUQTJlbim81fg78ZS?=
 =?us-ascii?Q?wgcnO7c9H8MgVeNiSUMayuR0c9ZK69q1nZ+r7AOmJYfN+hebyBo6dYduDN1S?=
 =?us-ascii?Q?WX0je5i5GSeXjooasgrv3l55juy3GyYAze4yMLaXBKAOtFGExoFcCTHauJrz?=
 =?us-ascii?Q?3sD9cZd555tedMFGjYlxXz4BzA1OuvkFtK4qwsqQkscOn/oQ2QGCHUsYEPdQ?=
 =?us-ascii?Q?WYDRNQoJ/93cBrbsIshTJ2zdF5FVec5u/4VZM3/GQ479b3/enrBfwqbSBShT?=
 =?us-ascii?Q?3xvio3d7b7Y6tTcSS0LJVEoFT3zPeAL1vYesjPBMpk5Z/OkSdVe2WNxQ7saP?=
 =?us-ascii?Q?OVm7DY86NMDdpaVYyRMVBRctgqr2QKMgvCJKtMdIvT7UM9oIR0PzXP/tPnxu?=
 =?us-ascii?Q?8DZtFpRuhOpEPSHxpiuQ6jR0C8TwPzmi57kxxtxUzVRcZuOuFNCaRVrJpBbv?=
 =?us-ascii?Q?DFjLyyzfA5VlVr5TRzG/L1EdmQgMZhigbQc7IIzi8z/LBpUU2nVLwSywUX9q?=
 =?us-ascii?Q?arD6SvKJ5VY+Rie9nbVh4qKAPudfuTRkgaWzj2fjSoK2K3Uk6rfIIIbqtj1X?=
 =?us-ascii?Q?lIUwOQigB5r5BOmW5PCPdysL3u47zXKA3ufcGlDKVrajGRDlhTdsVn4d21kT?=
 =?us-ascii?Q?PL7VHBy6hvlj6BWbUH9JwgEaaqBi47bX73H35cyh3puPLhV52iyg7sawTfH7?=
 =?us-ascii?Q?ACUTU9aHZfjEs8Qz+5YqHm3M9eXFOtDhld1JpTBP9Cn38ZQ16/pOzwdkI/sQ?=
 =?us-ascii?Q?ZRRLbGuLFERAYC2XHLzByBQvDl/na9Q8gTg5BvCtCKB2mVS75g4DYfnx+SLx?=
 =?us-ascii?Q?D3YPJlmZOS9LfR0kRuItU93y59W8oG0MfxlrE1g+TyYaV2zDsPSPhy2asa+Z?=
 =?us-ascii?Q?uA+aMJkILvcXCltWkl/PD4m7ZbaHkl/BJYYbnLTAQl5O60IM/XasFsBkwHhK?=
 =?us-ascii?Q?UkVwo4aiipODqHBvuzbzB+55gHJz+ctookYe2MGdRRq1iIg+1j/aYvdzYO1V?=
 =?us-ascii?Q?H99dV1hyei0eFd/a55t4snTjpb91onMtu/gES/zlMKHYdIDlvq0=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?SQo/DqY9ddJk7nD8okzMlvzPmOnDIhpzE2ngJCrGg8RxdnooHfZI2Q+yehGs?=
 =?us-ascii?Q?t7OCcfdhue7696um3incAtujOnVeBGiGmjUeE1GlO0wGLGT+2lKNRkFJ2dRL?=
 =?us-ascii?Q?bMymBBs+SLfnVho5Ui+FJ597t0wDiTeht6RtTyjR/D1arM/AYif+/mnNmpic?=
 =?us-ascii?Q?66U6VLrrTCP113EhsFeXKzOK0xXKGOF7wEc0739WE5QOHVG7/AuSf1E6ZMOI?=
 =?us-ascii?Q?bGw7DcPUzSAkj/Oy63Ov4wq8Q6pLTKPneAqH8C4sSupPzxRksi2jptsgBtB2?=
 =?us-ascii?Q?KFWG1N/aMk8ScYEW0r+dqGuIugW2cJi/PbVptF4wtASVUiXP0Lf303C2B1DA?=
 =?us-ascii?Q?seLGxxT9OICdMh0xBi6dF3WFQTpW5cQLUIKNeQK0ivDi4BY1+D6k3fELIF42?=
 =?us-ascii?Q?1BX1iWJ4qvq9ZvkgglxIBxBYwcZPMfDSP1pQ4rIWdeNLZF2cl0VV3Q7Gfqd5?=
 =?us-ascii?Q?ZNC4ZcPrShEtJtQwrCUEGNi7aFXwtn+hrrVZT9FqFbkFuQy0T+t0B2SjoDbC?=
 =?us-ascii?Q?yb4vRUtl9HxVxwm/GosdAqoyxXWa9ja7+3wh/n/SS9MXhMR9moJwHJsA939C?=
 =?us-ascii?Q?d0nINzCY0s5IfRlEXyU3Yl0P5x/VY88cGRw2pj3mSvrDlAunn1yAdNXJKNbZ?=
 =?us-ascii?Q?DdU7mhCjoQb/Ciq6L36zZgdpztik1wd0VZkRFVPwVF3WANHfetzsygFfT6AB?=
 =?us-ascii?Q?77T0SmI19yHkPnqE7m0D0TQ4oqadCHewud1GcVp6dvUPEmYnuVDPoX2Q2FBh?=
 =?us-ascii?Q?Rn0RQ1904/JXINgeLk1bL+jaVSk2Qv3gFBlkdHEC1Ape5/ILYZL5PMaPeWsK?=
 =?us-ascii?Q?xcYS9FonGMLUPHySmiGwU8IyYRhlEbND3OKqoW4nBu3iHpd1QlPKPsNwgsa0?=
 =?us-ascii?Q?vrCnzKXCR2Eum6OjiEWuBEVGobIezg3g7+SX5lOWzr7o5YI1Ke+RRsIZM+ZL?=
 =?us-ascii?Q?kdX1UsBaLG90xUoUW/PD1I2ZCT8ZfVitnXmUH1dZJ61hsXdrTdxSASO7bPvf?=
 =?us-ascii?Q?Mn9am0PSrVlsZj7O9JxFI9nZsLkwXNnyyVP0o+7+vfAOSvYomCYG41y08TBH?=
 =?us-ascii?Q?hQiZH/mB7aB3YHcWgjKrciv7wAGwI8/HugVXRZwmoaAgSXf4l4ZmCKDRzn8+?=
 =?us-ascii?Q?e91N2yP9fzCp545shI+fB/RT1L+swVr1fCUQxZ0Qk4Ww1NuQ5V0k/E0d4/aX?=
 =?us-ascii?Q?avVYcgXsQOFGeRjTLIpxG43+khgXl+/yNSRu4ZoqTR8j0F1ukkuQgywVMywq?=
 =?us-ascii?Q?2FsKBVtLEAm6JgNsHMrz1S0jOYleqmVXVEEp0cfCwRWdOrxu9JXNJZkfbGEd?=
 =?us-ascii?Q?dyuaLE0uvuW7n7Et+BLZoTe+nmVb8Zp7ILOoWsxWLNKB1OJHC+xKlazhsUWX?=
 =?us-ascii?Q?P3w2puU=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN2PR02MB6863.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a933dbc-e564-4529-817b-08df5df9fb41
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 18:00:35.3001
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR02MB9327

From: Mukesh R <mrathor@linux.microsoft.com> Sent: Wednesday, December 16, =
2026 2:15 PM
>=20
> On Hyperv when running on hw enabled confidential computing like TDX/SNP,
> any hypercall can return with a timeout. In that case the hypercall must
> be re-issued. If it is a repeat hypercall, then the caller is expected
> to adjust the repeat start index in the input control parameter. Note,
> this does not apply when running with paravisors. A paravisor will never
> return with timeouts.
>=20
> Easiest is to modify the bottom most leaf function to handle the
> timeouts with special handling for repeat hypercalls.

Sashiko is right that hv_ghcb_hypercall() also needs the looping to handle
timeouts. vmbus_set_event() and hv_post_message() are both special
cases that must go directly to the hypervisor even when a paravisor is
present. hv_ghcb_hypercall() is invoked directly in these two cases rather
than having hv_do_hypercall() figure out on every runtime invocation
whether it's one of the special cases. It's ugly code, but not much else
can be done given the funky requirements of Hyper-V with a paravisor.

On the flip side, it's hard to imagine that either of these two hypercalls
would ever hit the hypervisor limit and return a timeout. They both
should be fast. But for completeness, hv_ghcb_hypercall() should
probably loop like the others.

While Sashiko has a point about unbounded retry loops with interrupts
disabled, I'm ambivalent about changing it. Could certainly add some
validation of the rep counts to ensure progress is being made, and that
Hyper-V returns valid completion counts. But just getting stuck in a loop
because of a malicious Hyper-V isn't part of the threat model for a CoCo
VM. There are lots of ways a malicious Hyper-V can hang the guest.

Requiring that rep hypercalls do all iterations while interrupts are disabl=
ed
is probably not desirable, but changing that is outside the scope of this
patch set. In the past, I've thought about how to fix it, but it's not clea=
r to
me that doing so provides any real benefit. And as you've noted elsewhere,
the watchdog timer is orders of magnitude longer than any hypercall
should take under any circumstances, so there's no value in petting
the watchdog in the retry loop.

>=20
> Fixes: d6e0228d265f ("x86/hyperv: Support hypercalls for fully enlightene=
d TDX guests")
> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
> Reviewed-by: Roman Kisel <vdso@mailbox.org>
> ---
>  arch/x86/hyperv/ivm.c          | 54 ++++++++++++++++++++++++++--------
>  include/asm-generic/mshyperv.h | 12 ++++++++
>  2 files changed, 53 insertions(+), 13 deletions(-)
>=20
> diff --git a/arch/x86/hyperv/ivm.c b/arch/x86/hyperv/ivm.c
> index 87857b2b2fdb..9c8316a9a00d 100644
> --- a/arch/x86/hyperv/ivm.c
> +++ b/arch/x86/hyperv/ivm.c
> @@ -298,7 +298,7 @@ int hv_snp_boot_ap(u32 apic_id, unsigned long start_i=
p, unsigned int cpu)
>  		__get_free_page(GFP_KERNEL | __GFP_ZERO);
>  	struct sev_es_save_area *cur_vmsa;
>  	struct desc_ptr gdtr;
> -	u64 ret, retry =3D 5;
> +	u64 ret;
>  	struct hv_enable_vp_vtl *start_vp_input;
>  	unsigned long flags;
>  	int vp_index;
> @@ -362,10 +362,7 @@ int hv_snp_boot_ap(u32 apic_id, unsigned long start_=
ip, unsigned int cpu)
>  	start_vp_input->target_vtl.target_vtl =3D ms_hyperv.vtl;
>  	*(u64 *)&start_vp_input->vp_context =3D __pa(vmsa) | 1;
>=20
> -	do {
> -		ret =3D hv_do_hypercall(HVCALL_START_VP,
> -				      start_vp_input, NULL);
> -	} while (hv_result(ret) =3D=3D HV_STATUS_TIMEOUT && retry--);
> +	ret =3D hv_do_hypercall(HVCALL_START_VP, start_vp_input, NULL);
>=20
>  	local_irq_restore(flags);
>=20
> @@ -389,12 +386,26 @@ int hv_snp_boot_ap(u32 apic_id, unsigned long start=
_ip, unsigned int cpu)
>  u64 hv_snp_hypercall(u64 control, u64 param1, u64 param2)
>  {
>  	u64 hv_status;
> +	bool rep_hcall =3D !!hv_repcount(control);
>=20
> -	register u64 __r8 asm("r8") =3D param2;
> -	asm volatile("vmmcall"
> -		     : "=3Da" (hv_status),
> -		       "+c" (control), "+d" (param1), "+r" (__r8)
> -		     : : "cc", "memory", "r9", "r10", "r11");
> +	for (;;) {
> +		register u64 __r8 asm("r8") =3D param2;
> +		asm volatile("vmmcall"
> +			     : "=3Da" (hv_status),
> +			       "+c" (control), "+d" (param1), "+r" (__r8)
> +			     : : "cc", "memory", "r9", "r10", "r11");
> +
> +		if (!hv_result_timeout(hv_status))
> +			break;
> +
> +		if (rep_hcall) {
> +			u16 rep_comp =3D hv_repcomp(hv_status);
> +
> +			control &=3D ~HV_HYPERCALL_REP_START_MASK;
> +			control |=3D
> +				(u64)rep_comp << HV_HYPERCALL_REP_START_OFFSET;
> +		}
> +	}
>=20
>  	return hv_status;
>  }
> @@ -438,15 +449,32 @@ static void hv_tdx_msr_read(u64 msr, u64 *val)
>=20
>  u64 hv_tdx_hypercall(u64 control, u64 param1, u64 param2)
>  {
> +	u64 hv_status;
> +	bool rep_hcall =3D !!hv_repcount(control);
>  	struct tdx_module_args args =3D { };
>=20
> -	args.r10 =3D control;
>  	args.rdx =3D param1;
>  	args.r8  =3D param2;
>=20
> -	(void)__tdx_hypercall(&args);
> +	for (;;) {
> +		args.r10 =3D control;

Because of the change from the previous version of this patch, you
evidently got information that it's not necessary to refresh the values
in args.rdx and args.r8. I don't have any knowledge one way or the other.

> +
> +		(void)__tdx_hypercall(&args);

I do wonder about ignoring the return value here. I don't
know the TDX hypercall mechanism well enough to know if there
can be an error in the TDX call transport mechanism that would
be returned without updating args.r11 (which must be done
by Hyper-V). Most other callers of __tdx_hypercall() check the
return value, so not checking here seems a bit suspicious.

Michael

> +		hv_status =3D args.r11;
>=20
> -	return args.r11;
> +		if (!hv_result_timeout(hv_status))
> +			break;
> +
> +		if (rep_hcall) {
> +			u16 rep_comp =3D hv_repcomp(hv_status);
> +
> +			control &=3D ~HV_HYPERCALL_REP_START_MASK;
> +			control |=3D
> +				(u64)rep_comp << HV_HYPERCALL_REP_START_OFFSET;
> +		}
> +	}
> +
> +	return hv_status;
>  }
>=20
>  #else
> diff --git a/include/asm-generic/mshyperv.h b/include/asm-generic/mshyper=
v.h
> index 279db07aefe1..b2cc84a18eee 100644
> --- a/include/asm-generic/mshyperv.h
> +++ b/include/asm-generic/mshyperv.h
> @@ -122,6 +122,11 @@ static inline bool hv_result_success(u64 status)
>  	return hv_result(status) =3D=3D HV_STATUS_SUCCESS;
>  }
>=20
> +static inline bool hv_result_timeout(u64 status)
> +{
> +	return hv_result(status) =3D=3D HV_STATUS_TIMEOUT;
> +}
> +
>  static inline unsigned int hv_repcomp(u64 status)
>  {
>  	/* Bits [43:32] of status have 'Reps completed' data. */
> @@ -129,6 +134,13 @@ static inline unsigned int hv_repcomp(u64 status)
>  			 HV_HYPERCALL_REP_COMP_OFFSET;
>  }
>=20
> +static inline unsigned int hv_repcount(u64 control)
> +{
> +	/* Bits [43:32] of input control have 'Reps count' data. */
> +	return (control & HV_HYPERCALL_REP_COUNT_MASK) >>
> +					HV_HYPERCALL_REP_COUNT_OFFSET;
> +}
> +
>  /*
>   * Rep hypercalls. Callers of this functions are supposed to ensure that
>   * rep_count, varhead_size, and rep_start comply with Hyper-V hypercall
> --
> 2.51.2.vfs.0.1
>=20

