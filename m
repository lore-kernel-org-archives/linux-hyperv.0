Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796928737;
	b=JYjj3dvy4J0BpEHLBinORPoEHQ0LpHT25Oe1jHrV8RodTlmVrj8zUhbNm342Okekx217
	 FBTV7sSbSNKZi13nT34GXkvmxjbHK0Xt2KxVoftzjJzu7LAVCun//h5hyq24FGfxP/ikX
	 vVY9bGHNMd+t0cTInDtP7ZV3bnHXLlYWQ1zPMMY87MMVhEL6JWoOC0184MV7AytQ865Gx
	 1jixPvyaDX6Dav0cZVmp2SDyFsApNFHRSOTfTQdC4PTRlO4wbd1FRxt9A+499cNk2pB4v
	 iMRPQAal5sgE512wNrDJMJOUOOtoIbF3tR0PwGMvGawBd/DZqJWoS/m3+KjwwTqpJvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928737;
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
	bh=igyMWVQaE0z9SOf6j/ASgAL7IDkzAOe6HF9eD2C8C7E=;
	b=VtDnAuevrqu3686VBUto6SGbtR4GNbyiFGIPZBBhhMU4lxxK6+mVWwxmQjN0yKIV/rMi
	 jZB0rIEW5nS42XkQDB1vl80gUOC1FyMRS0E7W7wvtWa7S11HRyow2YKYOmXdT73ox6A2j
	 p1VNiKMHjaWZrDaFe188AvCI5z8eB+8Rq/eXSiW4CWW2j+SJpRKDxQG6dc6Hc776ACRDz
	 ktsPSLj3fe+nBGjzxySb4Er0XRre+znxR90LSYX265l4dJzZ5C4Tjm/ejfpOHgw5fELdf
	 3BGdyvb8svv2iYF65wsQCFh8dnin0195QB8KJNBFe6VeLyOkCZ+pNN9ffPubGQZGMfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=aALRBZNf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.43
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19010043.outbound.protection.outlook.com [52.103.7.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77989606A31A;
	Thu, 10 Dec 2026 18:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77989606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=aALRBZNf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WcfmMVrnHQbhlGf5lrX61QigtaWxhLinc1pgtkecTefBeG/FF56ygdvETJrg/w3Q8pNZ6jv9eCfGLomF1LneP6ynCzzpXE1jIPax07XrzI21/mmXCfebh2tjPhJvgstx+NCPVXD6efypYFTQtiEWr7lQnL6QsF3RhZbEDpAhbUA57qz3buNYMzDTNAJy2ozHkAqzAZPvjxLNUEp/R4NIC7nmv6uBXTyiiYOrlmKJ1nWRLC3tJIfM0tf7t9Wcln7UYTI3X5/fP6cB42n26a+TzVsipnoCef9etqyZ46QDSKp+BBwkHnYeYxvJCBlAt8m9PK91cQ8Wai/qootcLnB2mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=igyMWVQaE0z9SOf6j/ASgAL7IDkzAOe6HF9eD2C8C7E=;
 b=XvFYNsGWvjgncYX/r7zqpkeOE5uogGApFwl2o/0Y63o9hv4pTfSFxwEAcuQtWR3QW4yC5VHD11NW9FMToQJ84VGAZGGYZpMpDfRw7zd4iGtxHWvdPaA7ZzX7BwdrYn/v3wUqCiwvmEFWCymJDvpHcMt5nYYcbfRKWheE66i2wqjpVYkd0dk4sduWHjoBsK79Whg+xRt6YW3WLAyannXyIWzeBDFEgRMZs0Zo+r7VMftjfchclh27ykV/y/hbcHB8+4UnxvEyLP/E2Xm9HKM61oKh5+4dY+dP/rYBt7VaN5OH7p8lV/lMrADQzSleEHxpDZdqKADI/yuNmCK/0tlNow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=igyMWVQaE0z9SOf6j/ASgAL7IDkzAOe6HF9eD2C8C7E=;
 b=aALRBZNfDNLuvfcyZupA2JajbVDDUbfSl5QbHMOgpS0tSazlI/ZS6LqVMOi6+7S36zIkNRvZVVPmCDraQDD1l8J/xSkUQuVcUYQ3hxsTa0k5QbGuhe5z2x44RYGU0V3diP1cu9T6Du7jmPetPTTUnCumsLiLsSJS60E9wvzdBsxtFZ66hxYG6yj+6z8b447k1x57SU13NjX/7cHHqQd6qGIGK4+jDTkopyuJuIZ5jA0nrN47qiLXGZmuGLOcQovzls1Yk+IQxgUaUNIXw6UTG3RhmUd6MpBP1th/OmqYlbyQvxp9p0jcU4MhBOsekZKG9esBOw/l96h/F2PJwzp6YA==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by LVUPR02MB11491.namprd02.prod.outlook.com (2603:10b6:408:39b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 18:52:14 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 18:52:14 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Mukesh R <mrathor@linux.microsoft.com>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
CC: "haiyangz@microsoft.com" <haiyangz@microsoft.com>, "wei.liu@kernel.org"
	<wei.liu@kernel.org>, "decui@microsoft.com" <decui@microsoft.com>
Subject: RE: [PATCH V1] mshv: Do not map mmio in map user memory ioctl
Thread-Topic: [PATCH V1] mshv: Do not map mmio in map user memory ioctl
Thread-Index: AQHdh4ZiNq5uQ1R3A0i9IxIRPL3NOLdWnXtQ
Date: Thu, 10 Dec 2026 18:52:14 +0000
Message-ID:
 <MN2PR02MB686394EBF7360D5DFA476FB2D4542@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261209023818.427268-1-mrathor@linux.microsoft.com>
In-Reply-To: <20261209023818.427268-1-mrathor@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|LVUPR02MB11491:EE_
x-ms-office365-filtering-correlation-id: d3851233-7294-4d91-8664-08df56eeb4e6
x-ms-exchange-slblob-mailprops:
 02NmSoc12Dcj/mAxI/NGvzdUkjNASRo/vUaNmTVQ6Kia9GTYv1VfLZIc5B36qLWo8JlKw9DziXkPFiP1cWcj9KzShYYYGFkGQXI4nIFVXBD3NGkR1yNcXYtYhzDmgejPHEEC2skysSnd/lzjlOXvQJ19svklzI9DHXv0mQXv9UGYIs+2gdH3f1tWaZIaUs2wgMEFpObrZdhD8+t1+uMGLcHmRumlXtqrbWBRTEOGE8FXNEG8VbtOx1tMo0TNzVGaMiVlRpXXuvqIgjmwAzEsipFPyUukiaCPKuVCtJLtZFBHnX/SqZBMj+B+6vxo+YtJ5lEzNA6Q8NbJgPiC+pZWVkSEGL9EeoFkqrrv0IvDkmDSa80KyEk8+OkP3Jd/Q9p/04op7EDBjOmIsNd9EfeG/kc3NPhcexZ+v2nXFSGgVHpPcmG2tBUSAqvJXVwChF8lCsYh8/zPwiqYrZtVcIwT12iUVZq8chQwkdWVGwxY2sOXYZAeVMMkYwOQGwECUh5J19UJJmvfnjflrZQiPYr9pY/8tPmMvhArdmDYDN2ZLR8+t6A1irGIlnu0z2xJKyr+Kr9LRu7zKvWiyy7Jt1qnA6MOceagT6GTRyoxc94SL+sl3TvZ0ICQdoWEfpQvCazbal6Pt/njLTmgVYTQphhrX0zH7iB2oL/32arRyaEa1wLaXuQwXV1E6wGbep3TwKQQePUaG+I7OdduHRPgPr9KRpqEynJlcPvZADfC9BIGlp+kR7jsIrs7KiuA4h+NI0+o
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|24021099003|37011999003|19110799012|31061999003|8060799015|8062599012|25010399006|41001999006|13091999003|51005399006|40105399003|3412199025|102099032|440099028;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?w4XxhNPY5ANJzBa0C13EYT+0Mhs6jOl7axxBTdqzTytPcqrrWWnPia+k2okB?=
 =?us-ascii?Q?YXMwajmjfk8iCSOsSXLecXb2apasvuX0zLe8GXwYdQ/yIXkdOYAurMC2LTsX?=
 =?us-ascii?Q?LeoxjPDgqR7bNT/GMPApCDXKD0opUf/VjPvFAVsFhVfdEg7LTR/Gq+/pWu5E?=
 =?us-ascii?Q?NGKXNq5MawMq9A5q7hAaz5GOhUtNit6hqQ+nGhuMnzYv5jL+iK1JTE7bxAJz?=
 =?us-ascii?Q?lN55heVbJH7jqTjaFoTnWPBNoVQpyZ/l33uJd2Peufyo49hbU9xA+ysm3QcL?=
 =?us-ascii?Q?KnnbeT0qsd3PjQFjv1OoYDVBnNUklvTuwi7CTXyAauAJoOuIXYDhEx8q/kBa?=
 =?us-ascii?Q?5RpCrLkzW7tfIgjzBwAUI/Ovg63JW3BHqy2EXXKX2GBA6u9oZpud7VJg7Plb?=
 =?us-ascii?Q?GI+8QFYBBZNhLdb+Sdh/r947jF63rQ5qqScapBj/Ek2sJc9ZhyXavw0M0a00?=
 =?us-ascii?Q?eaUQStCeclVdldiGAG3UuOKdijOJKBznZzHYwpBfv7ku31vxOXiz+lMb7j1S?=
 =?us-ascii?Q?ZDF4vsbLnItz8UN8jKSln4vDPZ5pmubQrHcmkLTyH+RTtm0elHX7kwqJJgDJ?=
 =?us-ascii?Q?FnY1YUTEaRNjh1COY5BBn76A8pQ9B3SaVkzYX2Y0H67DTGxs2EUff3aJNa+j?=
 =?us-ascii?Q?J6WYMRz45SvXi4wN6XgWs4s8RuoGUHCI/1r/3TgsmbQdy+Nyj8sIqQiQFSEK?=
 =?us-ascii?Q?BBC2DFLfADLjGxKmx567K0YER60VvohEbooUia084+vsij9u4vPeh/2f9wfn?=
 =?us-ascii?Q?/J15M6odJtbG6MMukyxs+Choz7ZcXJSJeqYEwDNUoKszS0T7FkwokEEyHZYg?=
 =?us-ascii?Q?BpOPqn9cH2COnYhSiok0tr2c8fvg0pJJqYtkidaXyRiTqwuEtqqEpVJVUjbI?=
 =?us-ascii?Q?bwBGvBvco07uB7ec9D4cEyke6g662RBNcQVCYE71woDqZTNz7rCRl7Qv3jl2?=
 =?us-ascii?Q?hl6FqNNhbSnMD8H0CnzPOd+rBzwl0GDU7oQHk1r+FTGEHVhDsiL+wqVLDuRg?=
 =?us-ascii?Q?PDFDJMevptx01xmdRC6GrLkylm0Mw1vnJ1oAfXkbwAIljDw=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Dh2iS8bS94DNyc0yBnPKWkV4MmgkgEjoUlkGAF0fXA2kIA3eVjm2sO7CCdUt?=
 =?us-ascii?Q?F7dR+IopeFSHCfAKEhlYmEVMHlUQopiKqnlXtTngVKJ5FGgSuVn2wiK42Ex9?=
 =?us-ascii?Q?Hq7f8pFDEZflPOMRZMGmVjfY5b8FzSAakb7av9fbPasRpLWOJ6bUCGGt9y45?=
 =?us-ascii?Q?/lZjMSBr0OcL4x7+dYkFAIvqBkFC1DEjJR83dUaVwSrcYH+tnLE9I4d0r8g7?=
 =?us-ascii?Q?7NIQ7WLjcgIkc2B0PyYGbv8FLts85pBrjuaDhzwYake6mnqXzLp5RDgM3k+i?=
 =?us-ascii?Q?oJYfTlSl4FENVbqlWjtk4a3Pi0xzZ7RYXVbGMlD+yy9l8G0oiz5FlHCTZEOc?=
 =?us-ascii?Q?kIHEOpes6DGHQkNfpv5HXu2+nBx/q0273o7JS9HC+X/Nu83KaBkHVbQPs5x2?=
 =?us-ascii?Q?NaCWeaT+vDnsPoWW9NikdmgwuRPUeTioXph1cRrldpTkgmL0T1sBlFygkkWw?=
 =?us-ascii?Q?h0L8N7Rk2bEvSzo4k8x+aIavB4jLUUurhevMg+yVq1KtIRuzzbmwIP5mnvyi?=
 =?us-ascii?Q?8QFABJ7Cs9eQy066DERvYuGMGCiZzwkrAsyY64mXhqM+B6UfjmU/XVHX0xxS?=
 =?us-ascii?Q?d/JJlyD7+9FqRtNwHY0VdhBlQpxfbmuNzRM4zyTJehxP6vvpUVGwWhCgwqBS?=
 =?us-ascii?Q?c8iFBZwC1XsBXGZO8d0aHOoGotl6GKuszz7sqpxXSD12Wfo0ta7QF065UwAc?=
 =?us-ascii?Q?LCysHMQtqx5bhiin8LgbcIBOprfemAsdvZ4w0tWDafdZaJB7Wd7nQF7lFYVl?=
 =?us-ascii?Q?hfDr+Lyo5xbY9Y5Ib7zIAt9czJfPZIRDulQc68d/fR4F6elD0JW1uOlRgibZ?=
 =?us-ascii?Q?OL2hY/WfT3pueSp8MqgR+j8uMmDzrS3cWcRmLNkcSEiD2CAsXnTX0nwIR/cd?=
 =?us-ascii?Q?HFAuQReNvJz/OMLFnSbv9nv+a6nL3JVj2K+g2h6YU4Q4y6HD4brA50ZdZMnv?=
 =?us-ascii?Q?adW7W0AaGPfjsDyI31hB5ejg+UWREXy04xjCaQ6Zsl7GAO5MKLH7xKaz4GVM?=
 =?us-ascii?Q?KGMCoPxxhdOu32Uxj7kWaCSXCnQoGQujimP68UExvirSq+l6Zzu4nxo0hlMH?=
 =?us-ascii?Q?PDQTpNsbJAm+PwaXGMmhdcohFkDnQ2+e8d5xSv4GbmNLs68j9j0xFAWv89Ve?=
 =?us-ascii?Q?1MI3cXhETY6Zi+w7uZf3KNmZgb7vmJFCe8KirZ3EBQ4vb75jcwi+9LiZKDbr?=
 =?us-ascii?Q?mta14PmsHXNuOoFTz+6Da0jSnbxr5LF39XVIo3WMqTUH+yxiNas/Q2EbQqaa?=
 =?us-ascii?Q?TE5h7fiurPsdsMjHfStAHqyzRcKSH5ZMzy56IuYgzrmYhnaNZnN489BtHa5+?=
 =?us-ascii?Q?fexV7eStrMCNDP8TAKgHY0poNCjG5rFSI2EUR35/w6rDY4HyxFaI+QNS/J6r?=
 =?us-ascii?Q?qF5Y/Y0=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: d3851233-7294-4d91-8664-08df56eeb4e6
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 18:52:14.6537
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR02MB11491

From: Mukesh R <mrathor@linux.microsoft.com> Sent: Tuesday, December 8, 202=
6 6:38 PM
>=20
> Currently, mshv_map_user_memory() snoops into vma to get the mmio pfn
> via vm_pgoff. This is not ok as no driver is allowed to snoop into the
> vm_pgoff outside VFIO, and moreover, VFIO doesn't store the pfn there
> anymore. So, if a malicous VMM calls this ioctl after somehow mapping
> the PCI bars, system will crash. This code accidentally got checked in
> during the big initial checkin. Remove it. Upcoming patches to add pci
> passthru support on mshv using iommufd will add support for mmio mappings
> on demand, so leave the create region logic in place.
>=20
> Fixes: 621191d709b1 ("Drivers: hv: Introduce mshv_root module to expose /=
dev/mshv to VMMs")
> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>

Sashiko seems to have a valid point about unhandled GPA intercepts.
Other than that,

Reviewed-by: Michael Kelley <mhklinux@outlook.com>

> ---
>=20
> V1:
>  - Reword commit log message, and add Fixes: tag.
>  - Remove unused mmio_spa parameter from hv_do_map_gpa_hcall()
>  - Nit code changes.
>=20
>  drivers/hv/mshv_root.h         |  1 -
>  drivers/hv/mshv_root_hv_call.c | 26 +++-----------------------
>  drivers/hv/mshv_root_main.c    | 27 ++++++++++-----------------
>  3 files changed, 13 insertions(+), 41 deletions(-)
>=20
> diff --git a/drivers/hv/mshv_root.h b/drivers/hv/mshv_root.h
> index 1f086dcb7aa1..6a5e7339f804 100644
> --- a/drivers/hv/mshv_root.h
> +++ b/drivers/hv/mshv_root.h
> @@ -281,7 +281,6 @@ int hv_call_create_partition(u64 flags,
>  int hv_call_initialize_partition(u64 partition_id);
>  int hv_call_finalize_partition(u64 partition_id);
>  int hv_call_delete_partition(u64 partition_id);
> -int hv_call_map_mmio_pages(u64 partition_id, u64 gfn, u64 mmio_spa, u64 =
numpgs);
>  int hv_call_map_gpa_pages(u64 partition_id, u64 gpa_target, u64 page_cou=
nt,
>  			  u32 flags, struct page **pages);
>  int hv_call_unmap_gpa_pages(u64 partition_id, u64 gpa_target, u64 page_c=
ount,
> diff --git a/drivers/hv/mshv_root_hv_call.c b/drivers/hv/mshv_root_hv_cal=
l.c
> index e761addda50e..f627011c632b 100644
> --- a/drivers/hv/mshv_root_hv_call.c
> +++ b/drivers/hv/mshv_root_hv_call.c
> @@ -183,7 +183,7 @@ int hv_call_delete_partition(u64 partition_id)
>=20
>  /* Ask the hypervisor to map guest ram pages or the guest mmio space */
>  static int hv_do_map_gpa_hcall(u64 partition_id, u64 gfn, u64 page_struc=
t_count,
> -			       u32 flags, struct page **pages, u64 mmio_spa)
> +			       u32 flags, struct page **pages)
>  {
>  	struct hv_input_map_gpa_pages *input_page;
>  	u64 status, *pfnlist;
> @@ -191,13 +191,10 @@ static int hv_do_map_gpa_hcall(u64 partition_id, u6=
4 gfn,
> u64 page_struct_count,
>  	int ret =3D 0, done =3D 0;
>  	u64 page_count =3D page_struct_count;
>=20
> -	if (page_count =3D=3D 0 || (pages && mmio_spa))
> +	if (page_count =3D=3D 0)
>  		return -EINVAL;
>=20
>  	if (flags & HV_MAP_GPA_LARGE_PAGE) {
> -		if (mmio_spa)
> -			return -EINVAL;
> -
>  		if (!HV_PAGE_COUNT_2M_ALIGNED(page_count))
>  			return -EINVAL;
>=20
> @@ -228,8 +225,6 @@ static int hv_do_map_gpa_hcall(u64 partition_id, u64 =
gfn, u64
> page_struct_count,
>  					break;
>  				}
>  				pfnlist[i] =3D page_to_pfn(pages[index]);
> -			} else {
> -				pfnlist[i] =3D mmio_spa + done + i;
>  			}
>  		if (ret)
>  			break;
> @@ -269,22 +264,7 @@ int hv_call_map_gpa_pages(u64 partition_id, u64 gpa_=
target,
> u64 page_count,
>  			  u32 flags, struct page **pages)
>  {
>  	return hv_do_map_gpa_hcall(partition_id, gpa_target, page_count,
> -				   flags, pages, 0);
> -}
> -
> -/* Ask the hypervisor to map guest mmio space */
> -int hv_call_map_mmio_pages(u64 partition_id, u64 gfn, u64 mmio_spa, u64 =
numpgs)
> -{
> -	int i;
> -	u32 flags =3D HV_MAP_GPA_READABLE | HV_MAP_GPA_WRITABLE |
> -		    HV_MAP_GPA_NOT_CACHED;
> -
> -	for (i =3D 0; i < numpgs; i++)
> -		if (page_is_ram(mmio_spa + i))
> -			return -EINVAL;
> -
> -	return hv_do_map_gpa_hcall(partition_id, gfn, numpgs, flags, NULL,
> -				   mmio_spa);
> +				   flags, pages);
>  }
>=20
>  int hv_call_unmap_gpa_pages(u64 partition_id, u64 gfn, u64 page_count_4k=
,
> diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
> index cc2cfce2aefd..f2ecf8aa9341 100644
> --- a/drivers/hv/mshv_root_main.c
> +++ b/drivers/hv/mshv_root_main.c
> @@ -1345,16 +1345,8 @@ static int mshv_prepare_pinned_region(struct
> mshv_mem_region *region)
>  }
>=20
>  /*
> - * This maps two things: guest RAM and for pci passthru mmio space.
> - *
> - * mmio:
> - *  - vfio overloads vm_pgoff to store the mmio start pfn/spa.
> - *  - Two things need to happen for mapping mmio range:
> - *	1. mapped in the uaddr so VMM can access it.
> - *	2. mapped in the hwpt (gfn <-> mmio phys addr) so guest can access it=
.
> - *
> - *   This function takes care of the second. The first one is managed by=
 vfio,
> - *   and hence is taken care of via vfio_pci_mmap_fault().
> + * This is called for both user ram and mmio space. The mmio space is no=
t
> + * mapped here, that should happen later during intercept on demand.
>   */
>  static long
>  mshv_map_user_memory(struct mshv_partition *partition,
> @@ -1363,7 +1355,7 @@ mshv_map_user_memory(struct mshv_partition *partiti=
on,
>  	struct mshv_mem_region *region;
>  	struct vm_area_struct *vma;
>  	bool is_mmio;
> -	ulong mmio_pfn;
> +	size_t vma_sz;
>  	long ret;
>=20
>  	if (mem->flags & BIT(MSHV_SET_MEM_BIT_UNMAP) ||
> @@ -1372,13 +1364,18 @@ mshv_map_user_memory(struct mshv_partition
> *partition,
>=20
>  	mmap_read_lock(current->mm);
>  	vma =3D vma_lookup(current->mm, mem->userspace_addr);
> -	is_mmio =3D vma ? !!(vma->vm_flags & (VM_IO | VM_PFNMAP)) : 0;
> -	mmio_pfn =3D is_mmio ? vma->vm_pgoff : 0;
> +	is_mmio =3D vma ? !!(vma->vm_flags & (VM_IO | VM_PFNMAP)) : false;
> +	if (is_mmio)
> +		vma_sz =3D vma->vm_end - mem->userspace_addr;
>  	mmap_read_unlock(current->mm);
>=20
>  	if (!vma)
>  		return -EINVAL;
>=20
> +	/* Upon mmio intercept, entire region will be mapped */
> +	if (is_mmio && mem->size > vma_sz)
> +		return -EPERM;
> +
>  	ret =3D mshv_partition_create_region(partition, mem, &region,
>  					   is_mmio);
>  	if (ret)
> @@ -1400,10 +1397,6 @@ mshv_map_user_memory(struct mshv_partition *partit=
ion,
>  					    HV_MAP_GPA_NO_ACCESS, NULL);
>  		break;
>  	case MSHV_REGION_TYPE_MMIO:
> -		ret =3D hv_call_map_mmio_pages(partition->pt_id,
> -					     region->start_gfn,
> -					     mmio_pfn,
> -					     region->nr_pages);
>  		break;
>  	}
>=20
> --
> 2.51.2.vfs.0.1

