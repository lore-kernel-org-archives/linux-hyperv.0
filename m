Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797703335;
	b=L+Yh9AnR8MF1kHuuiPL7MCedmN8mtc2h2mmKmZb/tF3KxB0cHFSfP3KLTzAGFAsDBXO9
	 kq3hYbU9IR7CTGduodkZYJ4VU9ps8n6iyXpQeRXwVsjiMpLtX0UA5P36+jTWgXlMf0nAr
	 bSp85RKiNI3g64pjbjsV+ofKO4YIfDiWP+cp4h1btdEAYJdU8zOwyapYOjd4BMBQTj9SN
	 VYAakeJ9cYmVLEC65E0WT/3CDybCz+3YHDvfP70TLs7LXlOurhPSb62SIPyTK3M7MRJme
	 e58ipgdaA214qiwFu6qc2bTMFOEDDiTbCcq6QKYP3jTAqMqe0947Ji+Kr+kQu9sEasw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703335;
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
	bh=ENfjPfvobMFbM6iLJqhZEFuCrB410yGMxA3e43GrWfM=;
	b=Em/CIyK6VwTVq/C3omxCO+baMkpd+4heM1DVBPkAXGKlmS0Xgo9mxacKhMJ33jXW9ApN
	 8pytVmYJBC5m+s4BbP86U+1WlfvJHFqVYQF1fItpg1zNBlpdXfh6gDzFfzf++k6wG8rqG
	 SpDQ3xRHHZioE493dL2x/QNxEp3VjR5wqqDCmdxbrZhr5bf9YvcJdqCv5Ja+ol4rQU7Ci
	 BAbDTp+qvJGPy5PPfgtBCbJZpmc3mifIhvw3yoZeDdEzLb/WC3pOptLZZrJmzowXEzi80
	 Cr0leOsXoyK7a4hPqIYu2tMLzaigkZP0dJQYhqktbSBlhA1BPZtbeDZTpd3MiRygZCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=KUD7DP2m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.24
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazolkn19011024.outbound.protection.outlook.com [52.103.14.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83903606A32F;
	Sat, 19 Dec 2026 18:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83903606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=KUD7DP2m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kesGJOC5N7nwfJzo/ggfAogoZPPE5XXVIevKGlHx/98k7zcS5A075kvITJCfKIbVKB4P6B++EIaHx3p/umYK2Yqm+QeKfh9T+sCzdYL5gUpGU5w79m+5XJ4tS9cmP3QKTVAUFKojliJyhznlr2LEAckP7/l0NLdmUtqhW7EjwZ0ngPMyAgfwUgRiV6u4lh/13rn/zv8hqKUACiG6GRLdfRSKVTgYdEGXRInXd8AQICXqZ6hZyrjkXVB/QEXov60bmFJUMViL44aBhkmaCK9knu17YLu2f5VCY/xuZmPvYq0YvlUc6YKl57kit5kJx0KizRtG49yYu6xNQaxdbL/spg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ENfjPfvobMFbM6iLJqhZEFuCrB410yGMxA3e43GrWfM=;
 b=mi4+LeqvtTYysJavom0rbaeKEQRnG1xA4SWmPOmPtrNTaVLBPQta5VcWkUCG+DhH0AvTuaVwQDzR4c0OVIy0Hs8puQkQcZBBTAhBlXqGKzZ06kHpdqBZXEWWXoG4kmHNAxkmPTZa+PV5k3MLu2ECzHsY2pt18mdAdkd7jOit6bzXfVz4B2+5PeN58h4s7nUO3ZK2VuDyahO0nelA799VdZ78pfx4mOL/cor5jAlmlV0xapBcOfqodrPxoR4HlztmKvxwgKsw/cV/rUrgnb42Lz4lLdKalroX4IfD2RGYOPCkUdPTABYjqck5GElYxjcHiyJG/92Z5/DiIQePJAcO/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ENfjPfvobMFbM6iLJqhZEFuCrB410yGMxA3e43GrWfM=;
 b=KUD7DP2mOCfdVy3qFWoQ1N17re/Fw9B8EsohirjGyOsWKPyfNnZN4QviPWbRGtNX+CMZKhNbNyMfWzoIdymeSD6ZMvNTfp2gVSJvQXjQdfUOla2l4jZfSGPFW4azigTz2QyhXMWIlPcbAsItmfU7Pi5ZeUIz8bIMKn0s2mREAoIrGxbaOU5aum6r5TuTrhG3TrEZ5ta/PECOK2nMmP5a1AtnWh1S2cx1Od7MJbbmLvfauPxwhvF6ZGRhEa3yX4Ih8eLn/NLYAYNH9BJ8YYc22Rta22XBdASz9cOtmGlbfYKrdm/tIntDuLGhWc1lJzqhdRKME3EOX7bq69Hcc3aF+A==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by SA3PR02MB9327.namprd02.prod.outlook.com (2603:10b6:806:31d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sat, 19 Dec
 2026 18:02:12 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0709.015; Sat, 19 Dec 2026
 18:02:12 +0000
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
Subject: RE: [PATCH v2 1/2] arm64: hyperv: Use a single helper for all
 hypercalls in CCA Realms
Thread-Topic: [PATCH v2 1/2] arm64: hyperv: Use a single helper for all
 hypercalls in CCA Realms
Thread-Index: AQHdjCJqZcGYaY5Bc020GGDuG8B8L7dkrd6Q
Date: Sat, 19 Dec 2026 18:02:12 +0000
Message-ID:
 <MN2PR02MB6863A309B2C8A58E40895E72D45B2@MN2PR02MB6863.namprd02.prod.outlook.com>
References:
 <20261214-hv-rsi-hypercall-timeout-v2-0-872d382a3fe4@linux.microsoft.com>
 <20261214-hv-rsi-hypercall-timeout-v2-1-872d382a3fe4@linux.microsoft.com>
In-Reply-To:
 <20261214-hv-rsi-hypercall-timeout-v2-1-872d382a3fe4@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|SA3PR02MB9327:EE_
x-ms-office365-filtering-correlation-id: f80b4ee0-e2db-4a74-ee8c-08df5dfa351b
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|15080799012|8060799015|19110799012|13091999003|8062599012|31061999003|25010399006|24021099003|37011999003|41001999006|40105399003|440099028|3412199025|102099032;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?9NBVtoz9qSUmZuZYBh/zF0CIgtX8D/Wb3xVgZYFdZYR73++5xjvYNiZnKfH4?=
 =?us-ascii?Q?AF8SfludvTxJoNomglwjSirax21Ivdw6xPFlJvBN6ASvgvVrlIVRgNYKt/MM?=
 =?us-ascii?Q?qiEZDau/SSyr94YUe2coxbFBHF1Pj4OoKhexE7QhCgfaARdshPMKh/RXJ6s8?=
 =?us-ascii?Q?cdMs3t1ghUriH6Q9X0WsCx/8g/Fk71/XW1mL1PChSRWVvcT6BdTAAOkaKAq3?=
 =?us-ascii?Q?WDOzjDHLTMJVaV8bQUobfCFepwjFGgZ3KXHuYo2Kq+XszRfrA1nonQ/LQdb2?=
 =?us-ascii?Q?2ftsxDLWYiVvHEUws0OvL1NR7LdevIimsgUOEnhqrdfs90mJ+Y1/I+Yo51J0?=
 =?us-ascii?Q?AObIz5SIz/CrBFSggcLx3nDhnIoDL2AGlbuFVGjX0B6f+SpkIoD+b0wWAqKl?=
 =?us-ascii?Q?ZTCf0ZZ5TwMbF4H+DWlT7ze5efSm34rJw9tfxcPg8TcYTo/X3cgcfI/BiHeE?=
 =?us-ascii?Q?6pataBoSgvYESqNCDxOqSN0aeGHZmGTDjy4FHmr6dysSh+ShGBB6zPmzM0ti?=
 =?us-ascii?Q?HPewSVvRr6KjoDih8u/doFUv/M6reFN45sEckQWLxW+00wLLmDqN05SlhXKc?=
 =?us-ascii?Q?54mwysvpXiYjj9Lp+WzljZkHsFNWS2BOotkts50v+7K4453VM7+DQ/DQrLXt?=
 =?us-ascii?Q?f6jGrKQ6xDwrKBpaVgV/MXCblDI/FNpBvtxpkCxJosKjI6jQwt7cC9zuZuog?=
 =?us-ascii?Q?NS/JzdyWoeWZ6YIlFswplk5LS3CLt53sTzKdGZXZnRkl3vYMyAj7sXc1kaB/?=
 =?us-ascii?Q?qVLFfp1Be4wtne7dRl//mMOS/Fy3+a4hp/w2ne90f1eaxLbY7lVFxSdnR3rd?=
 =?us-ascii?Q?nJQzR4T6HRWQBwxhtV/HDFndeMkFDS4AV1XaEwOXszyOeusdcdWWhxvVTYx6?=
 =?us-ascii?Q?UdIB3QUBkj3Qa+UlQ58dqPXp3TJKOcASJeoEefB1Wtc1Y5INoKqx5trbjfqo?=
 =?us-ascii?Q?5n6YS1FuZFmtrNeDQz3YN0TLqvkRZxGVUn+BdE2oxa/a99yTZxIa2ZPU55Rt?=
 =?us-ascii?Q?I+7RU10CaH+AJW6UulblfI10Ng=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?i+rnp43B9kJcNWfnWAMYKFx+8q4VDwWbY5o0Bh7RLnvflTDvWnQp4CsQoTqV?=
 =?us-ascii?Q?wnhs5WeK+565pe0naIzI9xLeQ9OKa7DBXK97MRnIFbDOrFbbe7tOgvdG7MbP?=
 =?us-ascii?Q?ipOvdDduysug8NU4kOPA4fiKw146PVokRwWg51PZOWwSL9Qq1XfSkkYG1zUC?=
 =?us-ascii?Q?qlFWzii5RP7echNbP97a94IKiSTLafbBF0JJSTGfYgLAAsCZgW2mGbDlrWMw?=
 =?us-ascii?Q?ynXWVMyf7HN9HQA8/oaORlQVT4ETxCF0JOYwY4mb06wlHz+kPCif+qfNG2Ns?=
 =?us-ascii?Q?GwbGnag7aBDZzR6iZt7uJzGEb1X6O6/RAOsQf+CI2UmrOVnxzCUWqj6HD53M?=
 =?us-ascii?Q?pOcRmOvEZp5hyGiHylJdNscYdSYd40hZqp+KKEvMk/16HsxTZ3KX/KJTrYIY?=
 =?us-ascii?Q?wewYRGCc2bZMfs8RLUjZ8Z90f5MNGHSmxEKx5L8Y9Sq4Klw9HLeatqLHhfXR?=
 =?us-ascii?Q?4jCcuE5Hpbx2IG9uHyQDRiBEiotb7sp6W5cbGYbgXPH083ekpWk76s72mBKY?=
 =?us-ascii?Q?+JOULCyhJkwsbgP3bh0wlJH+DpR0qLJDMMmIyfjiQW8mTt/bdbiWrKfUSAYA?=
 =?us-ascii?Q?d0K5yEuUxfmNQ9XpQD6yJUmXc2MUbqG/KESoNZNsNLOkXn2AcHVNmb8aw0UT?=
 =?us-ascii?Q?IcNUHlL5SckH7ZNoo9EDCGP0ULtd+DRy29kgcWQZiL7nRL7kFm7Q649CppAt?=
 =?us-ascii?Q?yrhnuYgom36IpxQD7cdXn7fOcL4IRKIGs3kj5RM3nsaQ7Qc3htniI2hEcZzB?=
 =?us-ascii?Q?vJdOWml4UcofGIKiI9Rh8v6IuRGGadp5qcG/FugN2NTexNhdPzmKF1/sicyl?=
 =?us-ascii?Q?tH+WoDb6+uKoDAv93dldKkMunBvQcftm2D6kL6b2O2xXGcE8Vh6Rfnkj3z8N?=
 =?us-ascii?Q?TZKWuGDnX/PrWW3cZWFFbgTSvRBgvtrUCxmhvpREciaMtTskr6xLRSd9O53e?=
 =?us-ascii?Q?vGd1IYFJEGd5AmdpAdqgNX54ui63+zlxS/b/nRas/rlOIfzHsJ0+CUa6Iw/t?=
 =?us-ascii?Q?uQZbz6meGikpDbmsQQG+6+M/x/deWdoGpQN5dWkdIQWyGkeqcQibRtMa/aH5?=
 =?us-ascii?Q?BkhezpG2OJFU+DeoUEBnfv0LzsHpJF8u/CVQSt2znOdh1WkKdoHn3B1XMDcq?=
 =?us-ascii?Q?ccGcx+IdH+wyj8WFm63Z8AmeUfKRkVKYyQXrBUkMFE2QfT9kyIKLPYdWR0Jj?=
 =?us-ascii?Q?sjIvv/w310MwCpS5S63OmGJdxikMsquXVfmwG/dBDEeUX9QDpXL3iZqnRMw9?=
 =?us-ascii?Q?OlLocaCVgCvAFVTjJq37wlycgxip8zZyysF01BGTx9JGoybmkzBx3KlS6b94?=
 =?us-ascii?Q?13cpO2Nwd4x4WKanL+NnYQ5fof2jmPfDKj/O69g01CJykfwXFs7CyR1XUYG2?=
 =?us-ascii?Q?J5cJg0s=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: f80b4ee0-e2db-4a74-ee8c-08df5dfa351b
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 18:02:12.3669
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR02MB9327

From: Kameron Carr <kameroncarr@linux.microsoft.com> Sent: Monday, December=
 14, 2026 3:25 PM
>=20
> Consolidate all Hyper-V RSI hypercalls through a single helper function.
> This will allow the next patch to add timeout handling logic in a single
> place.
>=20
> No functional change intended.
>=20
> Suggested-by: Mukesh R <mrathor@linux.microsoft.com>
> Signed-off-by: Kameron Carr <kameroncarr@linux.microsoft.com>

Reviewed-by: Michael Kelley <mhklinux@outlook.com>

> ---
>  arch/arm64/hyperv/hv_core.c | 42 +++++++++++++++++++++++++++------------=
---
>  1 file changed, 27 insertions(+), 15 deletions(-)
>=20
> diff --git a/arch/arm64/hyperv/hv_core.c b/arch/arm64/hyperv/hv_core.c
> index 2f6fc14..b8eff75 100644
> --- a/arch/arm64/hyperv/hv_core.c
> +++ b/arch/arm64/hyperv/hv_core.c
> @@ -19,6 +19,28 @@
>  #include <hyperv/hvhdk.h>
>  #include <asm/mshyperv.h>
>=20
> +/*
> + * hv_rsi_host_call - Invoke a hypercall from a Realm using
> + * RSI_HOST_CALL
> + *
> + * @hostcall: This CPU's entry in hv_hostcall_array, holding the
> + * hypercall registers. Updated with the registers returned by Hyper-V.
> + *
> + * Must be called with interrupts disabled, so that @hostcall cannot be
> + * reused by an interrupt handler on this CPU.
> + *
> + * Return: the hypercall status
> + */
> +static u64 hv_rsi_host_call(struct rsi_host_call *hostcall)
> +{
> +	lockdep_assert_irqs_disabled();
> +
> +	if (rsi_host_call(virt_to_phys(hostcall)) !=3D RSI_SUCCESS)
> +		return HV_STATUS_INVALID_HYPERCALL_INPUT;
> +
> +	return hostcall->gprs[0];
> +}
> +
>  /*
>   * hv_do_rsi_hypercall - Helper function to invoke a hypercall from a
>   * Realm world using the RSI interface.
> @@ -40,10 +62,7 @@ static u64 hv_do_rsi_hypercall(u64 control, u64 input1=
, u64 input2)
>  	hostcall->gprs[2] =3D input1;
>  	hostcall->gprs[3] =3D input2;
>=20
> -	if (rsi_host_call(virt_to_phys(hostcall)) =3D=3D RSI_SUCCESS)
> -		ret =3D hostcall->gprs[0];
> -	else
> -		ret =3D HV_STATUS_INVALID_HYPERCALL_INPUT;
> +	ret =3D hv_rsi_host_call(hostcall);
>=20
>  	local_irq_restore(flags);
>  	return ret;
> @@ -134,10 +153,7 @@ void hv_set_vpreg(u32 msr, u64 value)
>  		hostcall->gprs[4] =3D msr;
>  		hostcall->gprs[6] =3D value;
>=20
> -		if (rsi_host_call(virt_to_phys(hostcall)) =3D=3D RSI_SUCCESS)
> -			status =3D hostcall->gprs[0];
> -		else
> -			status =3D HV_STATUS_INVALID_HYPERCALL_INPUT;
> +		status =3D hv_rsi_host_call(hostcall);
>  		local_irq_restore(flags);
>  	} else {
>  		arm_smccc_1_1_hvc(HV_FUNC_ID,
> @@ -186,13 +202,9 @@ void hv_get_vpreg_128(u32 msr, struct hv_get_vp_regi=
sters_output *result)
>  		hostcall->gprs[3] =3D HV_VP_INDEX_SELF;
>  		hostcall->gprs[4] =3D msr;
>=20
> -		if (rsi_host_call(virt_to_phys(hostcall)) =3D=3D RSI_SUCCESS) {
> -			status =3D hostcall->gprs[0];
> -			result->as64.low =3D hostcall->gprs[6];
> -			result->as64.high =3D hostcall->gprs[7];
> -		} else {
> -			status =3D HV_STATUS_INVALID_HYPERCALL_INPUT;
> -		}
> +		status =3D hv_rsi_host_call(hostcall);
> +		result->as64.low =3D hostcall->gprs[6];
> +		result->as64.high =3D hostcall->gprs[7];
>  		local_irq_restore(flags);
>  	} else {
>  		args.a0 =3D HV_FUNC_ID;
>=20
> --
> 2.45.4
>=20

