Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796757249;
	b=ykHHGpMluPBJZ77Zr+99Q1CVHfxs8/GzcDNaLuQrS/ZwiCAKup4UnF5GE1iY7lUoMf2H
	 zfzYjkM+P4DUQT/T3fP5alFah+Lep6tePqepxf1u0+YZysFNVbCt3alBdzgw907TJTevH
	 3ILLU35FSvZrmkY3Xs2lkBFRQJ0cANL1D7JBh4l72mv6Y5P7TxMcs2JKtdMh0qvbznlBc
	 KSSnemuT1r+Cc6TYrbY1WR93AhYGTUlT9yPayaqYjdc6Qki1jLEqKHcw73cPJkdrrG+7g
	 k4/n4t7lHhYL0/XHi6i4C9r1XBY7INgjj9ZOX9Q9L6jtObs/D0tdkbnp4ZtvPOE4jBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757249;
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
	bh=3ZxzpHaIgqlecr2JEgUXDZX3vFUA5oHAhhaOWtDEPjg=;
	b=vFtpA1s6Bq4+lB4QW3oF6Cj2OIVf/O6g26n0aWr+8cdIT+Wtm0ZLs9oO6G5JN5vdxC/v
	 T7/vfixI+9eINn+UKNUoWAYA6RL73mhTKZo+V670/SB6XDBNsbufnj/pRO6c1BuEKDJKV
	 CNqLkTbgyIfJbJB6XEbLEyQ8ZmJ+dmoiQU7IqbPzjhiN9vZWdFJmDIEFeV6M/eoGbKjfz
	 uAFnZMLlAr/PHnTD+lT/goXvuncLdY+8+qpt1BmLK9vVJjNEdeyFbqbDLClXrbhGMbvxK
	 NkhYq8yVQOdvkYExN1d7MLFBbW8U0seMmFWeTdR4gFI4Y+7SvJJIZWu6TQ95RwQ03Hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=EeD6nIXf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.38
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azolkn19011038.outbound.protection.outlook.com [52.103.12.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7FD606A681;
	Tue,  8 Dec 2026 19:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F7FD606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=EeD6nIXf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TO90T9UATIJPWpR8NOhqATEJA3UzyZm7fZUI3OmDpPPLkkEjQOKBvDo1yUity2fNKv5d4QP2+D7zWBG7a51igZsgkpcvl0DseKVpXko4uBMueNJCx2I56rHCpTN/A8Ostgl9BoZ9me7ETiNcLKabcaI2/O30blfmWR5Q9+E8YOa86D8TWZ6RlvD/ys6v7mJ/uOv4Qh7qN4kxrjmMM0Re02qbpS0d5CF0JLD+mUUgSTyI2CjyZUJZGepFBQC9IoZqzRRDCXrXFDP2m1DcYDp2i3aoQRuBdqjZ5H5iODcNsN5i/b004wJq9UU5Gl38P30TBWAlUm2IXRR6PRZTu9nhow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3ZxzpHaIgqlecr2JEgUXDZX3vFUA5oHAhhaOWtDEPjg=;
 b=mIRmxMPz8xM4I2BK939PiE4blD4X8mE8e3xBMznft/Bk2JnG1dAKebKlK1R6rVbd5C/M7S99p4TmKdySrB6iU4oCIEYuS0n2MMousku5bK0neEqo/B6B6iN351uBfYk+80cXdFST7p8KzsD31dZ9PA78MnZ8org7E20WmFeoyqAZRctupoJbrG721+6r61EJKGuv+0CIT4USi/om+QGrZlMH4cB5aUwv5o/q6/UEmh5CqnAVKva3ZghGCEpaO05AyjZXscBgM5vuV3egYzRgbn4tRN5kIyiiLYq0dwQ7IwlbkgUZBvuDja7xKkw99j3MoCvblS2ZvisefKK4WZ3vag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3ZxzpHaIgqlecr2JEgUXDZX3vFUA5oHAhhaOWtDEPjg=;
 b=EeD6nIXfwAhap0C1g4mMkjxpQ7plAS5kZmliqgKwnaXXR87IiG/mcuEdw0WENaHVlts7DDTbhWmWluASREoxkVyNQMwC3e6Ikul8ixQmLfBHhq7MMEiVs96sTKbQIPNwVXaymS4UawO5QD01NvfpzwCAQofCxEh4viZi1o67XFZymE3PrGFj6hdx/YYj+4lcvFMUtJZK86tg3T2l9RizW5rCBI1HD3//axuGBy7I7AiDmRLW2gsWBzQ+ugessIACAYZGzgN4d9s6vVt9OoB24NLM0a4Qy1aU1MYTdb1wEd6t6byrHt5at+28DprlEIQpeWSr/AVHhNgFsdJ4RwiITw==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by IA3PR02MB10748.namprd02.prod.outlook.com (2603:10b6:208:50c::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 19:14:05 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 19:14:05 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Mukesh R <mrathor@linux.microsoft.com>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
CC: "haiyangz@microsoft.com" <haiyangz@microsoft.com>, "wei.liu@kernel.org"
	<wei.liu@kernel.org>, "decui@microsoft.com" <decui@microsoft.com>
Subject: RE: [PATCH v1] mshv: Do pre-commit before mapping a guest VM GPA
Thread-Topic: [PATCH v1] mshv: Do pre-commit before mapping a guest VM GPA
Thread-Index: AQHdfHF5RkIfzAAr8EauXlzj2J8dNbdTl7Ew
Date: Tue, 8 Dec 2026 19:14:05 +0000
Message-ID:
 <MN2PR02MB6863762A9DC0655BDE77306CD4562@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261125001054.1057035-1-mrathor@linux.microsoft.com>
In-Reply-To: <20261125001054.1057035-1-mrathor@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|IA3PR02MB10748:EE_
x-ms-office365-filtering-correlation-id: 216b1dc9-d53c-4f58-c0c2-08df555f6d95
x-ms-exchange-slblob-mailprops:
 5fu/r660v9Mj6U6kz+12O9pZy2TuKGHD6hZ/T5wFlpLeab2myltNRDOrsc52/4YDz9MNpANNJ+DO9wJmcMEEhxN25ObSbqI+yK0YLhLDY6qG700uZcCHpVNgFIppZLiQnQw7xJdm6dw0xSqR80aMC2/C1w/PvK+eFCViBoZJ9Yz6LQVG5MNLQckDTKNbHpCiU/5t2JndI8pooAaA/miZg1Md7r0Ex3EXocCVeKX4qkv+4i0AXzJTleGDevg0/QuH2cfRXLmre5klsQsm7htgKKJHNxL1ShtIH3gFkC9gC4v6nHI5jN2nsOdUl7H4rJRivoR9Nst2RSFrCbAaNCnjoE2L8UZOsqlACozbl422zqmtozl6UIHA0/HrEGyDA+GL4dYU/X/j0dw9fyC/JyHiyOwZUYGyLsMrtstmQjEyF5H7R4SsN6lcGKNKjSBIPFQFeciMuqKkk1o1AQnrv7kW8TNRGizL6QnlHK/fEKGKFZJYqp8rBOQTJLcJxhyOoVoEO3GJgF8iyjRbGONehTUlbQgyZDXAh7xHYdTmXMmfBwefgV+0WH2Yv9ypc5Y+X+DJjtvJ8crQURbMX1Z0lpY5o7t6hCjeygPkwUUhqhiKtwqhvLQVQNT25t9rZcpUrom5S3zGVQ1LiDmw7D0sleyc0kdMf7m/qBE/R92ndY6nj3xdGdmFzPvpRn0Axa3GPw4KO4xD0IMMcIIK0Ax04Z079u+W10MBUS4khUPvHk9F8Rs=
x-microsoft-antispam:
 BCL:0;ARA:14566002|37011999003|12121999013|15080799012|24021099003|31061999003|13091999003|19110799012|8062599012|8060799015|25010399006|41001999006|51005399006|12091999003|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?hZwvXL2M23odJPg7zrzd9B23cnrvMebXfzoqcw4siiU5pR+p34JowuK81xBd?=
 =?us-ascii?Q?hkth6uJh+DWdekEBPMRRsaqvWb+HvH5LLMCfj+zJ1FrkckiRO1dSUHN4jFdi?=
 =?us-ascii?Q?5TEX+CHBL89WtQPcoN/CMm02/DvIaBc1IBz3adLirpji5xQx+EvhibNqiN3y?=
 =?us-ascii?Q?Ca1hhai2Adhjrryc9ZtEe8X4TPRkIbDPXpgQA6yD5rvmGOYdjMTt9iD1TTWJ?=
 =?us-ascii?Q?Wu2CRpH7MsksV+pBp9JZxU13B5tc2GiURWIl+DT0yzMoKN1rRoRwCTfy6l7R?=
 =?us-ascii?Q?QfAo2FL4+KWGdgFz0vD5meN+bzOI95WPSaQMrvthW7wO3RllsZXb9wd0q6SU?=
 =?us-ascii?Q?s8IYtTDOsp+MzMUoTOTWwi092ZjFw8ALPRtgOMNLJYUrhcNxSDGS9M4p/sL1?=
 =?us-ascii?Q?7kAMSUQRf+D0c4d2Pk/s1vGIcf5rDBzJiHiLaVyJ96KHDAlCfRF/+tVIVroE?=
 =?us-ascii?Q?tZ3jqFtjPt9iLxwjB4NYHduPDMRmc7tY3pqIFmL9JvXMqGmROzBlUNzGvX8H?=
 =?us-ascii?Q?WOjSs1wsc+muOOANt+YXNDT3WIqHMQW8OzxjRM5kli7I/PzaJhF738pPrGba?=
 =?us-ascii?Q?WMcqJpbHJcuAKhLJ22FPAlmD4XcvUCWcTNFTICjoYqrVnMYzt6pCP+9/H1LY?=
 =?us-ascii?Q?JbBrY0l4gZxnq4uJjMjlkyrANO2wPZFT/1eiQ1/4ZoZsFu+0esXhTBRQJ6gs?=
 =?us-ascii?Q?d6MB4+nf1pQCLQKcq+UnGd7Oweb9kKxianHEECMuP6M9LqKhvUYo5uvSuZE4?=
 =?us-ascii?Q?zI1PCXJ5D8AF7QOUR20AJ75zku/uVWtJrkz9tYlrUNYc7IaWN9LLZ+uKVjyP?=
 =?us-ascii?Q?+95ySpNX05r8EPyLPKXZ0ZWCjV9jsXbqGjv5cTO5BcV3b9bWXWaxjuIT20Rj?=
 =?us-ascii?Q?YNi4JLXbYmbUJ8GwRKVgBBcX1MWsZHVznyhpxLMYikA6az4+hOjlIILjaIk6?=
 =?us-ascii?Q?B/BldwuSGkg/rv+ozaxgQ+iBckg+vdLRche//u/2IfZOwN7ABuCICgdeHURA?=
 =?us-ascii?Q?IuP2SBURr0/rCqACP67OKXmXFSt1x7ZrtGVs1Y/OeA661zksbPsvOJAARZTp?=
 =?us-ascii?Q?QU6r4TG7a38MBSB/2BTuRFR9/tAPZw=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?gH/Wp4mEWU0dRB8xcSt88ER6aOXwtnSmIcEEG/RjbFpyPT9ptWcWBrEuq7u6?=
 =?us-ascii?Q?LB5EGat+QXR2ePMh5zieO6jh4F5dKD4zdgsNVVuKKHopejYX5L8CmSH/03qP?=
 =?us-ascii?Q?bHU+fI5HIaUrzgG61aTIgyKnN7U7QbFjj/8vZvIlsQHs76DC4+vzAbugTHn6?=
 =?us-ascii?Q?wMIsMTqvnRaHSyvD5ePLbhx1jiJNk10UY1MLtaYzJdn+stXps3yw1GzFZa9F?=
 =?us-ascii?Q?fDMEmLHfd7hd6VrezgfrhvKl3OuB9VDR8MPD1A6hJzyxTQiz+rnk/o8cty/0?=
 =?us-ascii?Q?SQI4rj/O/IgvyF2+O7HtpBM2upG4uWw4hi3pn+QGyQs5xfYGU+oND4Dml+2J?=
 =?us-ascii?Q?+2YxS+bsYzbkZCtbeLZ+9TsvVhYeN3rWlSRnSoRmyRpWQb74DPpwjrAlyLhZ?=
 =?us-ascii?Q?2ENERKBpo0cvpqscaCmE3FdRmAi2JyZioeVBHT7vNmpLpb86kmViNRkGa0Af?=
 =?us-ascii?Q?g9ELS0lN1JMKaF2aq5Q9jtFU0nfhJ8DLe+scY4TqEPoqO5PmGAExKPgagW8N?=
 =?us-ascii?Q?Nmxw57A2HYiv5vUsTIklgonUGFz0DaXmJP4/RwRaR2hxbv28KZG0+SKsefTM?=
 =?us-ascii?Q?aC4RFCLR21Pxf3KX+mPTrGRTArR3cQ63ahA6obq1YQddzGJO2YJtSn/csRxG?=
 =?us-ascii?Q?lifY7g/FbdzWvpxAgfT/+VrYc+AOswIWokE5oNEO6vPTAdgjx8QTHbsOE77+?=
 =?us-ascii?Q?xrQjQHdejxYhyWXlhRyYj6IOoBcaWnngrEhrQKnfiJPp2uok39kfu9fhK2d8?=
 =?us-ascii?Q?R/MT+jVBTfpU7Ux50Yrt1IaUuG3nj8PM0Tj8otyFoC3bvwPGd6SWFFdXkWcx?=
 =?us-ascii?Q?SmfJeZCTWKAfQ1hd/2GuJDCyM3MkxbvwvJ7Crhj0Yfc/+rjtblWiAoPNLtME?=
 =?us-ascii?Q?AB4esxcJJuVHmjQ20BWDmIM3ZVi50AY97AHldXTCI8QrkSP+VCXw8xH0H0vh?=
 =?us-ascii?Q?YUdD/9B/aDN7st5xizPPBkj1n9PfmKcjRk1/E4D7B+TIfYec1EK3MiYmE+Fb?=
 =?us-ascii?Q?UR8VJJR8Q4ZMFsvgtmXLU0h5SggGgrlHC+YemAV33Zh+2iFtkAhRtWUbFchC?=
 =?us-ascii?Q?9ol46HgJRAka9d+mbnFLi0rPkiHTaN5EJl/xLY5yxE2dMF2gt4fMQCZvJSiI?=
 =?us-ascii?Q?zAgUkVvI0zqckOIq1usCBC61NE/TdYNbg8B7x6qBfrJnqLlqRzjwOA+mefO6?=
 =?us-ascii?Q?i1xZLDpKkYQM9EmwcIAgvQkbyQ0fNb05NPHgiJ6MWK6TGiahywJpe9GdMw2o?=
 =?us-ascii?Q?jDAD/ZCkueUFGWfqKH9qqLKfEvgqowEe6rO/fDfkf/58K36d2jxyGGMDy+iI?=
 =?us-ascii?Q?fJ+Y22nAhn/Dhdw9cXgdkhlJEOH8LqeMFCBayr6KPqc3hqSSH5sFeU4RU0PQ?=
 =?us-ascii?Q?Q6WPgk8=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 216b1dc9-d53c-4f58-c0c2-08df555f6d95
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 19:14:05.7664
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR02MB10748

From: Mukesh R <mrathor@linux.microsoft.com> Sent: Tuesday, November 24, 20=
26 4:11 PM
>=20
> Pre commit reduces TLB flush overheads in the hypervisor. On systems
> with large number of CPUs, there is signficant advantage to doing
> this. Pre-commit allows the hypervisor to build all data structs needed
> in anticipation of the map gpa hypercall, thus reducing or eliminating
> deposit page returns from the map gpa hypercall, and as a result reducing
> TLB flushes. In some performance benchmarks, it made the maps of large
> ranges almost 30% faster.
>=20
> Please note, the memory requirement is same whether the follow up map
> gpa calls use large page flag or not. The flags field in the  input
> parameter in the pre-commit hypercall does not have any large
> page options/bits.
>=20
> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
> ---
>=20
> Changes in v1:
>  o Don't call pre-commit from hv_do_map_gpa_hcall(), that results in
>    multiple calls: first during entire NO_ACCESS map of the ram range,
>    then again when the range is actually mapped. Move calls up closer
>    to where the regions are created.
>=20
>=20
>  drivers/hv/mshv_regions.c      |  6 +++++
>  drivers/hv/mshv_root.h         |  1 +
>  drivers/hv/mshv_root_hv_call.c | 48 ++++++++++++++++++++++++++++++++++
>  drivers/hv/mshv_root_main.c    |  5 ++++
>  include/asm-generic/mshyperv.h |  3 +++
>  include/hyperv/hvgdk_mini.h    |  1 +
>  include/hyperv/hvhdk.h         |  7 +++++
>  7 files changed, 71 insertions(+)
>=20
> diff --git a/drivers/hv/mshv_regions.c b/drivers/hv/mshv_regions.c
> index dddaade31b5d..fc091405b041 100644
> --- a/drivers/hv/mshv_regions.c
> +++ b/drivers/hv/mshv_regions.c
> @@ -266,6 +266,12 @@ static int mshv_region_remap_pages(struct mshv_mem_r=
egion *region,
>  int mshv_region_map(struct mshv_mem_region *region)
>  {
>  	u32 map_flags =3D region->hv_map_flags;
> +	int ret;
> +
> +	ret =3D hv_pre_commit_gpa(region->partition->pt_id,
> +				region->start_gfn, region->nr_pages);
> +	if (ret)
> +		return ret;

mshv_region_map() is called from mshv_prepare_pinned_region()
*after* the region has been unshared (for an encrypted partition).
So any unsharing is done first, then the pre-commit. I'm curious
if that order is required for correctness, or because it gives better
performance, or if the order doesn't matter. Revoking the
hypervisor's access to the pages is probably independent of setting
up the SLAT, so maybe it doesn't matter.

I was hoping that the pre-commit could be done in
mshv_map_user_memory() for both the PINNED and MOVABLE
cases, as that would be the most consistent and parallel unless
there's a specific reason why not. And when MMIO mapping
comes back again, will pre-commit be useful for that case as well?

Michael

>=20
>  	return mshv_region_remap_pages(region, map_flags,
>  				       0, region->nr_pages);
> diff --git a/drivers/hv/mshv_root.h b/drivers/hv/mshv_root.h
> index 1f086dcb7aa1..bfc11f57d1d8 100644
> --- a/drivers/hv/mshv_root.h
> +++ b/drivers/hv/mshv_root.h
> @@ -282,6 +282,7 @@ int hv_call_initialize_partition(u64 partition_id);
>  int hv_call_finalize_partition(u64 partition_id);
>  int hv_call_delete_partition(u64 partition_id);
>  int hv_call_map_mmio_pages(u64 partition_id, u64 gfn, u64 mmio_spa, u64 =
numpgs);
> +int hv_pre_commit_gpa(u64 pt_id, u64 gfn, u64 num_pages);
>  int hv_call_map_gpa_pages(u64 partition_id, u64 gpa_target, u64 page_cou=
nt,
>  			  u32 flags, struct page **pages);
>  int hv_call_unmap_gpa_pages(u64 partition_id, u64 gpa_target, u64 page_c=
ount,
> diff --git a/drivers/hv/mshv_root_hv_call.c b/drivers/hv/mshv_root_hv_cal=
l.c
> index 6261686c3638..a7168eea34d2 100644
> --- a/drivers/hv/mshv_root_hv_call.c
> +++ b/drivers/hv/mshv_root_hv_call.c
> @@ -181,6 +181,54 @@ int hv_call_delete_partition(u64 partition_id)
>  	return hv_result_to_errno(status);
>  }
>=20
> +/*
> + * Pre commit to reduce TLB flush overheads in the hypervisor. On system=
s with
> + * large CPUs, there is signficant advantage to doing this. Pre-commit a=
llows
> + * the hypervisor to build all data structs needed in anticipation of th=
e map
> + * gpa hypercall, thus reducing or eliminating deposit page returns from=
 the
> + * map gpa hypercall, and as a result reducing TLB flushes.
> + */
> +int hv_pre_commit_gpa(u64 pt_id, u64 gfn, u64 num_pages)
> +{
> +	ulong irq_flags;
> +	struct hv_input_precommit_gpa_pages *input_page;
> +	int rc =3D 0;
> +	u64 status, done =3D 0;
> +
> +	while (done < num_pages) {
> +		u16 rep_count =3D min(num_pages - done, HV_REP_COUNT_MAX);
> +
> +		local_irq_save(irq_flags);
> +		input_page =3D *this_cpu_ptr(hyperv_pcpu_input_arg);
> +		memset(input_page, 0, sizeof(*input_page));
> +
> +		input_page->partition_id =3D pt_id;
> +		input_page->target_gpa_base =3D gfn;
> +
> +		status =3D hv_do_rep_hypercall(HVCALL_PRECOMMIT_GPA_PAGES,
> +					     rep_count, 0, input_page, NULL);
> +		local_irq_restore(irq_flags);
> +
> +		done +=3D hv_repcomp(status);
> +		gfn +=3D hv_repcomp(status);
> +
> +		if (hv_result_needs_memory(status)) {
> +			rc =3D hv_deposit_memory(pt_id, status);
> +			if (rc)
> +				break;
> +
> +		} else if (!hv_result_success(status)) {
> +			pr_err("%s: failed to pre commit for gfn %#llx done %llu/%llu, status=
=3D%#llx (%s)\n",
> +			       __func__, gfn, done, num_pages, status,
> +			       hv_result_to_string(hv_result(status)));
> +			rc =3D hv_result_to_errno(status);
> +			break;
> +		}
> +	}
> +
> +	return rc;
> +}
> +
>  /* Ask the hypervisor to map guest ram pages or the guest mmio space */
>  static int hv_do_map_gpa_hcall(u64 partition_id, u64 gfn, u64 page_struc=
t_count,
>  			       u32 flags, struct page **pages, u64 mmio_spa)
> diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
> index cc2cfce2aefd..befa2b4e3e34 100644
> --- a/drivers/hv/mshv_root_main.c
> +++ b/drivers/hv/mshv_root_main.c
> @@ -1394,6 +1394,11 @@ mshv_map_user_memory(struct mshv_partition *partit=
ion,
>  		 * the hypervisor track dirty pages, enabling pre-copy live
>  		 * migration.
>  		 */
> +		ret =3D hv_pre_commit_gpa(region->partition->pt_id,
> +					region->start_gfn, region->nr_pages);
> +		if (ret)
> +			break;
> +
>  		ret =3D hv_call_map_gpa_pages(partition->pt_id,
>  					    region->start_gfn,
>  					    region->nr_pages,
> diff --git a/include/asm-generic/mshyperv.h b/include/asm-generic/mshyper=
v.h
> index 4c9f3353074a..a3d497d99b0b 100644
> --- a/include/asm-generic/mshyperv.h
> +++ b/include/asm-generic/mshyperv.h
> @@ -28,6 +28,9 @@
>=20
>  #define VTPM_BASE_ADDRESS 0xfed40000
>=20
> +#define HV_REP_COUNT_MAX        \
> +	(HV_HYPERCALL_REP_COMP_MASK >> HV_HYPERCALL_REP_COMP_OFFSET)
> +
>  enum hv_partition_type {
>  	HV_PARTITION_TYPE_GUEST,
>  	HV_PARTITION_TYPE_ROOT,
> diff --git a/include/hyperv/hvgdk_mini.h b/include/hyperv/hvgdk_mini.h
> index 966945f0504f..16c41ee5079a 100644
> --- a/include/hyperv/hvgdk_mini.h
> +++ b/include/hyperv/hvgdk_mini.h
> @@ -489,6 +489,7 @@ union hv_vp_assist_msr_contents {	 /* HV_REGISTER_VP_=
ASSIST_PAGE */
>  #define HVCALL_FLUSH_GUEST_PHYSICAL_ADDRESS_LIST	0x00b0
>  #define HVCALL_CREATE_DEVICE_DOMAIN			0x00b1
>  #define HVCALL_ATTACH_DEVICE_DOMAIN			0x00b2
> +#define HVCALL_PRECOMMIT_GPA_PAGES			0x00be
>  #define HVCALL_SIGNAL_EVENT_DIRECT			0x00c0
>  #define HVCALL_POST_MESSAGE_DIRECT			0x00c1
>  #define HVCALL_DISPATCH_VP				0x00c2
> diff --git a/include/hyperv/hvhdk.h b/include/hyperv/hvhdk.h
> index 0c89c62c9706..3944e51d0a2d 100644
> --- a/include/hyperv/hvhdk.h
> +++ b/include/hyperv/hvhdk.h
> @@ -953,4 +953,11 @@ struct hv_input_modify_sparse_spa_page_host_access {
>  #define HV_MODIFY_SPA_PAGE_HOST_ACCESS_LARGE_PAGE      0x4
>  #define HV_MODIFY_SPA_PAGE_HOST_ACCESS_HUGE_PAGE       0x8
>=20
> +struct hv_input_precommit_gpa_pages {	/*
> HV_INPUT_PRECOMMIT_GPA_PAGES */
> +	u64 partition_id;
> +	u32 flags;
> +	u32 reserved;
> +	u64 target_gpa_base;
> +} __packed;
> +
>  #endif /* _HV_HVHDK_H */
> --
> 2.51.2.vfs.0.1
>=20

