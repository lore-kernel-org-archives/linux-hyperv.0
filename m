Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797703269;
	b=24i5TyCa1dZNvNlx6iNMrNU4wgqFmrh/0YibNY3kYijPd3JGUDoLejS24khzox3cyhrg
	 4RlM4IfcIS+SOyv+iFYehOY60RE8SRJZ00xmDIcJSnwVNjVPjiK26nm2xD7+gMbole77s
	 nDTW2mijeT26bPV4Ox98VnP4B9bJdrSeK9oHFJikOlvgssvvtBdmFHteBwDRaMVRZJt4w
	 wk+lfa+aTDK3A/WEsHpkhhj8UB/Wusvksk66nRHpRabqqOOgkqG8SZ+irptzxFvDlS4tq
	 aQYk0miSx2Ro/uyUs12jZIJhGgMNDucRRpFcFfj/QW5szj/Xzdk4dJT1tFMgJHHEdHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703269;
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
	bh=tjoFrMByPznKYxLWMC3t89GPkdyfj6+FAukVJ0P0vGE=;
	b=w34h/0lNxBGBHyFKmdWzhLLpfehCvePj0IyHv/+a2CPQq+4d39lrWM0oGEUyDzgtHUjO
	 nkGVv8wIIKgC3edlBnqMLv4EYBybvF8IvUfWZ4XuFZBYT/UXCkNIBzHfMi8YQtzqFSuU9
	 3pVGnUaVYTAyI0fMbBvHDe3qewqJF8+7ZmeZBl38C00gl8rwBAhnSfJ2BUmurljUIq8Ng
	 UP1SvGlGpWGNyJOXW3H7a6+61a8Je8DhKepiZFct2jqyZOScSUDzeho3HtakpjWFTUYGD
	 YMTOqO0zvxcnniHUsmQ0g1l6KAj7vSdP5PWmfg8CliY0rfygjz/YiG8oBp0J8LwvPNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=jIUxEbMs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.45
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19013045.outbound.protection.outlook.com [52.103.14.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F48606A32F;
	Sat, 19 Dec 2026 18:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F48606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=jIUxEbMs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=blOuD7+N6ui0Irmsv/CJtTBjsIYPfUZPA348ZtKz3Bf3tgUvXBS/FMyRtYLBd4O9Xzz/1SaS+5P0g0mB2CX9AilyLAq6mpB5scHxCFERzTqyhgsYIFoM96KhAcqpXiaOLD+JKmd+zYAwbp7ykbKinhghav+eWRKSGcwNUIJsc8S9DrGi9Yj0LPC4FgtnHeNnMssK6ev0YQBd/wESntG+Dyd5pQiJBEOSKsO1U53qRmSq+PytG+aN53kjT3C4KRCnMCMMMVTGZ1q4YA/dZvr4mwCcLNjn6GML9jsc0AkILXRMe8FOJr4/cwN2+QwMhGt64HoCvhNIbcqB5pexKqzFfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tjoFrMByPznKYxLWMC3t89GPkdyfj6+FAukVJ0P0vGE=;
 b=gN0JS3vKpBWkYKeiJ/drt4+y5HeoFSTyaOKTMFbi9ntaWIRUazKjnpnBRXZDtYcTjhDuMEqJZOXDRJontkE/fdicTB39QtkSZFbCo11diuNUGAzUBNfdHG/b4Y1GzJA+TM9o3mdKSOpLZq7AXjkjNb/3dUmbNO5mKJpwg3InoCGGQIEWTWm5H+ddMoQSmh4YpYmxRFJDjqLd4vLghOEmN+5Gf3JyLa3F8Xk4r3MLlkksEqdGDEEL88wCaLkQv20o+2q++DO18lybigh3colQ5PRIRf91XCQjuTz6HrkG9QrVAzD1Dt5Sg8G07QarZosYZDlWXzm9sMQ8zmMVfK1wAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tjoFrMByPznKYxLWMC3t89GPkdyfj6+FAukVJ0P0vGE=;
 b=jIUxEbMs7BN0Cb58vM3SNogXaUNYeiIgH1iqDjO3DrQFkIdPtNYZXi6cfz3zHajbeX83L65AK3o2O/YrcyUBxnKz75ijuU37cP5u0+b7a7xRJkHKHS9rr/iKIkB2OuapxUQJrMx8HJHYq3EYScycvMA62Ihm2AS0UQ2w2kS6QnsDMbswJTNMYshk0KzWeRrcr8NSUZOLZw9+GlBcEbbN2PMlRWbNSOkE3M/34ZKlpgakYxq7LH3MPh5F/orl/5kFYT/FmLg+yfKR6J40v1qeqR0Vy711gD9cKDoD4TPxvYnMOUpmRt3c2sj5sRW2Z0yXkLXo7aJp3bDO3jFty2mDXw==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by SA3PR02MB9327.namprd02.prod.outlook.com (2603:10b6:806:31d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sat, 19 Dec
 2026 18:01:07 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0709.015; Sat, 19 Dec 2026
 18:01:07 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Mukesh R <mrathor@linux.microsoft.com>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
CC: "haiyangz@microsoft.com" <haiyangz@microsoft.com>, "wei.liu@kernel.org"
	<wei.liu@kernel.org>, "decui@microsoft.com" <decui@microsoft.com>,
	"kameroncarr@linux.microsoft.com" <kameroncarr@linux.microsoft.com>
Subject: RE: [PATCH] Drivers: hv: Remove loop from hv_do_rep_hypercall_ex()
Thread-Topic: [PATCH] Drivers: hv: Remove loop from hv_do_rep_hypercall_ex()
Thread-Index: AQHdja6NrfG8+UkaSECkMfkt3FEPw7djgpxA
Date: Sat, 19 Dec 2026 18:01:06 +0000
Message-ID:
 <MN2PR02MB68636F79575E45EE5905D3F5D45B2@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261216224047.1992027-1-mrathor@linux.microsoft.com>
In-Reply-To: <20261216224047.1992027-1-mrathor@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|SA3PR02MB9327:EE_
x-ms-office365-filtering-correlation-id: d8d35979-b4d3-41de-6637-08df5dfa0e26
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|15080799012|8060799015|19110799012|13091999003|8062599012|31061999003|25010399006|24021099003|37011999003|41001999006|40105399003|10035399007|440099028|3412199025|102099032;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?54k8MhT8MVkU9AnlW2QW4qz1fegmoohgErGV5HI+cdonuTxCn27DC0kwg/rE?=
 =?us-ascii?Q?Pw/wL3sSzJoRC6+epq3uczVlQTNCX3iI40fyYGArBmxDkcHVjLqQ/7dMLqWP?=
 =?us-ascii?Q?JQbFqG1/ueujV+yAc5hHWPLo9REyK49AUoYrx/n35gv5EbAH9kC+1Ov1FEwN?=
 =?us-ascii?Q?1nxeVaNgkg6y03QKri0hNdMBXbT3oXp/EEk/5MCpZf1MHu5l5yQLbK5lmvyE?=
 =?us-ascii?Q?Z2tzTzTrt4JSC+mFVOSduP+BGtTfmTxfWyMvCxJjHDnEFc6fTDW9scGjL7wf?=
 =?us-ascii?Q?6+m9jSOt+dxaSUN9X4V3Q2gM8vZxiwBnak+UaCdydAe5kgEHNolHmNj5DXms?=
 =?us-ascii?Q?8Bo1E8Jh96zSq/v7dSGonlZz+BVvDupXxUXnbqDyQ7TGVao+qXaST6Mpmf3J?=
 =?us-ascii?Q?dIEpO3+9YUoQGY2WW+j1m6ePG6Nu+iv64g8QD7gAF6OVijoX0KzMI/dQfm/G?=
 =?us-ascii?Q?4ra1sbaA1Jp67u54fXG912aQpTk0tT0MyaLMzRJzUK/BB1Bp6tAYgPL9rwOb?=
 =?us-ascii?Q?EpMs/GL4hxxbkjgCo2bMA1jtorLqcCiCKIMQswmNgfNV6RP+LanFs2RZ8cF5?=
 =?us-ascii?Q?rp5fN9rBpFAyc/gChn7A9PYFqCP7V5wi1HXXpydpBMPuJxTEUC14AI36ucJ1?=
 =?us-ascii?Q?Swd4hIpBDjT/1QZ90/zx2frQzjVr3wTJXxO/FWcDXeHjX1B1jUGW4bgHdDmv?=
 =?us-ascii?Q?U0FP1FMCB+M5Pzt69wXkF0ZPQVEvplV88nuHIDOc5ew097mGvq2MvEKbe4dy?=
 =?us-ascii?Q?oXr1gjYTJiNjAye5D0Ao+kt8WW1mKo93sBu9jMJj3S1fLS/nZJOp3T5pfYm3?=
 =?us-ascii?Q?N73elXWSERAHpSS/YggCi7Igh+zDja+PNqSs/HaAl1D1mSll6+TginfKFMFh?=
 =?us-ascii?Q?nXukddxRuFRmfpCP4kAAoppQ3Mn7nb/t1/j9ekT7aR/XYN6invswojNE1YiV?=
 =?us-ascii?Q?caBfTDOiYrOw6VfsGqArqv0zBbwE1AM9U+LT7t7gzVW1ojt/3qz8yE54DB76?=
 =?us-ascii?Q?l8cCv0btwGvTPhfsMoDr+SVJ0g=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?tIq/fBXP1TwDdExm4lx+paJRqG6c3R1CnzpEq5uiSXGV6UZW2Ba9vWEILGf1?=
 =?us-ascii?Q?IKAQRxaDOHZ/osXezoZ7gg5i+xPXdsO+0+/IOaXtrrGo62M4W+OM2yBFapDI?=
 =?us-ascii?Q?uehw1naxA0sKV2btSDe5B67xv0uo1dW33q53p1pEORGqyBXH3HKMg/VGaqMv?=
 =?us-ascii?Q?ZTsDh6ND5Ktt53jXZBKPCMEXnmr9B4tsI7xbYRh5qn6zovUdGPo4mAIhAJrA?=
 =?us-ascii?Q?ckMsLbsBOWY3h1fw2Ozna8Mc2FaZs0yc86w7e1P0eEZDj5KooQtJ3jZdt3O3?=
 =?us-ascii?Q?8/zJ1TYTfEgOLEtBvEhinbti0LwHO0gD6IKdOq81zkyEFZC7geT1qBIv9IuS?=
 =?us-ascii?Q?USVo+BR5Vwvopa75yloTJbnyGnbpWXkR9dVOU19EG3i4S/B7t4egx+x2G7vE?=
 =?us-ascii?Q?zb3ebJuJ7taOVwtCAyp6KFFQz3ewoJcSNYd974wnBf7FCtd5ZnBsHdyc3qzd?=
 =?us-ascii?Q?RzSmoOJ6uz1ILkcXfpHVe9/gp9IZU4vaPkuFiDIJGVblLr3BF6FxVd7SKk4+?=
 =?us-ascii?Q?wRFgswzsnMW3JVauQs6Sye14iajUcZ42hONxfccdsdMVn5CRFgYp/TTjRs9a?=
 =?us-ascii?Q?AZcp9pw3bO20sTKNY17CiFKuxR7U/QcTbcH+mgD+4lHws4rJsKIHNXoigO5S?=
 =?us-ascii?Q?A7zsaXj2KhX+kHJuDip9WhInAVxecGLi0zqOdEJDFmgXRoYREl97sBrFox1f?=
 =?us-ascii?Q?kBgWcDw4uoTB9JfOoJVKnIQyhW5fG9pGQO71gAGjYibM36yRexNyH+UwZe7Z?=
 =?us-ascii?Q?62zqB8NA5V8UPZYs3LzylApb5X5wdOMEaEoYZPNQBdp97PBqW/aMsBYGjrJx?=
 =?us-ascii?Q?OHZvTaVhtwWH0Jz9Zjj3oDjiZq5tRdhfc7AXT1yebj0AWUQIiJFUWhGBIQc1?=
 =?us-ascii?Q?PjQefLd+6X6sakkfBsJLxvnZUFC6teFnM88d9x8hstaj1dgYSJk6B89zsWbG?=
 =?us-ascii?Q?RgkPj6CJEHCeJeq/npHIdi77S2eUCiTYC7okKgZwYpOh/b16iTkT4gKdwSDq?=
 =?us-ascii?Q?f5989AoawDfNPKlXCtT6b6A3y2fE7w9mUvCkYUBYNkoxLhUEU1mKwTP7Zzet?=
 =?us-ascii?Q?zPScJb4IbOu81lF1qp814YAsoSzHSOlH9eajh5QLnj4t3IHCqLXMKbDXJJW8?=
 =?us-ascii?Q?zyNe82MqyikP35dw03MKs2BZHeYC42lS/oyZYl9vc+d9J7yUj99ZKyyajf4r?=
 =?us-ascii?Q?wYGW+xlQXmIWDcpVJBpeHRHeIZ3AYfohowgamvH9ayF70Mif6uzLRMQX4Utf?=
 =?us-ascii?Q?xvVuF+elKibvIuElRIsu3yKin5n+vz6E585Evn6S7DMVwty5p43W83OrC/V+?=
 =?us-ascii?Q?3eLH/x7bd5USPLJgAk0CrEWLheMf9rjZYxXU12pJ5+Ry9Jltx8i5dHczr6Qf?=
 =?us-ascii?Q?xbG9l0U=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: d8d35979-b4d3-41de-6637-08df5dfa0e26
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 18:01:07.0030
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR02MB9327

From: Mukesh R <mrathor@linux.microsoft.com> Sent: Wednesday, December 16, =
2026 2:41 PM
>=20
> While a rep hypercall on HW confidential VMs (aka CVMs) returns back when
> timeouts occur, on regular VMs it returns only on success or failure.=20

I think it's important to reference the Hypercall Continuation mechanism he=
re.
Suggest adding a sentence and reference such as:

For regular VMs, the Hypercall Continuation [1] mechanism described in the
Hyper-V TLFS transparently handles any timeouts and restarts the hypercall.

[1] https://learn.microsoft.com/en-us/virtualization/hyper-v-on-windows/tlf=
s/hypercall-interface#hypercall-continuation

> Upon success, the rep comp is guaranteed to be same as the rep count.
> So remove the unnecessary loop. Since, historically a loop has always
> existed for the repeat hypercalls, add a WARN() to catch any issues.
>=20
> Also, nmi intervals are rather large, in seconds. Any hypercall that
> is stuck for that long is unacceptable. Remove touch_nmi_watchdog()
> to catch such bugs.
>=20
> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
> ---
>  include/asm-generic/mshyperv.h | 16 +++-------------
>  1 file changed, 3 insertions(+), 13 deletions(-)
>=20
> diff --git a/include/asm-generic/mshyperv.h b/include/asm-generic/mshyper=
v.h
> index b2cc84a18eee..a1a4fe071707 100644
> --- a/include/asm-generic/mshyperv.h
> +++ b/include/asm-generic/mshyperv.h
> @@ -152,24 +152,14 @@ static inline u64 hv_do_rep_hypercall_ex(u16 code, =
u16 rep_count,
>  {
>  	u64 control =3D code;
>  	u64 status;
> -	u16 rep_comp;
>=20
>  	control |=3D (u64)varhead_size << HV_HYPERCALL_VARHEAD_OFFSET;
>  	control |=3D (u64)rep_count << HV_HYPERCALL_REP_COUNT_OFFSET;
>  	control |=3D (u64)rep_start << HV_HYPERCALL_REP_START_OFFSET;
>=20
> -	do {
> -		status =3D hv_do_hypercall(control, input, output);
> -		if (!hv_result_success(status))
> -			return status;
> -
> -		rep_comp =3D hv_repcomp(status);
> -
> -		control &=3D ~HV_HYPERCALL_REP_START_MASK;
> -		control |=3D (u64)rep_comp << HV_HYPERCALL_REP_START_OFFSET;
> -
> -		touch_nmi_watchdog();

With the removal of this call, the #include of linux/nmi.h should be
dropped from the top of this file.

Michael

> -	} while (rep_comp < rep_count);
> +	status =3D hv_do_hypercall(control, input, output);
> +	if (hv_result_success(status))
> +		WARN_ON_ONCE(hv_repcomp(status) !=3D rep_count);
>=20
>  	return status;
>  }
> --
> 2.51.2.vfs.0.1

