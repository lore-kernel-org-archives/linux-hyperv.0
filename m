Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797713423;
	b=gIptHZaKCpxVar0W95zLy0vM7F6e5xcYZgp1vGi3PAatF5319vXpUIQpEn5E04bJmj+o
	 GAtsG8W7vSajG1A6VaaDg7QuzSXSD6ZMR185D5+hpBIs4esbJg06gGy/RV7oVYdPWueQy
	 GgBKamsMfwILuZFaGePkrMFWV1H8UCSS4/J2fLcKErMtiM5CVoxSOBeGG07T1mR0nk1bF
	 f19/M64mqeAL4DAGZoq14kGPmx4kjm2cWb1ffCMNAmloaa6s1w47nYle1CFLQC+MiFljD
	 NdhN8Ed/TT9HxocBU91E9dzH+ZZiw4IQioIS7UaGcg+xBDJ+e1HyvI4L+GjaCumZJCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713423;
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
	bh=6tAXeAbULL0uApmPK0RV/Bwf/U1T1lqaXUsXtioKcG8=;
	b=ctpDgYkSKUqLUk/xXlRj1LuiniqxRIZ3/xtwe0bcerERY89yYBkCUnpQzpEdKNXRGgvL
	 vAyCq4FgQ7Q7G3TuDJpZTGSGN2BHt2gwEf+bYpRdq13t2Dn5xx6yI4xZqLtq3UTj3fQg5
	 PaLuCC8rkJPG76JCgXbn9RuTTlvpLu6AictuwSMZTmhlRlFA5UDc0xrc1aq3QpiicpVPi
	 qxPiHYpm/PYlO8rKEHDrbC8mSebL12hmnRtfiL/dx8sf0U2bnLSvdh5AxcwQohDQzBzKN
	 m/BQIiz6PAS6AdD4eRR+0ruLpiU2MeMo4MZ2xZNfDZXkyyUhNmreBE7CukigmWf5haQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Ycdu9umG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.49
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazolkn19012049.outbound.protection.outlook.com [52.103.2.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3427E606A32F;
	Sat, 19 Dec 2026 20:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3427E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Ycdu9umG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VqPaFveyP2Ap5+4qVEluJ8S1jxwHtefI7hYUntC/1i3Rwr01OoOrUsw6qbsGLCdch4bgTuvZAIzVAS9KVuem1RUyMFGmUtN6oNAcCNfnizdMmyowoXwOVJ1Fk3OYqDwXkieuL2kVbpb+KwGctsCs8/SUuvcKJbJQQAOKhhjK2E4x3Juu3WeYiooAJVW8eLKf6nkWIA6TP68OiEqGsIebA2zu+dA5/c33ioWntv+1T83rGtNkCjUJZhWohUk1O4FvUQcsJDaJ6NQRF9QPNGX6nEJcl1Y731rnsuBMaBfvgpGiojXiF4YPvnFNjAh+oOo36E/IGTGiyPqqG1284spoXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6tAXeAbULL0uApmPK0RV/Bwf/U1T1lqaXUsXtioKcG8=;
 b=qtC1mGMptcQHLn2MG55wld0+T++jwHFuYUl4ySsEk4OxKeDe2uVWM+yv50uD2+lqEco3zA7bpxU3fsFWcdnJrlqi99vwBDMW2WDty5kw0p3A29e/bEf4IC71Qp7cSwbVCNg+k2/AVtqI2gsiPJ9mQeajvFoGZXgFFiX68JdF44s9YeDjC0I8Jn9yV+W9wkMMO4Nzt+WC0kq2uZmSzZ3I+zdc2uvsDeB2+WGq8+eS3wq2ssY3VCSUx7P//sXhXnZmrjh9fazhrslbg0aMR5q/GGkE6MmvVksyTvs8ew0FXaOQ6tsnWyYEw4i4wHzIyytGJc7+yV6evOd8Us3UhlyJdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6tAXeAbULL0uApmPK0RV/Bwf/U1T1lqaXUsXtioKcG8=;
 b=Ycdu9umGm9IvosdApkVdWZyJGRh43XHeKON+7DYlBXYhhk7OhlWC7GiI4dzMGfXOTZNhv9ltaC3+By1n9nGhnA6iRN6HPo+te233djzQvaQyfveKpQPOGWC7uD9Y3ehVMbBi4ettAjbVdcLPuMYmWsstnxjY87zg9n3yWq+tbRRLt5evu0zj/UouYY+u9hb+ZovV/KZR73NlwSWbQGCowZqWDlk5VX6jzcsRv8B2o93cJdARaUy3UQsRV9Uq65F3wX+yYVqLVgh40jVoLZ3Z2tvhkvBIkPPDE5txBCgzEkD1yNvXrtdHNlHsQjc80vpR+NLq+C1ylEFRtMzda4l/NQ==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by FT1PR02MB923229.namprd02.prod.outlook.com (2603:10b6:170:34::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Sat, 19 Dec
 2026 20:50:21 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0709.015; Sat, 19 Dec 2026
 20:50:20 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Hamza Mahfooz <hamza@kernel.org>, Linux on Hyper-V List
	<linux-hyperv@vger.kernel.org>, "wei.liu@kernel.org" <wei.liu@kernel.org>
CC: "mukeshrathor@linux.microsoft.com" <mukeshrathor@linux.microsoft.com>,
	"magnuskulke@linux.microsoft.com" <magnuskulke@linux.microsoft.com>,
	"dblanzeanu@linux.microsoft.com" <dblanzeanu@linux.microsoft.com>, John
 Starks <jostarks@microsoft.com>, Haiyang Zhang <haiyangz@microsoft.com>,
	Dexuan Cui <decui@microsoft.com>, Naman Jain <namjain@linux.microsoft.com>,
	Nuno Das Neves <nunodasneves@linux.microsoft.com>, Muminul Islam
	<muislam@microsoft.com>, Anatol Belski <anbelski@linux.microsoft.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] mshv: Add an ioctl to scrub partition state
Thread-Topic: [PATCH] mshv: Add an ioctl to scrub partition state
Thread-Index: AQD22N5bD+ANhF4AGNAx3LqAppZtTQKD1qn7uR4i6sA=
Date: Sat, 19 Dec 2026 20:50:20 +0000
Message-ID:
 <MN2PR02MB68634F033D66E07FAB3BFAF9D45B2@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261029062801.28598-2-wei.liu@kernel.org>
 <179727275739.991049.2509511357597618007.b4-ty@b4>
In-Reply-To: <179727275739.991049.2509511357597618007.b4-ty@b4>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|FT1PR02MB923229:EE_
x-ms-office365-filtering-correlation-id: fd8c4a6e-6f54-41fe-34cd-08df5e11b23e
x-microsoft-antispam:
 BCL:0;ARA:14566002|4140399003|41001999006|24021099003|25010399006|51005399006|8062599012|37011999003|19110799012|8060799015|31061999003|15080799012|13091999003|1602099012|40105399003|102099032|10035399007|4302099013|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?utf-8?B?V3lTVmxPcHV1c1dkVjJyTUdUT0R1cXNMQStxOGlmbVpWeUVabUQrSGd5dWR4?=
 =?utf-8?B?NnpGYVZnWVR3OSswWHJ4Qk1hMDJuMzVGamxjMUNTL1BWQTVhUFFlL1VhWWxE?=
 =?utf-8?B?VE1oZWNmQ25PZlJuYlB3Z2dqdzBOTHpCMnlMWUVCSlVWa0Y0RWVhbzZkS2Rz?=
 =?utf-8?B?aEVEOFFqT3FLcWpGL2lIUW9SK2l1VURFenR1SzJEV1ZaK0sxeVlFckpMVDBN?=
 =?utf-8?B?c0F4NXlNckZMcmF1MXBESjZWTWxtalI0eEtLR3lRV09FS2R4VkpLbTZCVitK?=
 =?utf-8?B?UG1RVG16K2duWFMwMVhqU3d1d1g4cGZRRTNSc2x3UlFtdUk2dW5XaUhJL0x2?=
 =?utf-8?B?S3hPdEpocWJQdUNOM3dWU2RKS0d5SHo2TWFyTDFXdTQ4UmNHYU95YXdqK0I1?=
 =?utf-8?B?aUUxVktyMTBOSjYxSTBCK3hGa1Vpb0NReVJVZGNaNVBHQkRKa2lvQS9RWHNJ?=
 =?utf-8?B?cG0yeTNpTU5MbWtrL1ZzQW9ET3RnN0RMRXV5TWduVXZXNlVuL0lIaDBrWGlh?=
 =?utf-8?B?L0pYTXZuVGErTk00TUlhZC9ham9LUzVoTXRUbExPaWNldG1reWcxMTg0OHY2?=
 =?utf-8?B?Y3cxbkFPTTloSmgrVUFMb3I4ajFkbjlUZjJSbllrcko2RlVKOGQ2a0p3WGd1?=
 =?utf-8?B?aHF5UkJJbUE0QkREZUx0T1FxVkJwcWtmVzA4cGJkQVFzR0ZUbzVYKzhuNlhi?=
 =?utf-8?B?SzdrZEI4R0U0VkIwSXhDY3JGdGZXeCswZmpmSkxpZ2JGSzNqQnRZSnhOUjhw?=
 =?utf-8?B?QUl1aUhFcXQxSnhHK0EwRmRvZ0ZhUTNPT0diTzFyN2JzSXkwODFienJhNHI5?=
 =?utf-8?B?ZHZScTE0N0lvMkVPSnhNRlhBcEowYmg1TWI4Z3VsekYwalE1RmoxaEl6NFlB?=
 =?utf-8?B?WjZJbmQvcU5MOERkVGRSL2ErTG80VUVqaFJtNGd1cWV4MWIvRWtQSjlyd1Yz?=
 =?utf-8?B?ZHMyaWR4OWNtWXhuVVhzdG9yQ1pmOXdFRGhRaklKRUJIbmhGWklDT0RGL1Fk?=
 =?utf-8?B?bThjVHM1K2hoMlhQaSt1Y0I5MUZKcGdxL3NSVWo3ajN3R2kvUmwxZWZzK01F?=
 =?utf-8?B?U24yTVRmMzZjVFAzOWlldDZZZzF6UlJZamRkRlJKNnFjUm53ZWNsZDhhS21P?=
 =?utf-8?B?NmtwYmFobDd4Szc5QmJWV3pLRHZoTHovODM0Z1RpSFBaeEkxcFBKOTJUVWRy?=
 =?utf-8?B?ZGNZUlB5SktneVI5eUhGTnp6c2pXOVRIdXZSN1RqVXJ6VjNVSkN6U0F6ek02?=
 =?utf-8?B?ZkpIY0FiMGExNWhjNnEwRWVqYzhIL1h3bTcyOEJoTzE1a2ZBNHIxS1Erajdv?=
 =?utf-8?B?cXk5N0tpTVhaNnRtRXlRUy95Z0YyRXlpZ1VTc3UxZXg1VTFmbGlKTlJDYjB1?=
 =?utf-8?B?NW5qb2F3OW81Nzk5ZnNhY3pmZHZvVVVkR2krRnBJSEIwMUVOdmtjajIzK3Ru?=
 =?utf-8?B?ZEI5Wld0V1BmMkFCOHRud2M3MTRVUXJNNU5xUlNBPT0=?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?L0d2cHZ2SG5nY3ZENStpRUUyWTNGNmU5NTdDalJxbmFPRkpRSzNSVkZpdUtG?=
 =?utf-8?B?QXJMMk95RnFONWk1V0MvN3JoenZ0dk5RbHFzUzhYVmxNNWFMZkVBOW44Y3Yw?=
 =?utf-8?B?dXZBc0hZUkNUcnk4NUhwb3d2eFU0WW4rUE1uU1BFWFQ0T1l2VFJac2dPeTdL?=
 =?utf-8?B?RnZwcFRNSjl3dVAxUkE1Q1N5UWJuOHJXR3plaHBMcFpTaERDaXc1VVkrK0ZG?=
 =?utf-8?B?dWFMd2FmcFUrZSt6MlVtcTlyUWF2Y3I4SHhtUFJUZGMwV1pYZmhMemp4Z0J1?=
 =?utf-8?B?MGJ1Mk1zZU5hSDI4OVJCWFZqYUxiSTlBOVA1WTR5YWFMYTgwaVRWdFQ5SUFF?=
 =?utf-8?B?VGg3ZkRxZ0wwSThlTlVGUkxEYWtoTElzSzFuUmsyQzI4emdMbXVYWENad0JM?=
 =?utf-8?B?NTFsbE1SbUhlTTc4Rmd1ZEFyL0E5UitKMEgvOXNoTE02cGRKS0tlYVdHZ0g4?=
 =?utf-8?B?RDVRWERiT2QzbUZhdWdhZHJoS1ZhUlRJVU5Zbk56akI2eWxRRnc4NlZDa01v?=
 =?utf-8?B?UGFXUWQ0cS9ZdlduUlBoa2J0Wk1FQkZxYWYxaWtLc2drV0poa2liV3p2VVdT?=
 =?utf-8?B?WlRrMDJ3SXE2cW9Kb0NNWTdjQWY4bWpJalpSVFdja2hFcFYvZzVqZGRMdmd1?=
 =?utf-8?B?Q0NnL0U3dXdLbE1kcTIrVU9RbGRUWmV2aXM3YWlHRTBvOWFydmRKTk5kbktk?=
 =?utf-8?B?bHlqanFKK09RWVc1OWpTVWtrMjVJSGw2Vm9DQ28ra2FhV3Vrd1ZWTUZ1RkVR?=
 =?utf-8?B?V2FjdkU3QkVKV3BTS3Z4b25EVE5JY0tORUNUWWhRaTVqNi9Sc0dnTGk4NVI0?=
 =?utf-8?B?ekQ3RlBCeXpZYWFhRjMwL3EwQVlHeEJST3kwcVFKaXBGWUpiQU14MHRIM1Zr?=
 =?utf-8?B?blhyNENoenZFbE9WNkZXL0NRQmpReHRKbUZPUThDNHJNaldxUUluN1puQW1Q?=
 =?utf-8?B?Ky9iekJlUEFrbEY1NUgxdkwxcGZJbmdyM1NVc2JFcWtxdy9pOGtmamV4dXNu?=
 =?utf-8?B?YXEvTXZyb2xEV2JoQmZGUW5iWGR3VEtoT2k1N295RFN4RkVUWDFkamJyS1pO?=
 =?utf-8?B?ckRqRVVHV0dvd2ozR04wRlRBYllrZzZ2MmFZREFMM3N3WGNMbm9pSS94bGpO?=
 =?utf-8?B?MFdNOWN3Y3kzVEUxb0Zkc1NQMmxGZXlYbjZqdERQY2ZJeTRxV3NUUzF0TnR5?=
 =?utf-8?B?a3dJVXJZbEZDUE9vWCtUUzQ1YWN6MmI1bmc1bGNqa3pJSGJtdVlwZzRTQTJm?=
 =?utf-8?B?TjNIU2NacWdlbWFOcEQzUXo3NWR3MllmOVdiMktlZVZrQUhoUTMrUTZwRTJv?=
 =?utf-8?B?R0prYUxRODZKZXVjWEV5czY0V0ZRLzFWc09WcFFKcjBLczg2UlBacjg4eXJK?=
 =?utf-8?B?M0laR1JBeXdlclpScUNyckc1S3VSNnI4akZvVCtpUnhLd1ZXbjJ4Q21XaG42?=
 =?utf-8?B?VmdpbHZESWN1c2V5dy9HLzJUZEc1ZVZlV091UCtUWGJWZ2NvYmtpUVNkOTE0?=
 =?utf-8?B?SE9KZkVLQktmR25GOGJVemNTMHpmdURLTHdPK0ZQRDVNclNteDZIbVdQTTVr?=
 =?utf-8?B?VVRUeHhoVjRSN29NSlp0a2dWYVloZFVxY3VzS3VjbWRjSldlU1NKa2JVOWNG?=
 =?utf-8?B?WWRNRkdPRVVOUDBGcE9BN1luaUg0TFNMdyt2eU5KeDczUDE4VVQ4UHM3WWUx?=
 =?utf-8?B?UTJFT3BWZjhaVzF4aXV4RTNTQmdwNUVpT0JETVhaU1dGVFZMVGpMV0JpNW5o?=
 =?utf-8?B?VUd4NEN5QWhMdG1qZ1FhZXBLREt6eUhiVXZEQml0REl3alRoZnVpUVB2a2V5?=
 =?utf-8?Q?uIy+tjFjlMqpm5nRKq5W5AB+JwEOIXoTxoYc4=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: fd8c4a6e-6f54-41fe-34cd-08df5e11b23e
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 20:50:20.7756
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR02MB923229

RnJvbTogSGFtemEgTWFoZm9veiA8aGFtemFAa2VybmVsLm9yZz4gU2VudDogTW9uZGF5LCBEZWNl
bWJlciAxNCwgMjAyNiAxMDoyNiBBTQ0KPiANCj4gT24gV2VkLCAyOCBPY3QgMjAyNiAyMzoyNzo1
NCAtMDcwMCwgd2VpLmxpdUBrZXJuZWwub3JnIHdyb3RlOg0KPiA+IFVzZXJzcGFjZSBWTU1zIG5l
ZWQgdG8gcmVzZXQgYSBjaGlsZCBwYXJ0aXRpb24ncyBoeXBlcnZpc29yLW1hbmFnZWQgc3RhdGUN
Cj4gPiB3aXRob3V0IGRlc3Ryb3lpbmcgaXRzIFZQcyBvciByZWJ1aWxkaW5nIGl0cyBtZW1vcnkg
YW5kIGV2ZW50ZmQNCj4gPiByZWdpc3RyYXRpb25zLiBFeHBvc2luZyBIdkNhbGxTY3J1YlBhcnRp
dGlvbiB0aHJvdWdoIGdlbmVyaWMgaHlwZXJjYWxsDQo+ID4gcGFzc3Rocm91Z2ggd291bGQgYnlw
YXNzIHRoZSBzeW5jaHJvbml6YXRpb24gYW5kIGNhY2hlZC1zdGF0ZSB1cGRhdGVzDQo+ID4gbmVl
ZGVkIGJ5IHRoZSBkcml2ZXIuDQo+ID4NCj4gPiBBZGQgTVNIVl9TQ1JVQl9QQVJUSVRJT04gYXMg
YSBuby1hcmd1bWVudCBwYXJ0aXRpb24tZmQgaW9jdGwuIEhvbGQgdGhlDQo+ID4gcGFydGl0aW9u
IG11dGV4IGFuZCB0cnktbG9jayBlYWNoIHBvcHVsYXRlZCBWUCBtdXRleCBpbiBpbmRleCBvcmRl
ciwNCj4gPiB1c2luZyB0aGUgcGFydGl0aW9uIG11dGV4IGFzIHRoZSBsb2NrZGVwIG5lc3Rpbmcg
bG9jay4gUmV0dXJuIC1FQlVTWQ0KPiA+IHdpdGhvdXQgaXNzdWluZyB0aGUgaHlwZXJjYWxsIGlm
IGEgVlAgaXMgYnVzeS4gVGhpcyBleGNsdWRlcyBWUCBpb2N0bHMNCj4gPiB3aXRob3V0IHdhaXRp
bmcgaW5kZWZpbml0ZWx5IGZvciBhIHJ1bm5pbmcgVlA7IHVzZXJzcGFjZSBtdXN0IHN0b3AgaXRz
DQo+ID4gcnVuIHRocmVhZHMgYmVmb3JlIHJlcXVlc3Rpbmcgc2NydWIuDQo+ID4NCj4gPiBbLi4u
XQ0KPiANCj4gQXBwbGllZCB0byBoeXBlcnYvbGludXguZ2l0IChoeXBlcnYtbmV4dCksIHRoYW5r
cyENCj4gDQo+IFsxLzFdIG1zaHY6IEFkZCBhbiBpb2N0bCB0byBzY3J1YiBwYXJ0aXRpb24gc3Rh
dGUNCj4gICAgICAgaHR0cHM6Ly9naXQua2VybmVsLm9yZy9oeXBlcnYvbGludXgvYy9iMmExZTU1
ZmNhYTcNCj4gDQoNCkknbSBjb25mdXNlZCBhYm91dCB0aGUgc3RhdHVzIG9mIHRoaXMgcGF0Y2gu
IFdoYXQgZ290IGFwcGxpZWQgdG8gDQpoeXBlcnYtbmV4dCB3YXMgdjEgb2YgdGhlIHBhdGNoLiBC
dXQgdGhlcmUncyBhIHYyIFJFU0VORCBbMV0gdGhhdA0Kc2VlbXMgdG8gYmUgdGhlIGxhdGVzdCB2
ZXJzaW9uLCB3aXRoIGFkZGl0aW9uYWwgU2FzaGlrbyBjb21tZW50cyBvbg0KdGhhdCB2MiBSRVNF
TkQuIFNob3VsZCBiZSB2MSBiZSB1bi1hcHBsaWVkIHVudGlsIHYyIChvciBhIHYzKSBpcyByZWFk
eT8NCg0KTWljaGFlbA0KDQpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtaHlwZXJ2
LzIwMjYxMjE0MTY0ODU4Ljg2MTE0OS0xLWhhbXphQGtlcm5lbC5vcmcvDQo=
