Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.89
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796867921;
	b=m98sncQjhnBxbCkAkx9XFt4rs9cxTpXlfOZGDFAC5KHyJPbvds3nyCPd2qsX+ec1MVoQ
	 EAokVrvr+GMk61Mc4g2xIQNuoy90LlCGEp84pBZoqp+McrVW2NFYQXG5D8cgW7e4951uX
	 lOVbZQjJSRtidkvi6jfC1WrInYfZs0i6ThucDmJEvExWbyPDc3MYu3Gedsm3m4hYZ2pcC
	 mv5c9GIZiJDllaM3qIHv74jB5OWgPF0WOS2ugcMjPC260l6ffcFNoOYTTw6MjI6ngEe66
	 bFwC3zFEGGab5LUPGbuqWaac1HZbYNUUOBsKmbFK4Sjl80fOqv7doz4z9ytYoR0urbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867921;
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
	bh=n5qftOJVTwhTCvJFPVVS7rrq0Sb25X0unT/TjzRJhdk=;
	b=Nk6dBoYwryG6PEbNmySCQ09ExD1vZcn7lsbxw63E/OjPlEEbB8ApLr4zzK+WKjFOu/Fu
	 nKEfSGFIAKP0bd5Bh4ts8bMyPvhRT1EjPP0IjVfScUjJzdacl7T+/tH9G27bAwQmyOuQh
	 U/1ftEtPvAesR1h+1IwH+BPaLrRx1x723GbCCx2m4WRT4rJi+UggLO8mt7hn2lPYwnNMx
	 AhSpjUlCGWhrQIq835WN8MbaIkP5U9ny7Ojb3AyXcd5HQvlz3nbVapZFy1pAoQKV+8XGQ
	 Qg/Z0MZWp8yt07rd8KVuB1b+dpLaxkQTv4ouO2WpoXQlDMI6TlbFztWzb5T9QKDOdzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=lIcOVSda;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.89
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010089.outbound.protection.outlook.com [52.103.10.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAA3606A31A;
	Thu, 10 Dec 2026 01:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EAA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=lIcOVSda
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rwszXR0hCOYhmWmog4Gemiu+oqc6yQuLq1WTYWntRgQ4Ak/KBxVjYkDW18N4DZseKsUfdxlsEwiN4QbzuZUJpuVxNspvCrz9OJ7D2sJ6s7JJcfQeOs5Uw2tri33s/tZvdQkjO88z+zvmrHwgWHOODPk+JzrKpn8d7EpFsiqOFuSjyNBwSgUirfa+8gGZXsCDZmC4SruZ9jDfUkV3dSxq4CKlBxc5p3RQnBbow3U65AMja/vhtJYgigQyVId2MrHpwrB1OXApf7q6SGZyn281Kg1kn0mGbtWQ7pjdTjhZC89o27DqYJxic1JIAs/6AGPx0D+B7XrHpXsEpUIGC0CGZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n5qftOJVTwhTCvJFPVVS7rrq0Sb25X0unT/TjzRJhdk=;
 b=dURFv774PNoOAvvzE75Wwpw9HH3qLrFyYHiwNfVFB9cqu1XNbfjmRPGHAVP4L1jBqStcYdy9rOR1Lb42GVsuqJn0EJh0Kt7Y7YdJOZqiNn6YPZ5ZqOXnAJkZSyPHO003YM8tlPkw+tjiKsTfAyjQaLU5eovqmO+COOEP1JXQPcbxqZVGib74RzMNhPzBi/jCcpLgo6Ihu9IMdLj6upLmf/uNAqYQktyV6gPKXWl7hj0MrqL/jHzOXhG5TOGA7QCDPML9iCIpnUeenXmr8SJ4bAdV/8mIC/IP/jA0dV8SpnzLQaNvtQ56zwf+jpdijSbrPVoW0cFMedx6XqyHVm7uNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n5qftOJVTwhTCvJFPVVS7rrq0Sb25X0unT/TjzRJhdk=;
 b=lIcOVSdaF5fglv8olPqFI7e+FvViPugr5paYoEVhgHkviyHBbEVK8NO5YU/5qZYc+bQ7rGX7VwMDXuFI1cz7TO3ACfBNGM3ZP4Twxp2+pcqfimnEYnslHiwvnVqwS7x3B0h2NHIMcsd/uzHXJSVH1aM0a1lEvOHMdB4Di8sSK8Fh/byuiXbOrp/WeO8xbXT4eZPmMxrXmT/UKMCwoNfpr2xa7v2Tyj26pWZsm8j+iaXANgwnXaxwXHY01GD61+he96MB9FotGfexU1ChEd86ZEYdgmXc9bJIHEhnakTfgTnURhIpl0peRSXNGt3xX6rwer7nJSb7PErF5U0BD/gQ5Q==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by PH0PR02MB11653.namprd02.prod.outlook.com (2603:10b6:510:3bb::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 01:58:38 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 01:58:38 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Mukesh R <mrathor@linux.microsoft.com>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
CC: "haiyangz@microsoft.com" <haiyangz@microsoft.com>, "wei.liu@kernel.org"
	<wei.liu@kernel.org>, "decui@microsoft.com" <decui@microsoft.com>,
	"kameroncarr@linux.microsoft.com" <kameroncarr@linux.microsoft.com>
Subject: RE: [PATCH 1/3] Drivers: hv: Rename HV_STATUS_TIME_OUT
Thread-Topic: [PATCH 1/3] Drivers: hv: Rename HV_STATUS_TIME_OUT
Thread-Index: AQHdg5tmnua64oHBi06kojHVA+j0zbdVjLlA
Date: Thu, 10 Dec 2026 01:58:38 +0000
Message-ID:
 <MN2PR02MB68633653EB4EA8E36D5D821BD4542@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261204025836.3855312-1-mrathor@linux.microsoft.com>
 <20261204025836.3855312-2-mrathor@linux.microsoft.com>
In-Reply-To: <20261204025836.3855312-2-mrathor@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|PH0PR02MB11653:EE_
x-ms-office365-filtering-correlation-id: 42476df8-f2c2-4f91-6efe-08df56611bb3
x-ms-exchange-slblob-mailprops:
 02NmSoc12Dcj/mAxI/NGvzdUkjNASRo/E1zcOsTdtaAIdAH2lUYepobda96kyNcGgfk5POJD1YetjH0Nk5SUAj8P75BNYEH93dCfU5Ogqb4L9ZS67mo97q+KEuo8wjrsJ+SHbLkfIz5hbW2lgqPb8X3WVYKEwIjWLxx2uCvwJKBLCZdjsBJDPCCxsLpnJgdZFk4ZyvqAoswikC9xmZ3VJTTA6MEqKdxM9XPAKsdjAzIbH9jGo21mZtDNP8jhJ+ph3Y42QIY7J3WK99dfC30OTOYncRHvcpBV0aXNaeqhkNJPgGdj2J37HisRhkV3WygpQB2vj9ZEwLtSJcYfSOxsjyDmRhXp5PJLYz+5jhKX9oY7rBDa8wOnM3CVhjlTVHEXW0SmcedWw0rVJUuP0jxsN1yIxwoH6s5GyGZ6Iv/YpHI+AiWu6Zvi1rEwHZBCRJTL7EG3w4KZaUc/vbbHsVI+YNURV29sv3g6GfVKROjhp+IRCWXu+vps3aACyX27SRLMiweMDnsjkdiN+tVpFON+VyQ9CpaeqWBM2BKjGwN/XeO3VA9chYM3XATNTiKz1xXpW1yzDH81JDO/D+YzLLDRLfdP3o43JyXq7/H7JFNbOS/Mi0qx8QGJSOvC1fd+zeltz45YTeRDbD1QgqkSoX4e4eKE0VuG7KwCrS7yunf/RSMlYK/l8KlAh55nGOu81vO9egWhrhrByaXKCNh7vrG2tSUZQdi0920wFCSxUpzlGILYqgDzChrHkBxuNGJ067Ia
x-microsoft-antispam:
 BCL:0;ARA:14566002|25010399006|51005399006|31061999003|19110799012|8060799015|24021099003|13091999003|8062599012|15080799012|37011999003|40105399003|440099028|3412199025|102099032;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?v6VMP7RqrAeNdUjpfjjI+y92DzFtXXUjBoTduPrepgfX3snTRBopT8f+7PuO?=
 =?us-ascii?Q?yhcMjzQmXLJ3Q8+MiYCbEg9KW4lf0QtpZV3aea0+INio5SwUm1zcf0btyRTH?=
 =?us-ascii?Q?7VXku89yGDLSTELjrCvPfqOVI2YbBGKckoBI4wqyQGlVdFm5cOTIId2KJoKT?=
 =?us-ascii?Q?xDFCmsvtssWKxjZwTkLUvkaOWIxiOc5QhA6TOAHi/y0HVhdcnbfEUfFatgsb?=
 =?us-ascii?Q?HQdjW/r40ocQjRx/v4AnflknuLAMw6uihXKWBrTa0smI38PXJ5onc0AZZpw1?=
 =?us-ascii?Q?OeU6x+fZffFI0oJATZM/9QC3tKYfpdfL6diaHctJPJMABo19adULzgar00Ah?=
 =?us-ascii?Q?kZeVTTw1KJNEYILzvLOj8eqGlSROt9AGycsWOxgdvYfLomvnRtYIdVmCyael?=
 =?us-ascii?Q?xBkgkbLYy1HTV7fP/gAF3KBaK6QwKsmTjJZ4HG59UQPd61T93dwvjhmE2eJ0?=
 =?us-ascii?Q?bsJvVKx9q0a05odlsb7fgtHCS1e6RJ6n3N3e1VVChy3mJC9+ObQEIDB7Ip7T?=
 =?us-ascii?Q?9K3+gITZMJEldZxp9d2IQFySVWUANVv/7SPzWBnGEt8+XFGOlbfbGi3TQr3K?=
 =?us-ascii?Q?B6Kz5zAu/4LpBvQUyHtx/3UqDVBlxbHhX5iXv32NyYC5vUOQ4BJD0sO64q9x?=
 =?us-ascii?Q?AGQuJX4QwO1EDbnQGiT2BG/tbzG/iZyrbsEKopeUUzxIGZSSC0yrKz55jROr?=
 =?us-ascii?Q?wlA6+Xm1D22R2WZYHZ2GsvwMZbIMBTteQPo0uJf2gPuU3Qp6gDX5B7xTP16Z?=
 =?us-ascii?Q?YNZKJybLOjGKH+2TZbJ2jUd1YbfmPW9LcDfuM4xVXTY4E3nYRATNhiKzFVVy?=
 =?us-ascii?Q?ujSnx3MSn7tK+7E59Yym4HXWvyoTUZ4RtjXU4/bgOlvVM74znXiq50IMqkyN?=
 =?us-ascii?Q?Q8/pd3UROcPOxqIZNb879WclF1ybJnM3gSePOS9asbkxQs4NSABWMIvFOXNH?=
 =?us-ascii?Q?+GJR/TfxfHQ62RUlu9fk6x+qVegLglD2dr6OgMClBnnZWIYFxJcjYatcYMhy?=
 =?us-ascii?Q?IWdA?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?hi6qc3OOmzCecu8yS1tJnGMyGncUC/nbPtq50vwUXKppmc/eWPMudsNapalg?=
 =?us-ascii?Q?dqNAKmS9wQ7QxeinhZh0+PZE1eMYORIWFUFk8PFjmVnZ5D3fFNfxiCSymxos?=
 =?us-ascii?Q?6v8JmF78cYmRblVKMIGdchCvqCTQmGPK/fK8NFptrSQGbOkssYU5cb7ESwcc?=
 =?us-ascii?Q?biPMP1GartAVSdT2pIRSlSQns+D0zgfLgnPrTUi6EYIqmxMItj73TZRKWDCn?=
 =?us-ascii?Q?sxkuYIBggtjrCNLYwQNWRRlYsqI9zXjtKstg0aKHIi2cruDg3ZiSSKpOPQts?=
 =?us-ascii?Q?ySsgkqWu0SFSGS93JbBWbxDewHirQhrXC2UzHpdzvt5+CDzCluGy86yj2+Hf?=
 =?us-ascii?Q?uwAN+OmQHPBvccWwLV6zh9GQgFwYltUiAc0/CB0RGIZGSjIoWkdYIH/IBD4S?=
 =?us-ascii?Q?LBpGS7WP33pO3ZpIlRYbbJtcnwVMJ4cHj97PI2vw3/Kq7wy33mjD3Hkz5hJh?=
 =?us-ascii?Q?QHjfmJ4p2Q4h+/ICxxPmq2AHjWo4eXlrYNACyrw9F9qrK4XIabfEtLZCSibQ?=
 =?us-ascii?Q?Kef7clwYuDssoNG4CrmVAWCwtpVaBGtEja2fn7b7w78EAyxG0tM3pkxCE+IE?=
 =?us-ascii?Q?T7zo+OTGPZIdhYcoifNKJAYm0qBwKFR43wBS4wIkiazh9FBfMMiaKYyobsjl?=
 =?us-ascii?Q?o6y71PWsS6eZxcy6Y1Kt/FXFkkmbBZ4bENxagF+XMcWBXEeUkTDhkmd5OW+Y?=
 =?us-ascii?Q?wjdvY0DnAu5oxAG8JPQ23Lu2h1WbjYxGAUqT3urs+rGZMn8ZjXlxcwfjc0RR?=
 =?us-ascii?Q?pAHm4ao9/+Bo6wfRDmfgp6spI5BHW9zKRziUXJjceN6nnrjQClfiPTKrysKE?=
 =?us-ascii?Q?gzzObdVXArTw0+VxjCAiUwJtRtlS4JkIXtvBJyZNJCf0XTYJL0QaNzJUKiG3?=
 =?us-ascii?Q?ymu6m0OmfMmZjeisQKkgs7gYkn7m8Rc11rrUALIbT64DCeeafXFbR6ESh7DL?=
 =?us-ascii?Q?fkGxRnU0/aE3InsnMbHzEVvA7YjsMUDMchAzEjSH8Ek9TH+cw3rvomOmPQ+b?=
 =?us-ascii?Q?rR61FGVBRrAomo/7bhFa7dSekQUY+Fmt5mDWtelVciaYHnSwJWpSdTpHfc25?=
 =?us-ascii?Q?AaTQinrw4DPwn5QfQnYO+1I3w2xyz3wxJiJgN5ug5IMGLVaJkGGcB++EnQpf?=
 =?us-ascii?Q?N+2nRShhU4sCN0ZmsgjX6kBJdcFcaw3VYPjj8KlRK+CFCqyX6TggyEe5aj6t?=
 =?us-ascii?Q?LVQnywx995WcBOk1pia7mRRSyD4gzvjDJRosWAeKDbIWyDu9mA8k+oslgVNp?=
 =?us-ascii?Q?cyac/g51OCieWURw1U2bfgp5a3iEg80E3SPsfu/vC9jJCDdWI2FqBkMu42HX?=
 =?us-ascii?Q?PBNiG87owWKd1PzkM1MNuRBEDuNBLjPnCcjGVNWUdGP/PzYeiiTC7sNp9lwU?=
 =?us-ascii?Q?LpsiLyA=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 42476df8-f2c2-4f91-6efe-08df56611bb3
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 01:58:38.6374
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR02MB11653

From: Mukesh R <mrathor@linux.microsoft.com> Sent: Thursday, December 3, 20=
26 6:59 PM
>=20
> Rename HV_STATUS_TIME_OUT to HV_STATUS_TIMEOUT to match the hypervisor
> public header files. There is really no reason for it to be different.
>=20
> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>

Reviewed-by: Michael Kelley <mhklinux@outlook.com>

> ---
>  arch/x86/hyperv/ivm.c       | 2 +-
>  drivers/hv/hv_common.c      | 2 +-
>  include/hyperv/hvgdk_mini.h | 2 +-
>  3 files changed, 3 insertions(+), 3 deletions(-)
>=20
> diff --git a/arch/x86/hyperv/ivm.c b/arch/x86/hyperv/ivm.c
> index 2ce4dfe53472..87857b2b2fdb 100644
> --- a/arch/x86/hyperv/ivm.c
> +++ b/arch/x86/hyperv/ivm.c
> @@ -365,7 +365,7 @@ int hv_snp_boot_ap(u32 apic_id, unsigned long start_i=
p, unsigned int cpu)
>  	do {
>  		ret =3D hv_do_hypercall(HVCALL_START_VP,
>  				      start_vp_input, NULL);
> -	} while (hv_result(ret) =3D=3D HV_STATUS_TIME_OUT && retry--);
> +	} while (hv_result(ret) =3D=3D HV_STATUS_TIMEOUT && retry--);
>=20
>  	local_irq_restore(flags);
>=20
> diff --git a/drivers/hv/hv_common.c b/drivers/hv/hv_common.c
> index 80981bd948cb..0e7332f4191c 100644
> --- a/drivers/hv/hv_common.c
> +++ b/drivers/hv/hv_common.c
> @@ -839,7 +839,7 @@ static const struct hv_status_info hv_status_infos[] =
=3D {
>  	_STATUS_INFO(HV_STATUS_INVALID_REGISTER_VALUE,		-
> EINVAL),
>  	_STATUS_INFO(HV_STATUS_DEVICE_ALREADY_IN_DOMAIN,	-EEXIST),
>  	_STATUS_INFO(HV_STATUS_OPERATION_FAILED,		-EIO),
> -	_STATUS_INFO(HV_STATUS_TIME_OUT,			-EIO),
> +	_STATUS_INFO(HV_STATUS_TIMEOUT,				-EIO),
>  	_STATUS_INFO(HV_STATUS_CALL_PENDING,			-EIO),
>  	_STATUS_INFO(HV_STATUS_VTL_ALREADY_ENABLED,		-EIO),
>  #undef _STATUS_INFO
> diff --git a/include/hyperv/hvgdk_mini.h b/include/hyperv/hvgdk_mini.h
> index 966945f0504f..bec4e633e381 100644
> --- a/include/hyperv/hvgdk_mini.h
> +++ b/include/hyperv/hvgdk_mini.h
> @@ -41,7 +41,7 @@ struct hv_u128 {
>  #define HV_STATUS_OPERATION_FAILED			0x71
>  #define HV_STATUS_INSUFFICIENT_ROOT_MEMORY		0x73
>  #define HV_STATUS_INSUFFICIENT_CONTIGUOUS_MEMORY	0x75
> -#define HV_STATUS_TIME_OUT				0x78
> +#define HV_STATUS_TIMEOUT				0x78
>  #define HV_STATUS_CALL_PENDING				0x79
>  #define HV_STATUS_INSUFFICIENT_CONTIGUOUS_ROOT_MEMORY	0x83
>  #define HV_STATUS_VTL_ALREADY_ENABLED			0x86
> --
> 2.51.2.vfs.0.1
>=20

