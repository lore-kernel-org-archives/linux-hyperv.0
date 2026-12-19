Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797703357;
	b=35JR4b6fmteD7/50K9yKtxTB1U025j+HtAOsu9iEpfZDSjhLKvnqe2t6VbNsBEAB5KYC
	 zSldviwS7MDxTCmsNuDimxyDmISKzMo0y5BOmUY6+WB+0d0uG1FKI3tmnuf0WCd5yDFRW
	 ykGkp565ztihR9fJ3JJ2J5DprfWNNRCKBs/dW1FvE56kdz9bvM2FBuvtelTlxskSWJYuD
	 kMddLbEilmMDBhu76IzDpWEAGUo0pMTsf+CDGc9LL7ZS46gPWz5IEErt6MCKfQdi+p4g4
	 kxnl0U2v6pw/Yl+ErY8Mq7idIJedhpSwDpvWb4vju+DIjx+NrFWtG3UHPfkhSj+oHPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703357;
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
	bh=CqQMyGZJs2KnsmqlQfpD5r6+RgiQUMO6o3SaKwskCsI=;
	b=4baMuFbrHBsmKOUvB6BVcsoCcA6ZLtwD+O1PvSMVia6ZJfb0TXRKU57J6JwULtjW5RMS
	 tM9rJFR7YnCRljx7Ml+iRrw5lrOFag05g36kI5AvzLHCFp3qdpIJnTWS51J5jzKadxHkC
	 N09qIU2NgyCrvlyVhsUtI4ywGWHvhhxqJCvmSpjmmLjT2tO4dcSZelKSNgJmpg/3yYikk
	 diRK6UtSAAlgAmscUB0uVIOvr/WLEJQvIq0Lpfvl/vr1Cx0Asz67bj8vCgSLbcTnuf4bY
	 Qmrtc61zIohcKCOe9X2Vaz0YJ54z8VMG1zuBnJDJ4ISkcKIlCAHgyF+JQwIg+m9nw4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=cEf4zQrd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.24
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazolkn19011024.outbound.protection.outlook.com [52.103.14.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02413606A32F;
	Sat, 19 Dec 2026 18:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02413606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=cEf4zQrd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Al8Vus81rTP3IhbPE+Df8YiFDBnTTN7S/5LurqIOQKWRRK5eS08RdiolJJeIcB63b+uIBkoEw2l9DXURbeANWax6hNZyi3HQ2U6sku57HSVWMZeEW/s23AmX/MP2KH9heEQ6TJJqfhutgIFJ5kreK48xxrB4Epgm/01kBcCpkgkMHjTgNnMBPv2BD7wtA7NVrAHwG3uSePLkFDxTkLxRERO5K3yxnMDLc0vWghXYCiUKl6oByNGKey2bIUQ0e2dkNnN6Qxf+I2BLCIWAtG/9i3E9+hhGEUgxcSi7lHDn08O+Jl5QVsucfKtJYryVj+H/EftffsVehArlVLXkfeyUUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CqQMyGZJs2KnsmqlQfpD5r6+RgiQUMO6o3SaKwskCsI=;
 b=I7vnvPnh4Uv/TC5Uh0iF7TltXNx1sIIQ1TFuw0pK9QHoacqolERCfc/T85mKLs6zgfVK1XhLPLwiOyZUeIazP31wgrrA+oFw4YMteP+M5u+rgoL9ovE9jlmUOra0NtzXN8uhW9UVNcAEKpoAn3kwyBKnoXchRenkIyzLq01lOA+1+1bJ7BHIzGhp30ufv9pO+zj8dMsQPEEI/7ymBm/e0oa8sNbjKfDZ2/IAb85mar3I800wB3rLs6JX3US5LTHDJFVBtbxUn8SDK0KkxTVOGwYz1UTdSWDJAunXXgiwzKW/JG9m5OX5MMpgREUEm03znBwusUEyBstrcumqoCEvZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CqQMyGZJs2KnsmqlQfpD5r6+RgiQUMO6o3SaKwskCsI=;
 b=cEf4zQrdahczJXwdm/R2g1YyrL9eo1XRNBKVkVW14mHjfXAgMxslMvf7TkPOisAClHzyM+xYaI7fsGCdpPhrGh0MSWTcnqNDdFDG+TaAMhAJU4pkYRhduTeMy6c7Tcty7otuH/ErEUyxvD/+r/tggk7PJGtQkqMiGlbtNGt5SxT8+Z3wlwaNQYtxYi70hy0S7BNJQjmd2yz809s5rrmSV/GLL16m3yoXUBHbjwnsR89xmDYI6wzLF5uKjITp/lULDx04NLnJWYXQYgvWIwfAuGkIFDMztdfcfRadLfnTfWwDjbAksFtbJ1OHClrKXii8nd9x/+SP6vdhm+LCTHJfcg==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by SA3PR02MB9327.namprd02.prod.outlook.com (2603:10b6:806:31d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sat, 19 Dec
 2026 18:02:34 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0709.015; Sat, 19 Dec 2026
 18:02:34 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Kameron Carr <kameroncarr@linux.microsoft.com>, Haiyang Zhang
	<haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, Dexuan Cui
	<decui@microsoft.com>, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon
	<will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Mukesh R
	<mrathor@linux.microsoft.com>
CC: "linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2 2/2] arm64: hyperv: Handle hypercall timeouts in CCA
 Realms
Thread-Topic: [PATCH v2 2/2] arm64: hyperv: Handle hypercall timeouts in CCA
 Realms
Thread-Index: AQHdjCJsr0bx2p+wmUiICLQRWISysLdkrfmA
Date: Sat, 19 Dec 2026 18:02:34 +0000
Message-ID:
 <MN2PR02MB6863EE77E5D8F8CEE5E65231D45B2@MN2PR02MB6863.namprd02.prod.outlook.com>
References:
 <20261214-hv-rsi-hypercall-timeout-v2-0-872d382a3fe4@linux.microsoft.com>
 <20261214-hv-rsi-hypercall-timeout-v2-2-872d382a3fe4@linux.microsoft.com>
In-Reply-To:
 <20261214-hv-rsi-hypercall-timeout-v2-2-872d382a3fe4@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|SA3PR02MB9327:EE_
x-ms-office365-filtering-correlation-id: 5121363f-3663-40f6-bcfb-08df5dfa4277
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|16051099003|15080799012|8060799015|19110799012|13091999003|8062599012|31061999003|25010399006|24021099003|37011999003|41001999006|40105399003|440099028|3412199025|102099032;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?f5VZqacc9CrrUbrh+Md4pdbNbBl7u/bPGyBpjxSNqPEZNbLr4pjI1NFVH1O6?=
 =?us-ascii?Q?bbxVD3ugagMeqbkWRinnd2Nnq4HJlGlNAvVgDVx0izHdBxD3RfzNstbTFyce?=
 =?us-ascii?Q?yk1goVXp097dqsFfP4XEG7SX0a3DAnTSvRg7yQPI+v5/CpWObCZdpbPK8AP3?=
 =?us-ascii?Q?MxB6W3uDa7OVFJ/fMMlDb11TrfnW08vRV8q9cgD42tTPLUTzE1noT1z9qlwS?=
 =?us-ascii?Q?uwb14uDeF+5yrAwyypiigUkKznP08X/PSiYmQthbN5UchTWm+4WofUk5eUZW?=
 =?us-ascii?Q?qhRjwjbNaL2y21tPuOeKgql8asi6W0wenciAo8Tn1VUxxm1PTpCnafTGx+ny?=
 =?us-ascii?Q?vNl3PfddU1jgt3gB5gbnkOY3uc4lcS59BKqRMEBB4CxbsQYn2uYEgJN5LHGS?=
 =?us-ascii?Q?5Ai8s31mYI9lgtEVFStN57yF8mTFaeJgtjvjm5ACiLIzCmS7tXq8as5LFwxQ?=
 =?us-ascii?Q?G05VOE/4+IL5qOto3TZq01VpBoU6eyeZhkFaTyTIp/nOIiqtD1VmzLMrbSd9?=
 =?us-ascii?Q?xjbjfX9/fGCyW+i1YFJgLXqg+NRf4kVVBf+oFccPsSNM9VIHrIK6VZx3BRGt?=
 =?us-ascii?Q?xCf4QiIEYT/Ja+PiuyjEL95eDxZuxsYxR9iYKzJuEaXVAZeK4LkLMgAgDEMF?=
 =?us-ascii?Q?iIS8DG5UptYWson9ZUSQKx2tgo3BCaKt/GwXLyH2AUiFCCrELCXY0QnBfn/v?=
 =?us-ascii?Q?SzgDRFRiitgNHYGepzVfNfnyP+s+CwoouR5kztbd8fgk6Uv8qf0lnmtd/glI?=
 =?us-ascii?Q?v08ieamdDjSditgJEz98hFUNNQjpAQ1O+EzqZfMtLWHDVUGuKYWEAzn0nFj/?=
 =?us-ascii?Q?DwTrdmupMD40odRRleoQ2ueQdvY0bkKSmCrYLDvCKF7uV4MAO1Ntb7uFzX3J?=
 =?us-ascii?Q?ZSV8je4/ZKZeb8qFz8WlNwH98ZWhTCLkMFDREc7xGhTs0LZQxncoRtKa+PQu?=
 =?us-ascii?Q?kp+z8auqdw+4L90k+Psv8UpmzKbvrYGAbAok9niMe2YBye6IYonN5dLZnkXX?=
 =?us-ascii?Q?ojlnjg7s6DRnfyGFZCL0932P9TP4jZMv3uPqJZ326/pcloYOC9v19OEjfARj?=
 =?us-ascii?Q?iGKcg/Cs?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?xgYY/F+eCF6g58ZBEjDEOSwmqKJzgyHC1wsFBiRXRRoU8gz6SjX5ocjSciLl?=
 =?us-ascii?Q?898pgJC0jI25WI4XXovcf2KMdh5DaSLaEBi2twGwJ7Gjs5hXo8gnwobYmIwT?=
 =?us-ascii?Q?WOlKbZOgWepFyEJ74TUam1a8XF3z6p93uxmXb0ujFdN2p3MnLDCBUbFj6mZB?=
 =?us-ascii?Q?S9GPQ4X8BkeuHgylUAS5sc6I7Psur39blsJwiDsfTVZ5mBQpoKqNXokGaGZs?=
 =?us-ascii?Q?l17dfr3zjJEMGcZ3FoPAFul3m755yXje9YqPtyrmK34g1hAbBx2Z2Q+o30lh?=
 =?us-ascii?Q?SzU4XTMYdEwMMyekEq3bRJKg3dNPz/onJHX52vN7F2IMGfKiYHajPH6W6J9O?=
 =?us-ascii?Q?9w12vlsr39AHYru1ws2IK1SwfEecKs8vObjCeLLaSFDCYY38wQZdVAZfBj9N?=
 =?us-ascii?Q?DiFw9+eAoaybe+cduhWD+FxkD4Aoo3sVVRCCkPofnMR5aaoLMcwAE3UyaizD?=
 =?us-ascii?Q?PcCg9BJ8QNeKvp4bnfvA7SrWZiC9MCiKJA1c29zk/fksNbZoiHyON2RhPlNv?=
 =?us-ascii?Q?WxrgoUrvEDbPpKYB0RxzS45500RwHkA92PAc9tptVMRECU1wajlzpUzEJR6Q?=
 =?us-ascii?Q?v+bJ/aBklmsAILzb8ZeNGCV0JT2Wsu6cUzPkXdEK53uR40wwzVpzXs5CdbsS?=
 =?us-ascii?Q?Vqj0hTvhZM4bRaspRWMvhANHXGmIu3r+yIgVFkEYvyPywi1w/jAFjiDDg0WU?=
 =?us-ascii?Q?veMu6g3gKVTdsBCZlzLRFJ4zyVr1h/9dm9k5bfLUT7Qd1xmpBMJ8rKp8eJNB?=
 =?us-ascii?Q?bscY5lvp0xNrGWVtGXNlGj/ojisws8fI9oj5mKG33a9VQb7RBuGYzTCJmQXS?=
 =?us-ascii?Q?gPGLg831sL3MQS2kmVtMQGjBPrPawpYYIbDf8DPCKGY6BSKS+RH1/IIlg+9Z?=
 =?us-ascii?Q?QgLmiBwe1wnWCEjXGY/yvhpSJ/PTYZBYeVcvISJtf7ZoUysiTf5x5QqCk+0L?=
 =?us-ascii?Q?y1v5JTovFYdaGIbkYQ7pzrvkGbVLYZBFA8Afc51NdDmI2NiG4QRzd4VwWZhq?=
 =?us-ascii?Q?pDgygi5ILQfNWCGbnK0o5V78FZw0iSREw2L7TJxSGQanCOmJevo61Z8r3dHg?=
 =?us-ascii?Q?LkU5TqRgq8PtCNADiOfRyMzS5qfzasK9UtCPRo3qyhMtMuDdF5NVA+4fOI8F?=
 =?us-ascii?Q?54zLeh2pQZH8Zy2tWx4YwLkAwcLkeLMpUy1uf2pOdcpeFLJp/695cF23mWP5?=
 =?us-ascii?Q?k3QrDTLK7PjBueKwYrBscJGBRr/CuEoPep6+w1/gtfVgPImUB8Sqh1OaBkOG?=
 =?us-ascii?Q?SUT7gkL8S3PYuk1lOCE2xsJ3KxwCSipMvs8YNJgKPaZwcOFctqpL7ns2MlOA?=
 =?us-ascii?Q?iStyViFpdyjMkeA4RJL5TE4Cs4tAAYWzTvy9gWh3LTCKyMywESFYKGOG18VM?=
 =?us-ascii?Q?KL4S2Q4=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 5121363f-3663-40f6-bcfb-08df5dfa4277
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 18:02:34.7655
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR02MB9327

From: Kameron Carr <kameroncarr@linux.microsoft.com> Sent: Monday, December=
 14, 2026 3:25 PM
>=20
> Typically when a hypercall runs for too long, Hyper-V returns to the
> guest without advancing the guest's program counter. The guest
> re-executes the hypercall after handling any pending interrupts, and the
> hypercall continues where it left off.
>=20
> This is not possible in CoCo VMs, where Hyper-V cannot control the
> guest's program counter. Hyper-V instead returns HV_STATUS_TIMEOUT, and
> the guest must reissue the hypercall. Currently, hv_rsi_host_call()
> returns the timeout to its caller as an error which could result in a
> BUG_ON(), etc.
>=20
> Make hv_rsi_host_call() implement the same timeout handling logic as TDX
> and SEV-SNP hypercalls. Interrupts must be disabled, because the caller
> is using the CPU's rsi_host_call structure.
>=20
> Suggested-by: Michael Kelley <mhklinux@outlook.com>
> Suggested-by: Mukesh R <mrathor@linux.microsoft.com>
> Signed-off-by: Kameron Carr <kameroncarr@linux.microsoft.com>

As discussed with Mukesh's patches, I don't think the Sashiko issue
with looping with interrupts disabled needs attention. The Sashiko
issue about whether gprs[2] and larger must be refreshed in the
timeout loop is really a question to ask the Hyper-V team. My
guess is that not doing the refresh (as you have in this patch)
works fine.

Reviewed-by: Michael Kelley <mhklinux@outlook.com>

> ---
>  arch/arm64/hyperv/hv_core.c | 25 ++++++++++++++++++++++---
>  1 file changed, 22 insertions(+), 3 deletions(-)
>=20
> diff --git a/arch/arm64/hyperv/hv_core.c b/arch/arm64/hyperv/hv_core.c
> index b8eff75..f041a2f 100644
> --- a/arch/arm64/hyperv/hv_core.c
> +++ b/arch/arm64/hyperv/hv_core.c
> @@ -29,16 +29,35 @@
>   * Must be called with interrupts disabled, so that @hostcall cannot be
>   * reused by an interrupt handler on this CPU.
>   *
> + * Hyper-V may return HV_STATUS_TIMEOUT, then the hypercall must be
> + * reissued.
> + *
>   * Return: the hypercall status
>   */
>  static u64 hv_rsi_host_call(struct rsi_host_call *hostcall)
>  {
> +	u64 control =3D hostcall->gprs[1];
> +	u64 status;
> +
>  	lockdep_assert_irqs_disabled();
>=20
> -	if (rsi_host_call(virt_to_phys(hostcall)) !=3D RSI_SUCCESS)
> -		return HV_STATUS_INVALID_HYPERCALL_INPUT;
> +	for (;;) {
> +		if (rsi_host_call(virt_to_phys(hostcall)) !=3D RSI_SUCCESS)
> +			return HV_STATUS_INVALID_HYPERCALL_INPUT;
>=20
> -	return hostcall->gprs[0];
> +		status =3D hostcall->gprs[0];
> +		if (!hv_result_timeout(status))
> +			return status;
> +
> +		if (hv_repcount(control)) {
> +			control &=3D ~HV_HYPERCALL_REP_START_MASK;
> +			control |=3D (u64)hv_repcomp(status) <<
> +				   HV_HYPERCALL_REP_START_OFFSET;
> +		}
> +
> +		hostcall->gprs[0] =3D HV_FUNC_ID;
> +		hostcall->gprs[1] =3D control;
> +	}
>  }
>=20
>  /*
>=20
> --
> 2.45.4
>=20

