Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797703215;
	b=s9g3pw78MVTYxRzJugeP3GBGWYxMZVc4swc2qlOaQ6Z1xwwDnXLXpvpCEg+XJMk5DoTU
	 JPgO37lhtWxOqNQQALS+mQSBcfzX3bW3xxHyZ3ySQrGaiHNogZy2xw1F0v1bT/nPfWBOv
	 JcMRvR67UJmrSaNuqb2piXTAa8tj+/mZfXkeC+KWGfnCJ3buq3SW9gGO4x1wHcOxM29S5
	 4cJo1v5Yjs/ymaXUUjvN3ReZlx/p7DmHwz73nyo0KQAhvzgp5QMPp9S/O+bxoPQ/gkIYM
	 ULzSJ5UyVnNmlzwdJkIGuOGpnScPNMJKQ/0+SSvsIqIuNp+urE505C++d4nSTxpQyyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703215;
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
	bh=61DA+CbqXOIdATBZIbTn52hyNLWjBq92eW3xBFyc1PY=;
	b=0YEa9WBWwpjh2Vf014d6NVm3sqg8eJUD8V4af/f6ARaYeGb6e9swZCJDMBJAO36elCJm
	 DDDhDtya0q/f6XRaOwWJchs1H238pwO0DTJcz0rJX8Tvgbx/22C82T+53LujamLnvuu1C
	 h6z6Dca3IgPlIflD71FgwSr9z2tOrsTkLz81pFWqcR2Mb3Jt1/2VO/3DcreGLRO8RNhK+
	 0bzjl6Nph/EfjCOnITprGi0D09a29F1EclE3YyXKKL0lxUGYdITzwWrjHw0EME76JDGMe
	 V7JuOSFpAbsoqOx1ZP+xzGd40G0bN4s+4NMzWbwuItpmbHioMJClTxc5TBgr/uhFo/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=NU03oaPe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.63
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazolkn19011063.outbound.protection.outlook.com [52.103.14.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36902606A336;
	Sat, 19 Dec 2026 18:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36902606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=NU03oaPe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Di/G8sZcc4AvU5JvzT2mnsmj/BZwcg0VFw9dOjSzsC86K8SaYeRynXJWwUDDhxBQ99SY6gNoFQ60Xd/KDP31Md79rkfaHN9u9auTHtDEVc9cJZkJLBddHPqkpsu7vbPFiB0GmipRz7lZvoAE3gljUwX//bxGpZmZ8JO+iqKOHT4vh6MVa7XRmgTzBY2MxMR2cOw5dpGRT8xZrpQC/iHJMqcCnGkPGhNZihVy776P+Ns1IVPgeeXuMOCf52HjruKUOooiIDBJ0xV9wbeYR9HuMYM+IWN8gsIH44qiS50ntIDVxMhM5jnubyFMbfzO/Coa/Tak53c8SG169W0TjPTmYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=61DA+CbqXOIdATBZIbTn52hyNLWjBq92eW3xBFyc1PY=;
 b=vFkjZANbu44irSfyS8S7KBm+dVZwZjU2E5VSF6TKiRQzZyocOjp7Zu89Oeq3AZ32gklJGgYSrvfPAaHe16KBur4kN2nJvpwrDZV2pEdkqtH54McXYfu7sWyg+e7hAcd5QY6D5Pm5nIhxIfI2xX+zAHfod8OieStzT17cfJqZcqKFr5Q62DldWhJiE6Uoqmt2t2SL3oPQJuuBDEFi/y4jtjl2JNDpcfcVXy+/di9UlHWs6/5ozeE6+3Aw7AjS1LOi2ab+fsX0hLqL9mvx/ZMO9vo6LzHdIKGCWBaz6a31pL9cgLrZHG+w2Zro2RfcwTpUdvf0of928ZriUM83XVlnRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=61DA+CbqXOIdATBZIbTn52hyNLWjBq92eW3xBFyc1PY=;
 b=NU03oaPeJALc66cbzp15qN+jSjI+QuserbeR2fIgsoFHfg7gR6kS9UMZ94u9LfVvykLo+c/+Ep2Y9QvyH75mSC7avHSX9CDhqQiSW1wHGcNXFG4Ve8MxmBkxxjdx63VO7/Aoir5qg8hBFLJ9fWy1Gl38sCkO2cXWxtECIbvOXhd433Lz4OYGG7XsQ+S2d2loGrPDIeE6MU6cW+xReaC+VfImllLH+7jMjtDg0W2gW6GVlTYP5cmlTT7LJqyd6416drV1f1wiP7Ls8TqcYxkACy8cHLTC6YxddAN4CUrPMm9mgPPuk71THK46VEfDFQaM9tfn3BXlJJY7xVPcZ+WQAg==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by SA3PR02MB9327.namprd02.prod.outlook.com (2603:10b6:806:31d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sat, 19 Dec
 2026 18:00:13 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0709.015; Sat, 19 Dec 2026
 18:00:13 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Mukesh R <mrathor@linux.microsoft.com>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
CC: "haiyangz@microsoft.com" <haiyangz@microsoft.com>, "wei.liu@kernel.org"
	<wei.liu@kernel.org>, "decui@microsoft.com" <decui@microsoft.com>,
	"kameroncarr@linux.microsoft.com" <kameroncarr@linux.microsoft.com>
Subject: RE: [PATCH V1 2/3] Drivers: hv: Create REP_COUNT define
Thread-Topic: [PATCH V1 2/3] Drivers: hv: Create REP_COUNT define
Thread-Index: AQHdjarkFDa87lC3bkStn+WMxHzWt7dkqj6Q
Date: Sat, 19 Dec 2026 18:00:12 +0000
Message-ID:
 <MN2PR02MB68637A336F80D081F6DC0D7CD45B2@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261216221443.1983133-1-mrathor@linux.microsoft.com>
 <20261216221443.1983133-3-mrathor@linux.microsoft.com>
In-Reply-To: <20261216221443.1983133-3-mrathor@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|SA3PR02MB9327:EE_
x-ms-office365-filtering-correlation-id: 35d39711-9c40-4875-587b-08df5df9eded
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|15080799012|8060799015|19110799012|13091999003|8062599012|31061999003|25010399006|24021099003|37011999003|41001999006|40105399003|440099028|3412199025|102099032;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?fDgxuoDlFKm4rDNl205VhYhK9RCQxPhAWl82ck+2eNHh+HaA5vrlxjPoZOPN?=
 =?us-ascii?Q?yQvu+7Y/wIl0amY5IKdsSs16EDki3DpAlS6+Hc/5Hka1yuZOk7Bx+P650heh?=
 =?us-ascii?Q?LXkstbYgOFi477H5pc/C6IByZIMguGkZAMFbBJi6qkqdkPqxCsIDLH6TKLX0?=
 =?us-ascii?Q?6xAGAYGJMubbzkGEZbALIip5StGEPP072QYbAWOM4m6Il9xFBK+1fwdcsImG?=
 =?us-ascii?Q?E3ImSosM0V23grzrNsuiFvby4Y7IV7cyQeUPYUxpH1PTnE3YYGKwLdqOT/A9?=
 =?us-ascii?Q?QiiVxuz6Vvdt3jOBMFITuWdZL9lpf+gRcvKaRoIal0PBWqZV1tXHtSKWPraX?=
 =?us-ascii?Q?JPM0yxwr0lzfbhFSMv5nkSxy8BdxTelpKthn0XYU/7B57wbemkAHDwnuqk4R?=
 =?us-ascii?Q?BV5s+zNvUzSIRc3epsTost/AWGAuptH3xMrusXu8VcXqKGnL/A28DKm3GvWs?=
 =?us-ascii?Q?IWVBKNtYR2ozMh5ewLg5Oh6RRFuLnyJQO6i+CXnElGOoieKlnjqcGnAxianI?=
 =?us-ascii?Q?mUflBI8HrA/F10Z5qWLPAARSTrB8wbsR9xwi8C5Un0ad7club+SMYg8Qfmkh?=
 =?us-ascii?Q?BBGSoLTdyw6RetSoSaTgpPY2cMN0BTUhAIQOXG0rTo3i6e71f5l9PB6deicS?=
 =?us-ascii?Q?ffYS6MYfOJMQiGXZCpCCs0TLOXA1poMtoUxXjNsmkpxwDxi0BcdlZklO74kT?=
 =?us-ascii?Q?4WhNYpKNuJgdxlrovFTIdnwj6/gf7kkFwTfB/c79uSTwVPGfxP4SlFRn96K1?=
 =?us-ascii?Q?T1thCSuoElTBy4TYXALiNX9lxA/gMljKzhQ4PcbYbD6tLA8f/HnMrpGnNhg8?=
 =?us-ascii?Q?Q3zW3ONwX4vn7BY7AtoW0tF2tpxEBIXYY0Dn5AhuT2UkBgqtwUTfe4ZhssN0?=
 =?us-ascii?Q?fUlDGW4JC60fSruEzyElZ5+xC9LkwazDcvkT6JKVQ0uEuDqSheHs6CxisZWF?=
 =?us-ascii?Q?q5iJHWXcrlHm72BVjJRkybDjyzLmbu8Wvql0yt1YXbXetU5bFxNxCKlC+NQR?=
 =?us-ascii?Q?iEEYCa9P4leCuw95z3h6yJVVXniHLXnmpknI+1uHdDitE5s=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?acYODXe2UFnEhHTExBxAbEFfBscyN6vOeL3S7XuXQr9cVjVwNzt6lHVMYK37?=
 =?us-ascii?Q?zQA9H0Xi7OazFUn3HN/soZqITEhKyzFqgfxosqTRq1utB89d0vTjH92kOsYI?=
 =?us-ascii?Q?0e9QOaIJfg6sJ3Qhb3pj0PFr24K8Vslzpbu+nFyYa2DN7c+YEEnWxApKtkfU?=
 =?us-ascii?Q?PHto8EtmMAEfs3ujDFd0co2JVnE6OWx6Uoc6HrCEnPACUefptUetCcm5TeTH?=
 =?us-ascii?Q?t+TTfkCZN16vOoW7ZMPBiRQvaFMxGGMoBus0LL+XDuEDfGXId73VEeO/CvJ+?=
 =?us-ascii?Q?J5B+D51joOR7ZBj7C7kT7gVpRcokyCm5slxVE+NRwm1nZbcuadwIVp7tSKku?=
 =?us-ascii?Q?AGUDppN8NDVQnPgLiFXF3gF/Yz9WwfChDJAcLpCnhjiofS4REzmf7E+I9l8p?=
 =?us-ascii?Q?bC4AmeRNrO5jhbF/PWMw51bxt0IuUs08yc0nT2m4G4Z4w3kTQCO6fZah4vvG?=
 =?us-ascii?Q?9JXecWwjNmunKpyHGv2CXZ+BblO17GuRkwvlxUMlvMR6whK1TPUWWPl2FfPe?=
 =?us-ascii?Q?GyRwI485SZHqq2zAzg8ZFaXSYpJXk/2DlSw04YvMHDMYUZYzH3g3dQzzjYuu?=
 =?us-ascii?Q?aGuK1DnzLWcCeQ0wJEaCGZFSgc+klhQI2j2eXM39sZijH93L6dZRhhOOmkFu?=
 =?us-ascii?Q?hAGPzcaGghltW5VT4sBAwllrqRWXd5osKrdJpOMc4V6cF6E8j1Zp196ck7Zi?=
 =?us-ascii?Q?6/jkXDaaKxbbJ2sENtWfjOLAa5c7x27xmN5NLEqEUhvecN7u4SeCWZr6ep8s?=
 =?us-ascii?Q?qmYQZzCvn5BIJNGyz70BqTX0UKS8r8LbIlGAakrlizAnc5/efolOHNmVxBeG?=
 =?us-ascii?Q?MmrlDOWtpzs4+h+AutvZIiKxnpO9SYNBuoOF0PUvKSMUMkKVIPnQXcNd+Luu?=
 =?us-ascii?Q?63E9f9nXbmAR4d1eiAFDrzO/bFrfW4TnSmtFF29lhYuAJR7O109TQKapCDml?=
 =?us-ascii?Q?KPmSozVmSsrRaAsPzCjLrJIg/YEoKQeOkVjC5X/me39tSPWt9GPOLDKZ52Ra?=
 =?us-ascii?Q?4F9sAtzj9azJLyge27VPzYXDsvBxZHVwg37EPlX/ub/zR46gBxiVG3sKQnP6?=
 =?us-ascii?Q?WGjPMi1bhvF0A5XwdrFFtPbg/Q8YsmUKmP/WSarir5wIKCZgDcXZy47dHoDY?=
 =?us-ascii?Q?KpJ3pNOb0TkNX2j+Mu1yyyc7bhkOFaRF5jnwXYTdIwg+DpXZvTdNCmFTMBGj?=
 =?us-ascii?Q?4TL52dw62n6YLF0svSbj/JPz8jYIJQEHKCSDbbPH+G6f6nMFJbnib4YUvzfj?=
 =?us-ascii?Q?WoYwfgFVdOF8nqZQvUoBmFwoUMAYHAp/mx2wCV4rzgvp7qWPNKukLzSLH1FS?=
 =?us-ascii?Q?CP4be3nTMtacIzBiFSXa8MANFUpF1tBjpa8QiE8LsQjHp/fw6WNZcHXUJ4NP?=
 =?us-ascii?Q?F1t9Sqo=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 35d39711-9c40-4875-587b-08df5df9eded
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 18:00:12.9878
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR02MB9327

From: Mukesh R <mrathor@linux.microsoft.com> Sent: Wednesday, December 16, =
2026 2:15 PM
>=20
> When a repeat hypercall completes, it returns completions as part of
> the status in bits 43-32, and HV_HYPERCALL_REP_COMP_MASK is used to
> extract and examine it. When issuing a hypercall, the actual repeat
> count is part of the input struct at same bits. However, the same
> COMP_MASK is used to set it. This maybe confusing for anyone reading
> the code. Add HV_HYPERCALL_REP_COUNT_MASK and use it for counts
> instead of REP_COMP.

I think Sashiko has a point that if you are adding REP_COUNT_MASK
and REP_COUNT_OFFSET, you should also add REP_COUNT_1. Since
the intent is to create a conceptual separation between the requested
count (an input) and the resulting completions (an output), a halfway
job just muddles things.

And yes, as Sashiko said, the commit message could be a bit=20
more precise. Maybe say "HV_HYPERCALL_REP_COMP_* #defines"
instead of HV_HYPERCALL_REP_COMP_MASK?

Michael

>=20
> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
> Reviewed-by: Michael Kelley <mhklinux@outlook.com>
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
>  	hc.var_cnt =3D (hc.param & HV_HYPERCALL_VARHEAD_MASK) >>
> HV_HYPERCALL_VARHEAD_OFFSET;
>  	hc.fast =3D !!(hc.param & HV_HYPERCALL_FAST_BIT);
> -	hc.rep_cnt =3D (hc.param >> HV_HYPERCALL_REP_COMP_OFFSET) & 0xfff;
> +	hc.rep_cnt =3D (hc.param >> HV_HYPERCALL_REP_COUNT_OFFSET) & 0xfff;
>  	hc.rep_idx =3D (hc.param >> HV_HYPERCALL_REP_START_OFFSET) & 0xfff;
>  	hc.rep =3D !!(hc.rep_cnt || hc.rep_idx);
>=20
> diff --git a/include/asm-generic/mshyperv.h b/include/asm-generic/mshyper=
v.h
> index 3d737d51da3b..279db07aefe1 100644
> --- a/include/asm-generic/mshyperv.h
> +++ b/include/asm-generic/mshyperv.h
> @@ -143,7 +143,7 @@ static inline u64 hv_do_rep_hypercall_ex(u16 code, u1=
6
> rep_count,
>  	u16 rep_comp;
>=20
>  	control |=3D (u64)varhead_size << HV_HYPERCALL_VARHEAD_OFFSET;
> -	control |=3D (u64)rep_count << HV_HYPERCALL_REP_COMP_OFFSET;
> +	control |=3D (u64)rep_count << HV_HYPERCALL_REP_COUNT_OFFSET;
>  	control |=3D (u64)rep_start << HV_HYPERCALL_REP_START_OFFSET;
>=20
>  	do {
> diff --git a/include/hyperv/hvgdk_mini.h b/include/hyperv/hvgdk_mini.h
> index c7ab9e50ef6b..948f09bb4bdd 100644
> --- a/include/hyperv/hvgdk_mini.h
> +++ b/include/hyperv/hvgdk_mini.h
> @@ -522,9 +522,9 @@ union hv_vp_assist_msr_contents {	 /*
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
> @@ -533,6 +533,10 @@ union hv_vp_assist_msr_contents {	 /*
> HV_REGISTER_VP_ASSIST_PAGE */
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

