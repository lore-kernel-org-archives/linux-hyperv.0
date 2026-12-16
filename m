Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797432925;
	b=K4IDXDqylmaStUN7g9r1vylKibXgz63/vwMrJ8Z7hwtPfcanFPVty/Lkf/YRnJJCH5BZ
	 jqCpyvFkco3Ou8swpwe16meKFte0hrJPEo/eUo6SuC7WgUm58Oii0mA+UihMbzeaVmec4
	 V2HU8lgfggKC/5eqzQuoi0gzQqO/7f61b/J87Sr1dt9hqSTkC4ZhEEM7gDEPywhdHIAuq
	 zWMagOEdgdKppapeMEao84CbnbhFegol0fsE7P6+kkJQbtPjv1v40B0ALWaKpTfnwC/Tr
	 PNGTN/EyIeUhVs/Ngq0htehtV3kgz+EfR76zlBO+Z6tfbPuMj5m4kHpUY1utU+dY/EA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432925;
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
	bh=RcVPtYc9LHzy46LKfJL/ShhBcLurh/EYtX9mbyx1GG8=;
	b=fFGZ5TNRrm4rBbtY5bcMmlvgymvl4nPcnfnTzPexvd8hl8eEJjscu601lQfZrBbVRh6X
	 FVdyboOTKiRF1iMkZWWulqUNampEGC3TzuA1E1WwNceEUe24m7u6FiWhtDX4OsQQ+x9Rm
	 +SfpkEKo9WRzhPRQ+6yltQZyXmODE7/w5vmPj4BQ2ZVU/EUdH/fsivnO1rb1odkT/4xHG
	 Q+2Qnmf5Uo1Q4FTusc77yByFJGOgXQYtj+Gis2uYk6ezB0Vg+wdNyUCl0DGXLfPf/L2EA
	 bzRMxjpXsGfbxqJLz+GK27GKrF5HAAs6VZ6Yhdm8VAO4C5fIM3U5FYwFsUjXm/UFwVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=L2B2+kOs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.34
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010034.outbound.protection.outlook.com [52.103.10.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B0B606A326;
	Wed, 16 Dec 2026 14:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30B0B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=L2B2+kOs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iZJtXGRyxKiNszi5Za+Yg/KvVg6oTYHPkJo4ETmAPraaQ8tBK5+iIpgf59EnOp8wHSWuxLd/X6pwJsV5Bpi9te9UM8aElPJ9sumc/7IUk/vDJvHLmo75tnzx9bZJm0p484aeSV19p/1mEZUT+ghB3/mAAOK0RoNiwJx0zvRnORt7u8m64ugSg7xhuWd7R7h3e8U4thBuU1I+f+P8zMdHlm4G6weMHHbO2UMv64dbJuules7jIfE0AEmIWN2hzGoXNjojvMvyJ3EeETScU+BcGEA7fY12Vvbt3AAb7ZrIgs6hBjPn9sF9TBcLJ9zZU5QRP9bBePdYXTNoeGoWz9xnOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RcVPtYc9LHzy46LKfJL/ShhBcLurh/EYtX9mbyx1GG8=;
 b=vIdz+TyhX6BcpUdRByPo4WucMf95T97ldferAhEzJY2qxCHKSf8V2TzykavvNfRNcxVtT203KMhLkDait33yalAVEbgm5JH89ojVc3/1Syb8+ikijkKJasdTC61Gwg41N8xL7fzdKjitU6H9SeC6C6Wbl10qQJXd323fKt+Zw5LyHUGftFydNKcFmsHOU79e13KsKJLmd14+byMckru6TP9LEsQlfxXTfNaJ/EKNohT1+Ttm6QGHcrs+ACJaJdVLGg/AUs5MZnKZHhk6E2qomFaMjCsigIGlumIXIyAGnv1DNxmI+zfwJOmr4Dv+i/k2HEvNgDP2s5ofIXkPNqlebA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RcVPtYc9LHzy46LKfJL/ShhBcLurh/EYtX9mbyx1GG8=;
 b=L2B2+kOsSnTm3fFEE1H1Z4mcYvoLMrtxVGgGbUqnbWIfInTqZViTG5tsXfm2QTwZ7ovBQRYs+4c7kojqzwIFSTY0Kz1AqP/u3JpuhB6p8lOOg42ek1yC7xwlIjkPD1sPODQKOJ1MGOe/o+ftPr5JAT+Y2bbWz2BdMnT+IZzYrLvjOa4YXHCnTJc+0btTION6RnAVgFWpvo5U6aaSu6xdzabXCtnRtVETVj8YqqEZU/cFhghc6UuJ+sJSqE8cUbcSowYkhSfAWQvfHsSFMMImAL3LSNYLHXWh4mYxCYd6r33ialsdMSyyQa+jRnmDWWhl3od3ExiGMzXHDsRQPW3EyA==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by BL4PR02MB12060.namprd02.prod.outlook.com (2603:10b6:208:616::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 14:55:23 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 14:55:23 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Thomas Gleixner <tglx@kernel.org>
CC: "haiyangz@microsoft.com" <haiyangz@microsoft.com>, "wei.liu@kernel.org"
	<wei.liu@kernel.org>, "decui@microsoft.com" <decui@microsoft.com>,
	"lpieralisi@kernel.org" <lpieralisi@kernel.org>, "kwilczynski@kernel.org"
	<kwilczynski@kernel.org>, "robh@kernel.org" <robh@kernel.org>,
	"bhelgaas@google.com" <bhelgaas@google.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>
Subject: RE: [PATCH v4 1/1] PCI: hv: Spread load across CPUs when selecting
 effective affinity CPU
Thread-Topic: [PATCH v4 1/1] PCI: hv: Spread load across CPUs when selecting
 effective affinity CPU
Thread-Index: AQIsrjU9u1d8LRb5eL4uOM7V6WnKIgIQ5j0XtrD2tQA=
Date: Wed, 16 Dec 2026 14:55:23 +0000
Message-ID:
 <MN2PR02MB68637CB9E64AE4F685D7B595D45E2@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261101021928.52649-1-mhklinux@outlook.com>
 <aww87E-SZl-fT9Hu@debian>
In-Reply-To: <aww87E-SZl-fT9Hu@debian>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|BL4PR02MB12060:EE_
x-ms-office365-filtering-correlation-id: d08fe561-59fc-4c01-bb83-08df5b849cd1
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|25010399006|24021099003|19110799012|8060799015|13091999003|8062599012|31061999003|37011999003|15080799012|40105399003|10035399007|1602099012|102099032|3412199025|4302099013|440099028;
x-microsoft-antispam-message-info:
 =?utf-8?B?R0NPbEZvcXowUC9mOXpVM0NSdlUrM0NoVTQ1YzJRYzlNV0NWSWxKMXJ3dG15?=
 =?utf-8?B?c1doZkw5cUl1R1l0WDRHajdmR3Z6anpsOWxYSG15ZHR0RnFTbVo2ZGs0Q3Ev?=
 =?utf-8?B?QkRZZmQvSmFzdlpReGFrMTJla1hrZEJhcWFPdHArOFNEVnhJdTlGaGdGUGRv?=
 =?utf-8?B?UjhhaHdNeVBBWHg0RE5ZSnQ3Y3JTN3Q4L2l3WG1iZUlFWEtPY0l4Q0tqMndz?=
 =?utf-8?B?Y1Q0MUUrMmhSanI3NGxXc2ZjQUxUMGRPTDkwZjBtUStWNmtySkFkQ09FSVgz?=
 =?utf-8?B?cXd1VUhhVHdIOFMxakVVVDZubDNNZkhiYUtWa0w2aGxFU0V6SGgxRCs2bXY3?=
 =?utf-8?B?YStRZHZPRElSbjhFaExubGNjMnR5eGNScjRSYzZueFpyNS84VE0wb0hJYlRm?=
 =?utf-8?B?Y0VKa1BBN1k4blNlQmlWdGM0NjNPSGJGcTQxakVScG13RDg4TWpaQzlvZVZP?=
 =?utf-8?B?Rk9Ba2x2aHAwMGROcXR4ZHBJaStQcGdCQllxNFVtRHJ0NnpyZTRQQnBpaHdG?=
 =?utf-8?B?NGY0cHdvVEJERVRJVmUzdkVOQWNtZjh3aGJwNkc4VE94STFDT3hVdVQ3Si9T?=
 =?utf-8?B?VVRhTGJBWkdXc0N0M2xvWE1ETUV2eDdhUmhKbnkzc2RKMFE4V3VmNElXZ0Fq?=
 =?utf-8?B?c1VxMmtoQlptYjUwTW13ZHc3OFJ5SWpHbGwzZ0VvNlJqejZ4bldxWVZMSGht?=
 =?utf-8?B?WHpzRy85WVJVaDhqUlZpY0M5V2g4c1NXeXRxbUMwcnZLQWQ3Y2pYbnUwRUk4?=
 =?utf-8?B?ZjJnUWlQQU9Wc0hpdC80WXBkbTZqRXlTekpFYnorTnBzU1ltS1BtQnZUMEZN?=
 =?utf-8?B?bUxlRndkWlNrYkJERS85SDNUL2FlRW1DV01sdGRhdElwbFArREZsd0IrZ25Q?=
 =?utf-8?B?dnhtMENqQ09TQmovOGNCNDBsZWZ2MjBBdjBwTkxYT203YnBOYzY5RTJuUStk?=
 =?utf-8?B?dGdvL21yQmRtUUc4RmEyNENWMTFkeURmUU5UY2FIekdiaGE0VnZpMkcwUjdr?=
 =?utf-8?B?SVRKQjVVNzdlZUtGNm1HajVqTURTMGRWZkFRSUIwdUwvVkJDb3g2NGpab1Va?=
 =?utf-8?B?bXRJS2MxQ1N3d3c0NW0xcEw4Z1N5STRyeVhwcVVjM3FXa3BOdFRPT0xidVNk?=
 =?utf-8?B?Y01GdEYwVkMxRGVXR1l5NFF6WW1hdHRLeW53Mk02dlVscElRV1lFbVgvRVFz?=
 =?utf-8?B?QXhFa1RRblg5bU1zU1gzLzFjaXVudGhzbWt0SE16dVd0YkhwWXQ0UzU1ZFkv?=
 =?utf-8?B?eFo4MXFrb3dKc1ZscFRiYVNLZzJURnBoZERNQTYxWG9tWjRVdTFRTmhNSjlG?=
 =?utf-8?B?aW5NMEhHa0xEZks5Szg1K2FUZmd2YjNkQmFiUU9Ja2xvM1dDVlJlc3BHYXN5?=
 =?utf-8?Q?jC3f+EK1T6iby7iqBykOZ3tnR/xJUfoo=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?U0FtdWFoZ21PVUQ2SDdpazZWRlJXNnpDdC9SOXpLQ1BEQ2VFbDZ5cGFJU0lF?=
 =?utf-8?B?ZFRlQkNlY3h5S3UxUTFxam1QenB0cjRURHd3ZTR1cXNTUHVnaHlBMTlrMUtu?=
 =?utf-8?B?cDlWMXAwVWtVc1NZand3SnVEeHJqQ1ZnUEZKMzlTdXpwWnBvMHZPUzl3RG5n?=
 =?utf-8?B?MVR2TGxXMjZzYTVaMXRFTDczRHhlUTQ5TXl3K2NkNXdwcFJiOVhJSjFiS2JF?=
 =?utf-8?B?bmV2OE9zSXhKeFl3NW0xdW5OcjhtTVJHOGpSdzcrbEpRaS9ab3dJZjE3Mitl?=
 =?utf-8?B?b3F1YnpFaVhGWVhGaE1tMzgrQ2M2U0JHOEQ4aFhMU3MxOXc3YS83OWttRkNV?=
 =?utf-8?B?VW5RNHIyOTllWlFpUU5kRitwTldVQ3hkMlNVdjFiSWEvV1dLWElYbWI2NW5w?=
 =?utf-8?B?djJJeVNBKzFQY1M0dEVROHh4SWpOVUYzdXZHcHl0T0d3VWZrcEdoaVVLQnVa?=
 =?utf-8?B?Vk9wbEpCZFA2cUwxRDhxdXNRS2VXK1M1QzJrU01lTU5ySllBZnpWYjRTOWFR?=
 =?utf-8?B?V2l2TmY5bjZJOStWWFR2L005ZnF0ZC82bE9WZXpWS21uci91b3BKU1pwNFFK?=
 =?utf-8?B?N05NQTBESk9SU0UydEpNVWdXWUFFdFkrcitEd3lyL1NnY2htaHNVVDBQc05M?=
 =?utf-8?B?UEVoRVdDWUNuYkF2cTNLT0hmd25EbXkvZmFUZXgybEhxK0Z1OXN5dGlxY2N1?=
 =?utf-8?B?YWYzdlhqcmdOclB1OE9JN0lVZjJWVWE1TklucTRJek5SejJwSjBSUVgvajdL?=
 =?utf-8?B?SWRTSHdjYzhuUnR2Z2plby9FeGNLU2hQUUx1UkdWVTRSRG5zQ1FxK2dvQXRy?=
 =?utf-8?B?OFUxelZhMThUNzBhL1QwVmtXNmlabjRWUW1pVHJ3c0tHTThaODgxei9sNHlm?=
 =?utf-8?B?SW0yUWk1RjRGTFU1Y1JGTHA0Z0hiRE1WUnVuSlhlRUJsZjJLMHFVSmVncmJ0?=
 =?utf-8?B?U01XQkh1OS96NGhMMmZqS0V1dVNCSHprQUdCVFN0VE1CdzdQZGltOVRJK1li?=
 =?utf-8?B?aVJ3VTZydXRWeGxvbndqL1RGUkJCZWhZZlBBZ3R4VGxaNEQ2U3BEV2hQRkk0?=
 =?utf-8?B?bzYwWWJZbHJFaWZHbmU3S1BwZjlDelg4RG5YRU1GN2djWFpCZGN4dVhjTm5k?=
 =?utf-8?B?RGdjd2RtdnBCTnprZFlOTk95a0QzSUcwQmZQK3I4dWtiSWRESlVYd2QweE9z?=
 =?utf-8?B?cVIrU2VsY1pDSUgxTkN2cG4xK3hJYVlMMWZrQ2M0bDlsd3QyT0ZuU0dPazVG?=
 =?utf-8?B?Sm9Uamw5b0g5amVnQm5nYzE2a3lJdnVNdUcyS2NwTEEyQUZrbXNYeVUwTW1k?=
 =?utf-8?B?ckdJWmFtNlFGNmVNWDRQVG5PSStXUHl3a0RNaFp6eUZUczMrakozdHNjaEY1?=
 =?utf-8?B?RFVudVRqaFZzMEEyVnp1ODMwYUFDRXNDQXMveVVwTUkybnczL2dJelVOdVhQ?=
 =?utf-8?B?bTdnTHY5WlpsNTliOC9VQUxENHdSVFc5VUpIZjhNQ3RwTm9RT3VqQmpTeVVO?=
 =?utf-8?B?c2xoL2llcDk3V1ZReUNRMWJrZVdGNG9hYzB3a2s4YWVHOUZLQmJyRHVDRnVa?=
 =?utf-8?B?b1k5dVN0cDZKa1QvVG4zNXVacjhrZlpzWEZFdmhNbGlmc3ltdGlIeERJUXR1?=
 =?utf-8?B?bnE3SEdSS0VsLzR0cnFNZk5jdExkb0NjWFVQTzNqMlZlV2ZwTGdEOWZwSDEr?=
 =?utf-8?B?RERqRGlMZk5pRnE4dCtzWHBOMGNuRUdsZXF1ZUtlSktGSUFDYTNSVFBRYklq?=
 =?utf-8?B?dHdPQWZJV21yWDdHc3paWnpHSWxyQldRa3RSUE53VWZhSzB0MjNJeVl4cjNL?=
 =?utf-8?Q?R1suSRKDnsv6ShUlEzw8I8F0jrLZOLrexc6VM=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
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
X-MS-Exchange-CrossTenant-Network-Message-Id: d08fe561-59fc-4c01-bb83-08df5b849cd1
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 14:55:23.4137
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR02MB12060

RnJvbTogTWFuaXZhbm5hbiBTYWRoYXNpdmFtIDxtYW5pQGtlcm5lbC5vcmc+IFNlbnQ6IFN1bmRh
eSwgTm92ZW1iZXIgMjksIDIwMjYgNzowMSBBTQ0KPiANCj4gKyBUaG9tYXMgKGZvciBpbnB1dHMg
b24gSVJRIGFmZmluaXR5KQ0KDQpUaG9tYXMgLS0NCg0KQSBnZW50bGUgcGluZyBvbiB0aGlzLiAg
VGh4Lg0KDQpNaWNoYWVsDQoNCj4gDQo+IE9uIFNhdCwgT2N0IDMxLCAyMDI2IGF0IDA3OjE5OjI4
UE0gLTA3MDAsIE1pY2hhZWwgS2VsbGV5IHdyb3RlOg0KPiA+IEluIGEgc3lzdGVtIHdpdGggbXVs
dGlwbGUgZGV2aWNlcyB3aXRoIHRoZSBzYW1lIGNvbmZpZ3VyYXRpb24gKHN1Y2ggYXMNCj4gPiBO
Vk1lIGNvbnRyb2xsZXJzKSwgdGhlIGFmZmluaXR5IG1hc2tzIGFyZSB0aGUgc2FtZSBmb3IgYWxs
IHN1Y2ggZGV2aWNlcy4NCj4gPiBMaW51eCB0eXBpY2FsbHkgbXVzdCBzZWxlY3QgYSBzaW5nbGUg
Q1BVIGZyb20gZWFjaCBtYXNrIHRvIGJlIHRoZSBlZmZlY3RpdmUNCj4gPiBhZmZpbml0eS4gSWYg
YSBmaXhlZCBhbGdvcml0aG0gaXMgdXNlZCwgc3VjaCBhcyBwaWNraW5nIHRoZSBmaXJzdCBDUFUN
Cj4gPiBpbiB0aGUgbWFzaywgaW50ZXJydXB0cyBmcm9tIG11bHRpcGxlIGRldmljZXMgYXJlIGFz
c2lnbmVkIHRvIHRoZSBzYW1lDQo+ID4gQ1BVcywgd2hpbGUgb3RoZXIgQ1BVcyBhcmUgbm90IGFz
c2lnbmVkIGFueSBpbnRlcnJ1cHRzLCBwcm9kdWNpbmcgYW4NCj4gPiBpbnRlcnJ1cHQgbG9hZCBp
bWJhbGFuY2UuDQo+ID4NCj4gPiBPbiB4ODYsIHRoZSAiQVBJQyIgSVJRIGNoaXAgYXZvaWRzIHRo
aXMgcHJvYmxlbSBieSBzcHJlYWRpbmcgdGhlDQo+ID4gaW50ZXJydXB0cyBhY3Jvc3MgdGhlIENQ
VXMgaW4gYW4gYWZmaW5pdHkgbWFzay4gSXQgdHJhY2tzIHRoZSBudW1iZXINCj4gPiBvZiBJUlFz
IGFzc2lnbmVkIHRvIGVhY2ggQ1BVLCBhbmQgY2hvb3NlcyB0aGUgQ1BVIGluIHRoZSBtYXNrIHRo
YXQNCj4gPiBoYXMgdGhlIGZld2VzdCBhc3NpZ25tZW50cy4gQmVjYXVzZSBIeXBlci1WIHZQQ0kg
ZGV2aWNlIElSUXMgZXZlbnR1YWxseQ0KPiA+IHBhcmVudCB0byBBUElDLCB0aGUgc3ByZWFkaW5n
IGRvbmUgYnkgQVBJQyBhY2NydWVzIHRvIEh5cGVyLVYgdlBDSQ0KPiA+IGRldmljZXMsIHNvIGFs
bCBpcyBnb29kIGluIHg4NiBzeXN0ZW1zLg0KPiA+DQo+ID4gT24gYXJtNjQsIHRoZSAiSVRTIiBJ
UlEgY2hpcCBmb3IgdGhlIEdJQ3YzK0lUUyBkb2VzIHRoZSBzYW1lIGtpbmQgb2YNCj4gPiBzcHJl
YWRpbmcgZm9yIExQSSBpbnRlcnJ1cHRzLiBCdXQgSHlwZXItViBwcm92aWRlcyBndWVzdCBWTXMg
b25seSB3aXRoDQo+ID4gYSB2aXJ0dWFsIEdJQ3YzLCBub3QgaW5jbHVkaW5nIGFuIElUUyBvciBM
UEkgc3VwcG9ydC4gSVJRcyBmb3IgdlBDSQ0KPiA+IGRldmljZXMgb24gYXJtNjQgYXJlIG1hcHBl
ZCB0byBTUElzIGFuZCBwYXJlbnRlZCB0byB0aGUgIkdJQ3YzIiBJUlENCj4gPiBjaGlwLiBUaGUg
R0lDdjMgSVJRIGNoaXAgYWx3YXlzIGNob29zZXMgdGhlIGZpcnN0IENQVSBpbiB0aGUgYWZmaW5p
dHkNCj4gPiBtYXNrIGFzIHRoZSBlZmZlY3RpdmUgYWZmaW5pdHksIHByb2R1Y2luZyBhbiBpbnRl
cnJ1cHQgbG9hZCBpbWJhbGFuY2UNCj4gPiBmb3IgSHlwZXItViB2UENJIGRldmljZXMgaW4gYXJt
NjQgc3lzdGVtcy4NCj4gPg0KPiA+IFRoZSBIeXBlci1WIHZQQ0kgZHJpdmVyIGFscmVhZHkgaGFz
IGFuIGFybTY0LXNwZWNpZmljIElSUSBjaGlwIHRvDQo+ID4gYWxsb2NhdGUgYW5kIG1hbmFnZWQg
U1BJcyBmb3IgdXNlIGJ5IHZQQ0kgZGV2aWNlcy4gU29sdmUgdGhlIGltYmFsYW5jZQ0KPiA+IHBy
b2JsZW0gYnkgZXh0ZW5kaW5nIHRoaXMgSVJRIGNoaXAgdG8gaW1wbGVtZW50IGEgInNldCBhZmZp
bml0eSINCj4gPiBmdW5jdGlvbiB0aGF0IHRyYWNrcyBTUElzIGFzc2lnbmVkIHRvIGVhY2ggQ1BV
LCBhbmQgY2hvb3NlcyB0aGUNCj4gPiBsZWFzdC1sb2FkZWQgQ1BVIGFzIHRoZSBlZmZlY3RpdmUg
YWZmaW5pdHkuIFRoZW4gaW52b2tlIHRoZSBwYXJlbnQNCj4gPiBJUlEgY2hpcCAoR0lDdjMpIHRv
IGFjdHVhbGx5IHNldCB0aGF0IHNpbmdsZSBDUFUgYXMgdGhlIGVmZmVjdGl2ZQ0KPiA+IGFmZmlu
aXR5IGluIHRoZSB2aXJ0dWFsIEdJQ3YzIGhhcmR3YXJlLiBBcyBhIHJlc3VsdCwgSVJRcyBhcmUg
c3ByZWFkDQo+ID4gYWNyb3NzIENQVXMgbGlrZSBvbiB4ODYgYW5kIGludGVycnVwdCBsb2FkIGlt
YmFsYW5jZXMgYXJlIGF2b2lkZWQuDQo+ID4NCj4gDQo+IEknZCBsaWtlIHRvIGdldCBUaG9tYXMn
cyBvcGluaW9uIGhlcmUuIEhlIGFscmVhZHkgaGVscGVkIHVzIGltcGxlbWVudCB0aGUgSVJRDQo+
IGFmZmluaXR5IHN1cHBvcnQgaW4gRFdDIGRyaXZlciBbMV0uIEZyb20gbXkgaW5pdGlhbCBsb29r
LCB0aGlzIHBhdGNoIG1vc3RseQ0KPiBkdXBsaWNhdGVzIHRoZSBHSUMgSVRTIExQSSBpbXBsZW1l
bnRhdGlvbi4gU28gSSBuZWVkIGFuIEFjayBmcm9tIFRob21hcyB0bw0KPiBjb25maXJtIHRoaXMg
aXMgdGhlIGNvcnJlY3QgYXBwcm9hY2guDQo+IA0KPiAtIE1hbmkNCj4gDQo+IFsxXSBodHRwczov
L3BhdGNoLm1zZ2lkLmxpbmsvMjAyNTExMjgyMTIwNTUuMTQwOTA5My0zLXJyZW5kZWNAcmVkaGF0
LmNvbQ0KPiANCj4gLS0NCj4g4K6u4K6j4K6/4K614K6j4K+N4K6j4K6p4K+NIOCumuCupOCuvuCu
muCuv+CuteCuruCvjQ0KDQo=
