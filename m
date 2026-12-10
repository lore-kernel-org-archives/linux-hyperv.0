Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796867936;
	b=UFi7NszUfgafYUHGGiMp+9NT8B+gHakiGdSuiKdNv00BDijVeqZrLYbCs0aRoh1vaPpR
	 VrHPk4M7xWcy6j448qhAsGkloNBr6ZCoe7AI3qFP7Sh4Er1Pt8tgXEGfy+euC7atG2LIa
	 PKoIpXfPFc9C1LechpVG/6qnRJm7p6Qkc+Grbv3KdTRAY322IzLKGNcEKzB2VG4QFPKyp
	 IJyUx4UVKs3H71c5U7PTp/k152lLKiWXdlqKma7OZly4nmSs4ttD+thFpIKhonJEsHvL9
	 TR7VDg45MQ/+/GtCNwxqFqQ4P5Na3SkN+86QumFbGGfjabsJULHjPkGPrSAmZQDyQTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867936;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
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
	bh=v0JkO0/InlpWkKcHKHeRVaAe5s4Q2z/3bXsKS6Wpr+k=;
	b=bY74MciG029vKO+pqVMVpIrtiUYqDoVaUhGCQDHjfQ7Llx9tHiC9beXz6TmvPZ5yxT/p
	 cauAhXLFs6bDWy2+nuFwEFOoUvckLxN1qg+7C3ri83cnSkOC7XPG8BFXkUFYvMflmj66F
	 ece7zpHEct+tJDkIcwckBvhG2Fo1C8Up2uTFRy8DuhYZPSjLORSHQM131tHTb1Zu1O+CY
	 p3qGHuEUBOL4lncAe26QGslfQT4NfYdClpTtJ6NB+OUyduoH4/GxwYIFZ9Pp47m7ljZNH
	 7jK8s2djJIThupxGJGm84xjlB7kcphRtovfEZvInKAqM4pR9dO0vXvIozEVc/Nqc+fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="O7YXX/ag";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.19
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazolkn19010019.outbound.protection.outlook.com [52.103.13.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81140606A31A;
	Thu, 10 Dec 2026 01:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81140606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=O7YXX/ag
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rWoa1bAo0pOK9crbDPxOd9aEuX2T2HrKOn4qO7BOMQ+YzQVC33rAXlqykWInIJudt4V/PL02tbaEzAvpurG3pXwJaq5gvj7vAvhzS+PIWrCHBJMbb/dhWlidbS7cFUENv8zP1WUs7LNTEF/j/VC4TOdhyNjHXyFkZKOjy79bstiPsmP1pemACTLW+BZEsb9Xa7sZjVWZ9aKrfrLjHd/jaeVk1d9YuMdVXMEKKtCW310NYW2QNi2kPe5mBKISQvDILMDQ62kDE+ccnxTlkXTsMsVSMg+5PvaRvGL8xI/MTZeWT0oCJ1OpT8oiIF6aDpkounpseGtVBFpFj54sVxhcvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v0JkO0/InlpWkKcHKHeRVaAe5s4Q2z/3bXsKS6Wpr+k=;
 b=CmJxEuw1WnmK13m0TBiUtZOUYbbhQLj8crMiNEhtrNfqDhoMc3/+yujNQPApPEVSgzDPMxajkGo0UkhBTe/nIarbUPEqnPXz+pI2H7Sq3UcOQw2jcxPliXCkgeUiA3uyPxQZsExB3iHwQaiXlqmS4jGuHT3r5WcUE0BfIHHkfvY95TdKeHsW5h3tM9AOa6cBjeNv6rREJBgcJCiRTRkZ3xEw9CERNL1tzJ6V3lVAJyJfi2Gtdu+nSSQja4YAZ9tRs1olmBw1YcOmvMRtd7CjeHZfOKd21vTZ36hVK7BlHYBwswJFP0eAjjPLgkBrtJEcwkuhNi0BKjl4SKTXbAquXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v0JkO0/InlpWkKcHKHeRVaAe5s4Q2z/3bXsKS6Wpr+k=;
 b=O7YXX/agSE8p2x9K3apovL5ygu0ABUJ0DQQ/g7rhheayoZnxNh9QerehzI6F+AhLlQ/mWbeBY9+jOZ1Qy+HyWOjj3PIilPVXb3XCUmC9/usuiA50lz+rgMCajBnJlv4Rh2H+zzPprw5zbx9PNjRp9xvSRDNxNILDOgQVGS32v0hDEXTvwqCVgUCvj7iLJl2RteX0EcKC490Y3eI2wZzeybg/qghlaQvF84o4lMBNGKqI5gvWKH2jMnQvSwpbvOvmOggfHlQbkzKgA3DiVT2kBz1aJWMEDTgdSMYHVu2G9wUWXqUvr7DSsd10E+lUTazqgYoPP52esLLqhbllF7Lmzg==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by PH0PR02MB11653.namprd02.prod.outlook.com (2603:10b6:510:3bb::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 01:58:53 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 01:58:53 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Mukesh R <mrathor@linux.microsoft.com>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
CC: "haiyangz@microsoft.com" <haiyangz@microsoft.com>, "wei.liu@kernel.org"
	<wei.liu@kernel.org>, "decui@microsoft.com" <decui@microsoft.com>,
	"kameroncarr@linux.microsoft.com" <kameroncarr@linux.microsoft.com>
Subject: RE: [PATCH 2/3] Drivers: hv: Create REP_COUNT define
Thread-Topic: [PATCH 2/3] Drivers: hv: Create REP_COUNT define
Thread-Index: AQHdg5tmBALDWjak3U281JZoXifbGrdVjMog
Date: Thu, 10 Dec 2026 01:58:53 +0000
Message-ID:
 <MN2PR02MB6863142DEF50EFF2ECA8DC01D4542@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261204025836.3855312-1-mrathor@linux.microsoft.com>
 <20261204025836.3855312-3-mrathor@linux.microsoft.com>
In-Reply-To: <20261204025836.3855312-3-mrathor@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|PH0PR02MB11653:EE_
x-ms-office365-filtering-correlation-id: 37dac01b-252f-487b-0ec6-08df5661244e
x-ms-exchange-slblob-mailprops:
 AlkLxVwsndm0VyxXF8Qt58maZsxVls0aSc+Y86+dXwZ6bttcmJpSe9MFIXQcRQMLC2gkAq6/2sTuWYkEe3JexToNY5W4ly0pCCjkt5Y7DGR0MiWt/KZ/f273o+ClG2YXCGXBDmdDRskLHQnmOVqWKyEKVetGmbY72TT2Wey/O8NfdYyZS7xGzeRao6ZArsakEvWT3iIFrP26lnNpvcIkZ5PlFAjHSF3Ilt83mniwZ6mZSL185xR58a/ZVhz3k3a9w4NIamdd+FBW+WiDxVqst7tayiA+SfEcwRwkY/HqhmPvlPB2QrG66DZDHU34RUCV18AHNNLvO/728d/M/4/WWEtJyMVQ8dZ8a4KD6KkKcqdG66UuautbJ69jL76rq8EWuTpw1WQchJsaxqWIYWudkvnMhGP7l8z7ja24BytWPMtfi5kdaB9azfosnOYTjkhHmMLRTRNihAXfKcpafAB7Dgn41w/F5Zt5EnHpWRJUoZ9Gov4ImiNJF9VHeF3zMYpawd8jy4o8sQVOlDESSmM1RUmp8YTp4BmCLMRyiWCbLeUOSXSKo3eOxHNsVe6Yl7EuuFahj3p9N9gS4nDfUskJZVVXddRhp9cPcqxaE2Rnnmznq3T/Aifa0l3TP4rEF/RKZadIEiMtRnP63reP2SHDqRqdsIxkSYj63+IZMIU3xNmhxADwyttH7n/MwHeQ83/lO/ZUx0aW5yR9txUedKlG7ZZFp4ZQH62k84MDJN179OoBo24dBpzAuff+xuEv/CabUiXg+1UsX5CL6+BTfdnA9xQZ6/iq5tzi
x-microsoft-antispam:
 BCL:0;ARA:14566002|25010399006|51005399006|31061999003|19110799012|8060799015|24021099003|13091999003|8062599012|15080799012|37011999003|41001999006|40105399003|440099028|3412199025|102099032;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?6NkrhicOQh0csUaX8WjF4gcIRNvDcOyzlNthc5umxFQGHlik5uFSS9wTGz4d?=
 =?us-ascii?Q?SLRZYrQeGZ5wgFyGhFgqV4q9esxrpk8C+gXENwufnoWMBZS2++zmYemngDxR?=
 =?us-ascii?Q?hwbhkHm8rzv+etUZ10edaF36pdW0XVeKhUnqv5YDAWjRNgRXE4NdVb9OjDQn?=
 =?us-ascii?Q?+5pb63DitzWkD0h2awoxFFrV+aW4xFBkJFQQPYLVz3XbdM8pY6S+DDHLPOyF?=
 =?us-ascii?Q?BDWqZRvcbAii8pxCARXk/AHuhhckl0QrmvJQTnjlI9vzDUzNUiQYKksfl4zy?=
 =?us-ascii?Q?MPYT3i8ff7aIzgBzuOS7MsWo1P+iGDG3zkqlTEipnSwSiArNNV9WPePzu7ge?=
 =?us-ascii?Q?SZtR+vbWOcnp1CynORagN34bZsI/0Od1Js5Ox/FszUIlylYfaJ6uzVycXRi9?=
 =?us-ascii?Q?oWFRnNdw9BXZ0sAxOFBY0H7r+jLEnbr2Aps4VW9+kIqxIjSmniZLAB6PnkMu?=
 =?us-ascii?Q?Ej9l44epv2hXJcDGCwaiBsQnALbwaQeHOmdNrgRXmkiCuPuXzKMD/3BCl/HO?=
 =?us-ascii?Q?7nez+sBcPm2NjE6dMYDtBCmDzgDESEay6/v+kk2o6gOBHX/v2trElliOXeSP?=
 =?us-ascii?Q?cWX/25zdgpbpXE2k49W3JZsmzcSc18Vre1Li8RMKkVYvmAwnCmSUIsxg9NOw?=
 =?us-ascii?Q?bkIzrfrk1BqVkWA1CmRTBrGTQAXN04CZo0hPyPueI30lX7AbknAgQmHb2oJr?=
 =?us-ascii?Q?mTLDKWBZIOmSrARP0ibiEw+N9BK8IJmVb2k0ZhY9Q0/nd/nbrl0lLhhnstyA?=
 =?us-ascii?Q?e9YAv3mqT4PDyDgw0Tw9L1IoAr/xXQN388WSc4BQjkDEp91CUAA1+a9tPCZb?=
 =?us-ascii?Q?n832hgHCYSyylBTfBiji3MZPKW//TQdl6crPuQK82nkms/yShd83bgCmq3r/?=
 =?us-ascii?Q?H6OOjA+fDav/1cVHMZEaVW8fC06prl1b5ny5Gg+JNxAeNe8b52MBylV+89ve?=
 =?us-ascii?Q?IJFCA1TB0t3wzohnzjOCbnSNikEX7ZW7256+YoaAZqzOzpRjTB3oUl082LGp?=
 =?us-ascii?Q?/nRNSMIneIivntX58HimIahM3Ikj9t3RrYtbcGIubJxmhyE=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?pqxNI/kztqlLhjD1kzZ8brDk/av9LUWpraybdi4bPH2N1BnBtDKdFdHLSH/h?=
 =?us-ascii?Q?/tr7hI4icDBkWu1G+QqIPDbZRkCJSTaVv19IFKy2G65/nRtYqHRvs/wtHFb1?=
 =?us-ascii?Q?191aLpZBl/tV9/td/QpCdjYW9hs2qG+5QRjgELjzAyUbTdbLD79PX0jsX1mU?=
 =?us-ascii?Q?gp+YYt/by5NXMdOtNOyn5UC9+EweCblBtS/hBZ8qh8TIDjv3Zp24J0UgFFwr?=
 =?us-ascii?Q?1v+MUz34lOFhyX77fTno8j25cjXhGSDGBM2oLjhYqxENBfM/75Oa6PS7D7I2?=
 =?us-ascii?Q?NrmmxPe1IfH8NQnDwwQOrdaUCpUc1+qbiiudff5YEL2PrYqEuVirsu84cos/?=
 =?us-ascii?Q?T8cEWTLgQqn/ed2d9mRL058MEveKjh3F0yASO6moDztEAc4k3hnsbwtsAhKz?=
 =?us-ascii?Q?yv7ngYh0WHe+fd2Jez1AZRXJzB0skpMuOQRfK8rev80COCq2oGftv8WHBNnb?=
 =?us-ascii?Q?+ti2ayQ3eeKdXNEDvLzD7sprbinwJAt59aOJiKQQ5YHHHV4CcMYYZSdYq9z/?=
 =?us-ascii?Q?7phvsZd/Hzp5/EazP7ZeTaZA5fCigJPQHHwUND6bppBhfvfEq/i5AnRpIT9n?=
 =?us-ascii?Q?HbQ4Hh0/haqDsywF9/ZOobwMNsZDloTY4qemB7x5+L11Dex6uQNu0ggh0hNI?=
 =?us-ascii?Q?xd4bTmQrl2VzPbS6E7EAd28Cnx8ZfG59n7Hb947aF6VnDbSn48BdNKQZKyOu?=
 =?us-ascii?Q?96Xjy288Ok9zq00KjvcKGBfd8sOpfrYYZ2N50GmRWOr9EoP2a81SjwHTbpGC?=
 =?us-ascii?Q?RLmQJPjJdBWyXAq2n0FVVteWVh+0W5bjx90QygAgu65gJaMcW6qy2C8qlsul?=
 =?us-ascii?Q?qJRpW9cVdDdeJGo0OsO2re1Q/ai5jJIY2tN9uum/PUS37BRgWGEB5nMgeKeN?=
 =?us-ascii?Q?seZpo2uXFY0wAtYKvlOOG4jYSOM3rCbMLvRpvz0MN9fCveeXGrJn/joZFQRz?=
 =?us-ascii?Q?/VmhR9OUIJ+M0zHxUsXbzFFotQSGUL60T8BPGGZ2vU3rbPLrCyNiSHQokGoI?=
 =?us-ascii?Q?PRN19U+gtFhUeiOQ6C55qfKgqUsjxm5kKouhKY+P1BqvMM7wBZ4h3KzC1dk4?=
 =?us-ascii?Q?Zpkr27uYb/FtgttPMGhqTSUina2g8R1xIpP7BMeA3Brko8qGYgxchrG15F5w?=
 =?us-ascii?Q?aS87Y/H4xZRBW6zknhoybd/xtzmOQfZrlC86jnzbLwJunIi14dtSXGQrujqt?=
 =?us-ascii?Q?Bkh07OL+Wzxy0NLSiRLJ2gr0bcWtPzjReCAYBxjvGbvJEMa/xMY1NipeqBXR?=
 =?us-ascii?Q?foTwGorL1Lf9pDZBcFsGDhvQyvGYxewwyHLRut60uvZF95BVgvF+/aRCfLIE?=
 =?us-ascii?Q?7cZDrRUADMdz0GxjCGdp9FXUAXUa+++ohCoSJzHV37zK4dZmfp0v+X5Le45H?=
 =?us-ascii?Q?FbGZFJk=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 37dac01b-252f-487b-0ec6-08df5661244e
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 01:58:53.0776
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR02MB11653

From: Mukesh R <mrathor@linux.microsoft.com> Sent: Thursday, December 3, 20=
26 6:59 PM
>=20
> When a repeat hypercall completes, it returns completions as part of
> the status in bits 43-32, and HV_HYPERCALL_REP_COMP_MASK is used to
> extract and examine it. When issuing a hypercall, the actual repeat
> count is part of the input struct at same bits. However, the same
> COMP_MASK is used to set it. This maybe confusing for anyone reading
> the code. Add HV_HYPERCALL_REP_COUNT_MASK and use it for counts
> instead of REP_COMP.
>=20
> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>

Reviewed-by: Michael Kelley <mhklinux@outlook.com>

> ---
>  arch/x86/kvm/hyperv.c          | 2 +-
>  include/asm-generic/mshyperv.h | 2 +-
>  include/hyperv/hvgdk_mini.h    | 8 ++++++--
>  3 files changed, 8 insertions(+), 4 deletions(-)
>=20
> diff --git a/arch/x86/kvm/hyperv.c b/arch/x86/kvm/hyperv.c
> index 5d2e3617c952..ce40bb48016b 100644
> --- a/arch/x86/kvm/hyperv.c
> +++ b/arch/x86/kvm/hyperv.c
> @@ -2579,7 +2579,7 @@ int kvm_hv_hypercall(struct kvm_vcpu *vcpu)
>  	hc.code =3D hc.param & 0xffff;
>  	hc.var_cnt =3D (hc.param & HV_HYPERCALL_VARHEAD_MASK) >> HV_HYPERCALL_V=
ARHEAD_OFFSET;
>  	hc.fast =3D !!(hc.param & HV_HYPERCALL_FAST_BIT);
> -	hc.rep_cnt =3D (hc.param >> HV_HYPERCALL_REP_COMP_OFFSET) & 0xfff;
> +	hc.rep_cnt =3D (hc.param >> HV_HYPERCALL_REP_COUNT_OFFSET) & 0xfff;
>  	hc.rep_idx =3D (hc.param >> HV_HYPERCALL_REP_START_OFFSET) & 0xfff;
>  	hc.rep =3D !!(hc.rep_cnt || hc.rep_idx);
>=20
> diff --git a/include/asm-generic/mshyperv.h b/include/asm-generic/mshyper=
v.h
> index b9157ac8731c..9d4b4d1cdac3 100644
> --- a/include/asm-generic/mshyperv.h
> +++ b/include/asm-generic/mshyperv.h
> @@ -143,7 +143,7 @@ static inline u64 hv_do_rep_hypercall_ex(u16 code, u1=
6 rep_count,
>  	u16 rep_comp;
>=20
>  	control |=3D (u64)varhead_size << HV_HYPERCALL_VARHEAD_OFFSET;
> -	control |=3D (u64)rep_count << HV_HYPERCALL_REP_COMP_OFFSET;
> +	control |=3D (u64)rep_count << HV_HYPERCALL_REP_COUNT_OFFSET;
>  	control |=3D (u64)rep_start << HV_HYPERCALL_REP_START_OFFSET;
>=20
>  	do {
> diff --git a/include/hyperv/hvgdk_mini.h b/include/hyperv/hvgdk_mini.h
> index bec4e633e381..160d0813e598 100644
> --- a/include/hyperv/hvgdk_mini.h
> +++ b/include/hyperv/hvgdk_mini.h
> @@ -521,9 +521,9 @@ union hv_vp_assist_msr_contents {	 /*
> HV_REGISTER_VP_ASSIST_PAGE */
>  #define HV_HYPERCALL_VARHEAD_MASK	GENMASK_ULL(26, 17)
>  #define HV_HYPERCALL_RSVD0_MASK		GENMASK_ULL(31, 27)
>  #define HV_HYPERCALL_NESTED		BIT_ULL(31)
> -#define HV_HYPERCALL_REP_COMP_OFFSET	32
>  #define HV_HYPERCALL_REP_COMP_1		BIT_ULL(32)
> -#define HV_HYPERCALL_REP_COMP_MASK	GENMASK_ULL(43, 32)
> +#define HV_HYPERCALL_REP_COUNT_OFFSET	32
> +#define HV_HYPERCALL_REP_COUNT_MASK	GENMASK_ULL(43, 32)
>  #define HV_HYPERCALL_RSVD1_MASK		GENMASK_ULL(47, 44)
>  #define HV_HYPERCALL_REP_START_OFFSET	48
>  #define HV_HYPERCALL_REP_START_MASK	GENMASK_ULL(59, 48)
> @@ -532,6 +532,10 @@ union hv_vp_assist_msr_contents {	 /* HV_REGISTER_VP=
_ASSIST_PAGE */
>  					 HV_HYPERCALL_RSVD1_MASK | \
>  					 HV_HYPERCALL_RSVD2_MASK)
>=20
> +/* Hypercall output status */
> +#define HV_HYPERCALL_REP_COMP_OFFSET	32
> +#define HV_HYPERCALL_REP_COMP_MASK	GENMASK_ULL(43, 32)
> +
>  /* HvFlushGuestPhysicalAddressSpace hypercalls */
>  struct hv_guest_mapping_flush {
>  	u64 address_space;
> --
> 2.51.2.vfs.0.1
>=20

