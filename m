Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675286;
	b=COOxmT2mH2ZJ8rJwtqZCwbN16NFP3oT4dVBnqZ26epXW66GGy24CWDB5bG/CHBzPMrfo
	 Xu23jH5OSregxtGs4zMsKEJ7YkfWsPhwAxtZhcE+b37At3wQZxq+CAVAP6gpLUxoCw7dp
	 nixhlTQTIK7RU3Iip5ufS97GGzMHo+IWx3DcGiIYo1wChVJKaH5UyvZOUJqOmNycuir3G
	 xHc8tBHp/uijMmjLdf6pvHa+B3L9nxLeaL35Cymtr1I1aGUqWWdhckJ6v+rpfzpstssj9
	 f6MNTya5h0jWnaNDLp0ZfwHmQSGM5YOCAotc2X5C1ff7OEvM4BIdL+uNz6kPjTa3v0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675286;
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
	bh=gTWX895KniKujLQCEGpcjRcXZp62IVz52nS+D457Xro=;
	b=e7DmarnJOSI88gdNvmS7+d17MyOAVg0j7af1KqJJXVZHfK9gzOPLZyO8sCvaNZZUNJyi
	 610MkmAbcoEMjonTupnDwgS3Tnnc34u1r8GRMHbwnReQrvCPM6P04xJ58V9qp7Zkvtz0u
	 a8LLAXn8+v2OwWh3KYuub6L01bkaUOpqrcRjr13BMFVDr8xw5dT0ZzHQCCffwS3f9wRGT
	 yC3zleMl3yUzFyrY5JSAJEeUWpEeZybyceTuyxs6SSSak4GUUYlcW7QE3S2NLD+QoLZo4
	 pxHpPZG+Yqp6NTkJJkKKn1noHLJMJjRGAaG3Fp8xgNt+RXJxPFe2ykB5r2fcuixddhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=S3JSbR44;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.2
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010002.outbound.protection.outlook.com [52.103.2.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257D9606A31C;
	Mon,  7 Dec 2026 20:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 257D9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=S3JSbR44
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dfyvUoiv6HXqGrX2AXs6hW2jvfGC7x8ZysjeDAR7T5Zp1xHcwAaye309yizYfLSD9EHkRZILiEMmKpmenf8yQvy1alLk4dHapqqRpnn6A4WDcoubTHYpOXYVDVhqOZQZU3+kbzGArk/6aDXxHuLefAFVhngZgTkSM+MB3NtBIGHEc+tq1CMFBrzZtQE4dbMnzgtvJ73rWp/mHw99BcPq1nf2nsLwR20bcg+BhO3BRBt4+jHlUhG9d9F1YYYRMkvkcxeq0qyfNoLwuacrxDH1TgV4PvjDGbOUtopknx85KU1yeU+CWhBoyEbHJyAeJjI98yb/fKWTj1uraGVL/kmtWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gTWX895KniKujLQCEGpcjRcXZp62IVz52nS+D457Xro=;
 b=GLoRcdvPOylB0JON+bm26iSLO4/rl5BYWVzbMk5Cn0WToIRBTnGLQ1Vdq/OMzZteOO+1Ex87GguZzWf4giKdKOAlrjw/2rIaan1o6oX2Cekuw6oMMKHgV4McZs7BGAGFqfgNPrJXfbi2nuZmxqt7PtR9Y7syBOn/ehUJSTNKFSkbv/e1lc90ChLOwDUILVopssvbnyvyekzf4buBBSLuXFpRHSLUbergpRE/5waidKCp1q1YwqiUD77M7P7mRvDhArHwgTwrNMYduffGOjP6Bx4PFafpldw0oCxAvKLmT7nHlbde+md4hYUiyP2W7P9NCtDwcsOsjtTW3VkQNWShgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gTWX895KniKujLQCEGpcjRcXZp62IVz52nS+D457Xro=;
 b=S3JSbR44Fe6rkifD0A9zOngY0n29tlwP2Ty9Mm7cYr69xO+vKc/n5CqXllFEssbL7oVWUbvuznI3p/ZYxuyyUChsCgXbGt5fqcEgz0NA8kurGEtOn3ep788NXMPqHTC8oprZnojhf917KfKScWpYc+HCM+N7IRWj3muONtyoNx39JXQ4oe/4vaDzQqUvHdRzh0ALP5WViBq4lJ5pESH5tdaaY0XCaWVMa94KMWK9aeDpcNFLs+FgfZAQ4YmIGKfdrQ6LJXQXHa+DSiUvtKWdJ3lWvwYRNAPcWxFhYF1nSBiInjqAWVIOIXrzYHdFC2mU9mwjIRE05dEIlPJGHYi9zw==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by BY5PR02MB7010.namprd02.prod.outlook.com (2603:10b6:a03:23b::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:28:02 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 20:28:02 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: "Pratik R. Sampat" <prsampat@amd.com>, "x86@kernel.org" <x86@kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
CC: "tglx@kernel.org" <tglx@kernel.org>, "mingo@redhat.com"
	<mingo@redhat.com>, "bp@alien8.de" <bp@alien8.de>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"haiyangz@microsoft.com" <haiyangz@microsoft.com>, "wei.liu@kernel.org"
	<wei.liu@kernel.org>, "seanjc@google.com" <seanjc@google.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>, "thomas.lendacky@amd.com"
	<thomas.lendacky@amd.com>, "kim.phillips@amd.com" <kim.phillips@amd.com>,
	"nikunj@amd.com" <nikunj@amd.com>, "michael.roth@amd.com"
	<michael.roth@amd.com>, "ashish.kalra@amd.com" <ashish.kalra@amd.com>
Subject: RE: [Patch v5 3/3] x86/hyperv: Add guest support for Enhanced SMT
 Protection
Thread-Topic: [Patch v5 3/3] x86/hyperv: Add guest support for Enhanced SMT
 Protection
Thread-Index: AQIx2CqwrSpnSMT6jCZLMYP4I80DAAHJjt1ltpsV09A=
Date: Mon, 7 Dec 2026 20:28:02 +0000
Message-ID:
 <MN2PR02MB6863F18CF6E1DBEF865AC2DED4572@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <cover.1794935627.git.prsampat@amd.com>
 <c03379e62765c3408889baef5f582abc8bc19916.1794935627.git.prsampat@amd.com>
In-Reply-To:
 <c03379e62765c3408889baef5f582abc8bc19916.1794935627.git.prsampat@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|BY5PR02MB7010:EE_
x-ms-office365-filtering-correlation-id: 24b82199-f2f1-4135-96e7-08df54a097bc
x-microsoft-antispam:
 BCL:0;ARA:14566002|13091999003|51005399006|24021099003|15080799012|37011999003|19110799012|8060799015|8062599012|31061999003|25010399006|4140399003|102099032|440099028|3412199025|40105399003;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?bVQ5kGGLNVHOQ6i5uR0YVzTqQnt9m9KeKdlK0DP0Ybw5cHpGidMUrLuo5m2s?=
 =?us-ascii?Q?XFnbcSW+iTEu+YKXRKLrZ+7yfp4QeZuS81WJUvrhBFltKWMRlQ4514pnmjUa?=
 =?us-ascii?Q?wzRUkPDLD8d3T7v1KiL2tVn82TPcIHy303FoFUQwrkWupXNpMNfbR0tfYmQm?=
 =?us-ascii?Q?yLtqOy5o3Fa/6L/Wz/uxkjw7h74OPit81D+bRIJ5TBDl/H9Tdlkx+KMx3sOk?=
 =?us-ascii?Q?AIJuR2fn4sjcQ+Mq5h3Uh0OR5prWrqstlkKfA1suN26efX0lLlRHDjaBfFnT?=
 =?us-ascii?Q?W3O34cyRZWdxoNwH+841KEhVnJiIN2CGaS3ibBQ0A0KcgWwPLk4l2B0ewPsf?=
 =?us-ascii?Q?rGShixLisIxFIpwhSYzpw/DQgI8QBXTIiRhSNGmsZp3xt7BR7WA94+KvVcUj?=
 =?us-ascii?Q?txo6bB/SwwWuiQZ8/9pe7E7ivROHEHAEynh2IW7XNJjo5Kf41SVYBTR9ZtWX?=
 =?us-ascii?Q?6OltJ20igXlQSmbqIf2aLmxgICVyMfVqfjaJOLZAjqiBY2UphvH3gqulUWWM?=
 =?us-ascii?Q?KCQMmoapzfDu7Y/VHW2q5B1bv1iHpU5Phx1WrzQBmpOmUSBIDbNtwsNxpjU3?=
 =?us-ascii?Q?4XAASxQQSWaJx13u3X3KOWi/5wSrKAyeooRnm8BbULXTByliwbNOTvBqSmzh?=
 =?us-ascii?Q?yxP/YtQOhzbLimk9rDh3w1+4j2Psi0u65UbD6uHB+pYdpb/8LrMOiuBTO1V5?=
 =?us-ascii?Q?YGM9wyRIWEQcV4V3sGMkFuyFypXO9Xo+Is8IFxzUncIAIOAvzdHNvdPi4d7u?=
 =?us-ascii?Q?SgEQkmy0vJ18nglPg2Se5F+Ud2aMHxaiDmDz0noVDL0RIkHnTCO5mhJ0z9uU?=
 =?us-ascii?Q?t2LvNqhsWQCLSwEBwAW/fs9hDGrbKOO0mLsaY7sR8uXa4wYhJM6Q7CKM0IEP?=
 =?us-ascii?Q?Q7fKiTep+CRqNMIdLBXmxiKXHTSTNHvQzhoexzWEVz2ydhdCTUCx9gIos9uO?=
 =?us-ascii?Q?0o8sxzLNTiMunPB1QYOUCJeFWePEeiU49rDyOTzj2wT03aGkgSHQ/uJM1LCc?=
 =?us-ascii?Q?adrR?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?YCUakxNXqwwk6xkgruk/tr4QaSxcKFQN6d35gPirskK3tPwFcfpnYrvIW5VS?=
 =?us-ascii?Q?8x/rahxcnDNB4gPqAUfmeSIuis6ngAANqB4a68hH+uICaD2y2DJqQItlpG/+?=
 =?us-ascii?Q?CkBEBUNJOug13Ex/MsEZMVZOQEoaRb96UqjpnkO+VDuo2yoAKrYoEeOIgbhL?=
 =?us-ascii?Q?PlvQTfAUbUMpWYBabFE3hMCGMd9TGytP5sG7XBqDWr9318SJ/9dDctg2jQe0?=
 =?us-ascii?Q?9+Rifhy//sYewk/gSkIcjkCaOYl1qiZI64gsUCwTlFsH14esAC/sD4ZCPmav?=
 =?us-ascii?Q?JI8bIWHEwkRo8cz4xeQatdRP1/j7i4bmJ5EJF8bnSV6SQPn/oc+pHcli3oZj?=
 =?us-ascii?Q?G2sr/N16fB2JEKRYl0DChST4hT6tB50XeN2w03PJYZJa2WauowPbimHKE0/L?=
 =?us-ascii?Q?4DUrYcpQ6kOkwtzvzmj3QtMVYMLJtmVIRqzKhKErBePdgOjWUr6J6LUkbFII?=
 =?us-ascii?Q?H3zR7uwF/mQDmVon3Xku2L8+2PMjlDNJiFgD5cOAk1oALqgxPx7RUds5qAPE?=
 =?us-ascii?Q?ZavVm9wQ5zkcS4uT0W2/AO4bu7vskFQjM21SIKXt711z9sNSVTR9s7zsWIg4?=
 =?us-ascii?Q?I1HfhIvnPpxk751tJqEEht51XNN8CztYBPAa5HUzP3ymXX1pyawZlR2Ff2FG?=
 =?us-ascii?Q?xtoeJwa8aL7i3nLY8w8r7Td+tpL9+yjVIIDvdhtmzor6InFBZL5QAHCuCCcL?=
 =?us-ascii?Q?b737Qk5OQjW6Qw/XkkQT2ai2KG6nZqvtOh8LkxlhXVbHlKnK2ArnJM9LDVgg?=
 =?us-ascii?Q?3jKGNx2gr997cr7cPyzcTjuGkLSz+N1u2lsCl8xUZNFri0Kxen/1AqGOkSpz?=
 =?us-ascii?Q?9jyqXY58qmHz5D8n70psJtvsu+XHRxSGIxN0UtE/hJNHz66lXTHxD0gDWTPQ?=
 =?us-ascii?Q?AGojMGRl8oZ9U3qhlu2lZ4Zy7U01SAn2BF8vKZqxtg3Xn0P/KKhnS7rBnV95?=
 =?us-ascii?Q?25mmXhZ66uyN+WcCYh8kEAXvyH8wd/wu0thwNjzDyWvh1Sih53mpPZofK8Vp?=
 =?us-ascii?Q?GAXYD0DNT0HoWfwchqxSSii/4Ck2mOnfLWR47RbJIzsC3g4/sG/k1Ip4ZJmB?=
 =?us-ascii?Q?NZjwi5MQYtIfmBiII9sldSRb9irwqirvidkP4jS1sM5p2J6VZaliIFAjmenu?=
 =?us-ascii?Q?WY2+OA4uph5qzcTeTeICj1S5EACM7y8+D3lcoZArCLppPx0tfG9T/AHael7X?=
 =?us-ascii?Q?OtZpJlhBaCjjFXKzs1kUbeHhZFxIezBIazVAzWZ3d0OF3YM6eJHDqNBUAy4U?=
 =?us-ascii?Q?7GtuHacfW/CI7hMxOFPFj6R/2eUD3iZGL87C75sJGJqf/VnStPl1La4AYOoT?=
 =?us-ascii?Q?4Yup//unAqX5UH9+Wddh45VIRnxaMENzX6eXIq3XF7yEQrij3ZNZPIa0RVCh?=
 =?us-ascii?Q?Gzw61Mk=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 24b82199-f2f1-4135-96e7-08df54a097bc
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 20:28:02.6281
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR02MB7010

From: Pratik R. Sampat <prsampat@amd.com> Sent: Tuesday, November 17, 2026 =
9:57 AM
>=20
> Add corresponding hyperv support for Enhanced SMT protection. A fully
> enlightened SEV-SNP guest on Hyper-V builds the VMSA itself when
> bringing up an AP, so populate both fields there, before the page is
> turned into a VMSA and while it is still writable.
>=20
> Similar to KVM, fully set the sibling mask so that all threads of the
> same guest trust each other.
>=20
> Signed-off-by: Pratik R. Sampat <prsampat@amd.com>

Reviewed-by: Michael Kelley <mhklinux@outlook.com>

> ---
> v4..v5:
> * Remove comment about vCPU sibling mask configuration - Boris
>=20
> v3..v4: No change
> ---
>  arch/x86/hyperv/ivm.c | 5 +++++
>  1 file changed, 5 insertions(+)
>=20
> diff --git a/arch/x86/hyperv/ivm.c b/arch/x86/hyperv/ivm.c
> index 2ce4dfe53472..bd57cac18181 100644
> --- a/arch/x86/hyperv/ivm.c
> +++ b/arch/x86/hyperv/ivm.c
> @@ -347,6 +347,11 @@ int hv_snp_boot_ap(u32 apic_id, unsigned long start_=
ip, unsigned int cpu)
>  	vmsa->vmpl =3D 0;
>  	vmsa->sev_features =3D sev_status >> 2;
>=20
> +	if (sev_status & MSR_AMD64_SNP_ESMT_PROT) {
> +		vmsa->vcpu_id =3D apic_id;
> +		vmsa->vcpu_sibling_mask =3D U32_MAX;
> +	}
> +
>  	ret =3D snp_set_vmsa(vmsa, true);
>  	if (ret) {
>  		pr_err("RMPADJUST(%llx) failed: %llx\n", (u64)vmsa, ret);
> --
> 2.43.0
>=20

