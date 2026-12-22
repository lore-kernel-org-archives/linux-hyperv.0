Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797958792;
	b=Tftv2BrwLyGK6jByVv60sNBXQCeJ7/4CrEOpomgAOe14KKd9FHdhv4sXmjMahUMpNb/3
	 xSMCePLFg8HbQXUdUpmFZ+a/X4W78h7Gc6u3PFGP8Eh2evPQpXghxdzwEnkjssUnCO+6+
	 ijCGku4zcJnhjFpXrYWt+SwSVe+zBNL25suw+1HoY3h3gezbKA3huzRGakwU/ygzmtnVQ
	 rMhllNzFJ7wwvUIUxixH4dW2iE0U/5lBYIQEJw1CejA6FGgAz0nGh4qASPWBLgBunmgI8
	 oWTKnZ5fKnTqPNrNNBnQXMk+9IaBjhqIXMgpGthY0erZMTr6VCGmQ3h/8sKIpMuHkuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958792;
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
	bh=wpqkRSQIZUODTne/3sUnW5sHpK58oln4qLTEx3IoWVA=;
	b=zRyUa6KDxoed2wAs9LJFwHopYTWlHkexJXqjOlqCbCXXunMGLlvBvjEX+mtoNdGiTthO
	 83tt4IhchEZQajPrKwEsSNGqNW5BsUQ/y0jwQiJqShvgO+P++aj76bGlKq4SaTjF7gpOo
	 tC1roZRwYxW+boUnEsrdvhhDXWe3yokxbdCunCNA9lXGvWM7iiVKj5yn5GHw5qFUgZspW
	 T5CJTBd9thz0M4RIe18B2PP+rhn06QO98116co/F7YR3L523cbzrRGHOr1J9oCLV/dFCP
	 y69qyKKprj4aXXcMEu0kXhlQsB1hSRIrZiZB5PEcaoaaADk5QK0sxDZKl+sRv4zd36g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=jyDzT9Ra;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.16
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazolkn19010016.outbound.protection.outlook.com [52.103.13.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F068D606A680;
	Tue, 22 Dec 2026 16:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F068D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=jyDzT9Ra
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vxkV4J96N6bubWu91Wcorj4xWhOL/oNbeJzP0yvCEFeT8pukXdZFOHQTdkFwCeX0yChXlQqTAochaoEGMJvd2B+mm3hnnuoKphgJ5DecG72DtzU3HyPcFnEiLNZ37I8sR5iQMHi3AGsZjZLbYS3HZOVGku6NTeMuIcdW+v5Rspd18stYANrI69HwrsniT8LP6xVcpoYdU7JLYB0lSZ37cspI6v1xh6rxli67HTP3su6W4HFtwrT5K/vMBJW/9wjnMRCqoRfZnNstrz7khwJOBTLTkcQmrcWumwRaWxvzoe5slNd+moUlEGuDVtJxZpV0a7snKGpudbbSEc5Tmzug4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wpqkRSQIZUODTne/3sUnW5sHpK58oln4qLTEx3IoWVA=;
 b=WowDGNlbqgM3aY38aq22w2UU+a224ZCAOYypnxlWWmgTrO07P6N0FcIEpU+QMiEseln6r2bQnMhO8EOQkplUtyJYgICkGxEiUpeRbXpaNygDNv825u1uHWX04y4wo36MjWuD8k+IBSXRck/KfZ9lJNX0ftGqyjCdNLhl/OrJrEe1xWcINenmLzp73Jhh/AqTYmegXSkmPsVa/+awXtIEJ+UnpQWM9mbd8wuPwaaCZaoZY3e5Zm49rBKvaaQmYz4t7mkws4nM8ad10Cro4aKCt3/NQJ0jtJyLpANuUKBqvHit0sF5+LFvg9D6EbzNeMbEJGua9z+ZcASBHoBBb8WSGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wpqkRSQIZUODTne/3sUnW5sHpK58oln4qLTEx3IoWVA=;
 b=jyDzT9RamKex/DoKyIVlfZH3U+4exWAqnkKnlY6P6nAaylUJyHoXwdW0dow6iE1Hi2FGdsLW4FTkFS4QMMjlK6Bdx0ivQ1WhBAQTrX/HFkf5s99ciKWk/kIhloLceJplzmWPy3vL1a0ORcYX6zaLrY7LjZnes5Vde0nq9uG1Xx1Y7sY31meVC6OzHqkS7V3rn+AaOVlw2ItKbQ80P7jbTKBLOsivpaz9ra2xoMxFpU8Lbmid5PUMHr6vCpRVwKcXfvyb6A0Xdk/uNFrmA+T4YWBUHj8yaTaE3lLjGjUsidobjEy7kEBPaRepsANnErBRR2hTeHqpTJLqu0OOBMM44w==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by SJ0PR02MB7440.namprd02.prod.outlook.com (2603:10b6:a03:29c::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 16:59:49 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:59:44 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
CC: Kameron Carr <kameroncarr@linux.microsoft.com>,
	"linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Mukesh R
	<mrathor@linux.microsoft.com>, "haiyangz@microsoft.com"
	<haiyangz@microsoft.com>, "wei.liu@kernel.org" <wei.liu@kernel.org>,
	"decui@microsoft.com" <decui@microsoft.com>
Subject: RE: [PATCH] Drivers: hv: Remove loop from hv_do_rep_hypercall_ex()
Thread-Topic: [PATCH] Drivers: hv: Remove loop from hv_do_rep_hypercall_ex()
Thread-Index: AQHdja6NrfG8+UkaSECkMfkt3FEPw7dgRTSAgAAJtgCAAzdwEIAEgVAAgAFEbeA=
Date: Tue, 22 Dec 2026 16:59:44 +0000
Message-ID:
 <MN2PR02MB6863BC0C6D4A19B6062145CED458A@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261216224047.1992027-1-mrathor@linux.microsoft.com>
 <4c01de33-5088-47bb-967d-5bbf66254a9c@linux.microsoft.com>
 <a700976e-22db-4b98-a4d6-0cd62cd50d61@linux.microsoft.com>
 <MN2PR02MB6863F52D2EA4CACA4B5951C9D45B2@MN2PR02MB6863.namprd02.prod.outlook.com>
 <d3422512-cd8d-4897-8b35-b1be07a74404@linux.microsoft.com>
In-Reply-To: <d3422512-cd8d-4897-8b35-b1be07a74404@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|SJ0PR02MB7440:EE_
x-ms-office365-filtering-correlation-id: 1528b143-82e1-431f-74e8-08df604cfa35
x-microsoft-antispam:
 BCL:0;ARA:14566002|25010399006|8060799015|19110799012|8062599012|31061999003|13091999003|15080799012|41001999006|51005399006|24021099003|37011999003|12091999003|40105399003|56899033|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?utf-8?B?VTBIWjhxU0J0amVtS3pmTTlOZ0gvdU1NUUlIWGFKZEh1cXpHMGVrU1FFS043?=
 =?utf-8?B?QzVyQTNWU2FlM1JseEhjZVo4NWF3MkYxL3VYckJVV2cvelhnUHZyLytCUko3?=
 =?utf-8?B?a3RVOTYzWTZNMVpvVmJmNzkyZG9VV3ZHRVdhT1F1eGhTQWltWlJJKzNUNlIz?=
 =?utf-8?B?MmdkWGpieUtCb05BaXZ1Q0xIN1Q4MG8raUczOUQ2bCtpaTVvNkU1Uk81dnlr?=
 =?utf-8?B?M3l1L0grMW5Vam1KWWtaK1RZY3EvbWtwbnMwZExRMHgzVEg4bmVNS2oySngw?=
 =?utf-8?B?OENMb1U4bUQvckJRbmVYSFp3YVBUMzdmbHJkblFJb2pJYkdUT1RiaFZFYWd4?=
 =?utf-8?B?Q25PUFBoS0Y5UWREZGllU0d6SDRKQWlmRWx1eEVlTkZrbEQxVTFhZUxIcU5l?=
 =?utf-8?B?WGx5UXZBSWF4cGEyNWR3c3hMWUdrWjRKZlVoek1iVjVyd295VWsxZjFUcU9E?=
 =?utf-8?B?ZUl6Vm00YXg1SDlDSTRNanU0bnpoSVY3RVg4SnZRNTJjQmhIaTY4dWpjc1Vl?=
 =?utf-8?B?NW1PR2JjRmhXVjhlV2VVOFhkMGprUVMwMzBRNytGMTNodXY5a2dKUGk0Ymor?=
 =?utf-8?B?dEoyN21qS0V5M1U0Z0JqK3RaSWxPZUE0d1ZVT3JId255V2lUcTBmdDlvTWlH?=
 =?utf-8?B?VCsrcjBJTmQyU29ZTGpHVHl0UENUYjdxWHN3UjNMeDFWcW5tL1JjUWpGU0lq?=
 =?utf-8?B?cmtocGNUaVRERE1OZGhUUWdNV0pEeHdhNlJQaFFzQVJCTEFzRCtEMVlhSGVn?=
 =?utf-8?B?VG4wZDVDT3FaSnNvNmg4d3JUTUl0NzNPM2x6ZlJnWW1janNXUUVNSUx5TlZt?=
 =?utf-8?B?TGVaeFA5QlRNTU1rT2NGTUdOeFZzS0dxMXJ5eG52eCtVbHB4b0lQY2lIOHNZ?=
 =?utf-8?B?SVI3Zyt5a2IxVmtJekc3cXB1ZjZESzdqTXU5emNBem15ZVBCZ0xvZ25Hd3hN?=
 =?utf-8?B?RVdJci9VRFZiSU9QUUpJMCsyckNhSWo0RXJhaldRTTZ6VldpSjZ4S2hnNElN?=
 =?utf-8?B?NHFsbDFLLzd5STNOYmYvcnpqRW5mZTdES2p2MUxDR081SlNFL3FiVFVwWGYx?=
 =?utf-8?B?Z2l1RWM4Wkd2NHVjTmFIYjhGMURjVXdLeUpWa1JaK05wR05zZktkcEorN0p5?=
 =?utf-8?B?bkZFaWc5NWNEUnYyMHdkbWlEaUh0VkJSWEwrWnNmOFozN0RSMmlSL2JkaDRU?=
 =?utf-8?B?Ujl1MVVRNFYxNEROV3FWcUJYQ1UxYUJyTS9vOVpMd2x3WEM3SmFrdDhxRzVM?=
 =?utf-8?B?c1ZMbE5FdmRHalkxSCtybjRiL0J3V2srSXgvSFoxY253OEhGb00wUDhNd0F1?=
 =?utf-8?B?cjhBeGE5eVl6SURjMkxuVmY1Y2YrbzRkNlI0U2JURjR0aENOU2laaHNUR3Ry?=
 =?utf-8?B?TWtOWW1MMGxuL0JQc0piK0dEMmhQMCtvcFZNVU5yVlEyMUxaVG0rNTNSVGRX?=
 =?utf-8?Q?bWsrW7Ms?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZFF2KzV1Tlk4bUo5TzVqU1JMZXpUaFh4QlFXcjBZYTc1NDBTTzRoN0ptWDBs?=
 =?utf-8?B?RFlJcjMwNEtRSzBKSmdQdFRDb1BUU3FPTDg0VjVFMVA4ck9CV3FjN0FZbjZY?=
 =?utf-8?B?ZGxiZEx5a0pHMFZnQTJxVk96d3JiTWwyYS9BSGNiNEw0U2lGOFZ6eUcrcHZT?=
 =?utf-8?B?eUttV3VjSlo2QTJSSGtZeENyN2hXSGlpWTkzZjZVRDZEL2ZXOERIRGdqQllD?=
 =?utf-8?B?U2krZHg2UHRLQ2NCd2hPcmo1eU50VUMyUk1KUnROVEdVeEQwT3N6YmpiekQ0?=
 =?utf-8?B?cFNqcmQ1Y1h5dERJNGhweWpJakdrRkZsSm95MTBsNmlDTUpzczkwN0VNYm45?=
 =?utf-8?B?U2pZTjkxamhLN0E4ZW4yaXZ4d3dxUHI4N0FVMjdrRzk1TjJWYTRiakpMSDRj?=
 =?utf-8?B?ZVF0YTAyTFpXWmZZYVNTZW1DTnl2VlB3SjBrM0IxQjcxVnZoT1h4U0MxaFFh?=
 =?utf-8?B?c2c0eEpQTGNFSGFucUdGN3ZyV1pCZFpaVk5XMTZWOTBXWFk5Uk4rRDBJQXh0?=
 =?utf-8?B?VW9QYTFYejRPT3V5TjFMNHp4ZE8xU3NEWm9wbXlKRkppd1h6TVQ5MFBvQmNq?=
 =?utf-8?B?Sm9zS281ZmIrL3pycVB0ajZXb2RWMFd4NFVtZk5URzhSdjVLTkZGams4TGdw?=
 =?utf-8?B?aTd4bnJDdmVUdHk4YmVnQk1tNEZkSDE0c1pvQmx0NXBDMEhaL2dLdjJwUHNL?=
 =?utf-8?B?RnVvaGg3bkNJc1haTlI4ODQrNTAwaU44V3c1L0tJdW41N3Zka2lOKzJ1aXpw?=
 =?utf-8?B?bHpqZ0pPODVsa0pNOG1oZ1B5THZra210NzRIWnZXMUwyN1h6alQ2cERHUkMx?=
 =?utf-8?B?azMrenN0Z0ZkNDk3QnVlKzFnMTBiK0JhU1Q2Rmh0TkZZMjZZZG5FZm02aWgw?=
 =?utf-8?B?a1ZZTU8xNG5DNlBZK0ZLTlByWjRsRlMvVzhQcVdteFF4NGp6ZHhac3N6MG1O?=
 =?utf-8?B?VlVkbC9ZU0MxOCtjMzRYQXVnQmhLbVhOOEpYbGpGMFZBZVcvZm9sdXplSEhG?=
 =?utf-8?B?TVh1cnFZV3FieWhGWlFabGEwcUtLSTZQSzNpK0hJSFVzTGs3ZzQrV0dSV1lz?=
 =?utf-8?B?RDk4Um9lRFpPMUEyTndBY3hDaDB1TTFYV1VIVGRzVy9uSUJWRWUzMUd4MEh3?=
 =?utf-8?B?dFBqVUNjQUcxa04vSG1jbTlnMEpHWHh4Vk1KRjUyaGhCRlBHV24wYm5wVFNR?=
 =?utf-8?B?Qkdia0ZTOXJRRFN2ZXVNMXNHSEExbVJ0UVVzVSt5S2FlOEVWVTJGckFLOWpn?=
 =?utf-8?B?UVpRcDZac0NVU0VzTTlUOEJVajVPSEJETGd4RkNQNXJKdzJKaFc5SkVTNTc5?=
 =?utf-8?B?SFI3WGlwejI3UVl4N0xsUUx3QUE4bXBwYUNTd2VsUm43WWYvd3B1U0R6d0pv?=
 =?utf-8?B?M0FCWSt6azV1NUt2enVWZW9mL1Zhd2ZqNjU1N3dUTHNnZEJpNGplVXBjN0w5?=
 =?utf-8?B?VlJTWHY1Ym03NktHRlcvV0NaUlB5UzFpN2pWSm16eHFleXRmMURmMTFZZ1VN?=
 =?utf-8?B?dzB6QUwxNDFkMjcwbDZKOUZScTlxby9KK3VFdjlCMUJaalBQS1owVUZKWmxt?=
 =?utf-8?B?TVVXWHJwN2xXTzRqU3AwdS9SVXBXdG44Z1BJT3VxNmlySkhhcjNnZU15QWN5?=
 =?utf-8?B?STVKR2hRTEZlOGNDa29aRU1ObE5VN3k2bG4yelRsMUZzSkNRWS94UCtkd0NH?=
 =?utf-8?B?Uzdoc0c2TzZxZ056TFF2R2Z3YVZCelVuZ244QSsySlQwbTFpSzJ5V3h5Vk44?=
 =?utf-8?B?VlFSVnFZRWhuR0l1UzNwU1gyYndvSzJZSlk3ZGljKzYvL0EzMDNDTkE4TmZF?=
 =?utf-8?Q?jtdyuBdUksldeuRJsfUKDO8eE2XwZ/CRnosj0=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 1528b143-82e1-431f-74e8-08df604cfa35
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 16:59:44.1159
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR02MB7440

RnJvbTogRWFzd2FyIEhhcmloYXJhbiA8ZWFzd2FyLmhhcmloYXJhbkBsaW51eC5taWNyb3NvZnQu
Y29tPiBTZW50OiBNb25kYXksIERlY2VtYmVyIDIxLCAyMDI2IDE6MjMgUE0NCj4gDQo+IE9uIDEy
LzE5LzIwMjYgMTA6MDEsIE1pY2hhZWwgS2VsbGV5IHdyb3RlOg0KPiA+IEZyb206IEthbWVyb24g
Q2FyciA8a2FtZXJvbmNhcnJAbGludXgubWljcm9zb2Z0LmNvbT4gU2VudDogV2VkbmVzZGF5LCBE
ZWNlbWJlciAxNiwgMjAyNiAzOjI4IFBNDQo+ID4+DQo+ID4+IE9uIDEyLzE2LzIwMjYgMjo1MyBQ
TSwgRWFzd2FyIEhhcmloYXJhbiB3cm90ZToNCj4gPj4+IE9uIDEyLzE2LzIwMjYgMTQ6NDAsIE11
a2VzaCBSIHdyb3RlOg0KPiA+Pj4+IFdoaWxlIGEgcmVwIGh5cGVyY2FsbCBvbiBIVyBjb25maWRl
bnRpYWwgVk1zIChha2EgQ1ZNcykgcmV0dXJucyBiYWNrIHdoZW4NCj4gPj4+PiB0aW1lb3V0cyBv
Y2N1ciwgb24gcmVndWxhciBWTXMgaXQgcmV0dXJucyBvbmx5IG9uIHN1Y2Nlc3Mgb3IgZmFpbHVy
ZS4gVXBvbg0KPiA+Pj4+IHN1Y2Nlc3MsIHRoZSByZXAgY29tcCBpcyBndWFyYW50ZWVkIHRvIGJl
IHNhbWUgYXMgdGhlIHJlcCBjb3VudC4NCj4gPj4+PiBTbyByZW1vdmUgdGhlIHVubmVjZXNzYXJ5
IGxvb3AuIFNpbmNlLCBoaXN0b3JpY2FsbHkgYSBsb29wIGhhcyBhbHdheXMNCj4gPj4+PiBleGlz
dGVkIGZvciB0aGUgcmVwZWF0IGh5cGVyY2FsbHMsIGFkZCBhIFdBUk4oKSB0byBjYXRjaCBhbnkg
aXNzdWVzLg0KPiA+Pj4+DQo+ID4+Pj4gQWxzbywgbm1pIGludGVydmFscyBhcmUgcmF0aGVyIGxh
cmdlLCBpbiBzZWNvbmRzLiBBbnkgaHlwZXJjYWxsIHRoYXQNCj4gPj4+PiBpcyBzdHVjayBmb3Ig
dGhhdCBsb25nIGlzIHVuYWNjZXB0YWJsZS4gUmVtb3ZlIHRvdWNoX25taV93YXRjaGRvZygpDQo+
ID4+Pj4gdG8gY2F0Y2ggc3VjaCBidWdzLg0KPiA+Pj4NCj4gPj4+IFdoYXQgYnVncyBhcmUgd2Ug
dHJ5aW5nIHRvIGNhdGNoIGhlcmU/IFRoYXQgZXhpc3QgaW4gdGhlIGh5cGVydmlzb3I/IElmIHNv
LA0KPiA+Pj4gSSdtIG5vdCBzdXJlIHdlIHNob3VsZCB1cHN0cmVhbSB0aGF0IGNoYW5nZSBhbmQg
d29yc2VuIHRoZSBndWVzdCBleHBlcmllbmNlDQo+ID4+PiB3aXRoIFdBUk5zIHRvIGhlbHAgaW1w
cm92ZSB0aGUgaHlwZXJ2aXNvci4gVGhhdCBwYXJ0IG9mIHRoZSBjaGFuZ2UsIGF0IGxlYXN0LA0K
PiA+Pj4gc2hvdWxkIHJlbWFpbiBpbiBhIHRlc3RpbmcgcGF0Y2ggb3V0LW9mLXRyZWUgaW4gc29t
ZSBzb3J0IG9mIENJIGJyYW5jaCB0byBjYXRjaA0KPiA+Pj4gaHlwZXJ2aXNvciBwZXJmIHJlZ3Jl
c3Npb25zLCBJTUhPLg0KPiA+Pj4NCj4gPj4NCj4gPj4gSSBiZWxpZXZlIHRoaXMgcGF0Y2ggaXMg
YSByZXN1bHQgb2YgY29udmVyc2F0aW9ucyB3aXRoIE1pY2hhZWwNCj4gPj4gS2VsbGV5WzFdLg0K
PiA+Pg0KPiA+PiBUaGUgcHJpbWFyeSBtb3RpdmF0aW9uIGlzIHRvIHJlbW92ZSB0aGUgZHVwbGlj
YXRlZCBsb29wIGxvZ2ljIGZyb20gdGhlDQo+ID4+IGhhbmRsaW5nIG9mIGh5cGVyY2FsbCB0aW1l
b3V0cyBvbiBDVk1zWzJdLCBub3QgdG8gY2F0Y2ggYnVncy4NCj4gPj4NCj4gPj4gV2UgYXJlIGVz
c2VudGlhbGx5IG1vdmluZyB0aGUgbG9vcCBsb2dpYywgc28gdGhpcyBjb2RlIGlzIGFscmVhZHkg
YmVpbmcNCj4gPj4gdG91Y2hlZC4gSSB0aGluayBNdWtlc2ggcHJvdmlkZXMgYSBnb29kIHJlYXNv
biB3aHkNCj4gPj4gYHRvdWNoX25taV93YXRjaGRvZygpYCBpcyBub3Qgd29ydGgga2VlcGluZy4N
Cj4gPj4NCj4gPj4gQXMgZm9yIHRoZSBXQVJOKCksIHlvdXIgcXVlc3Rpb24gb2Ygd2hhdCBidWdz
IHdlIGFyZSB0cnlpbmcgdG8gY2F0Y2ggaXMNCj4gPj4gd29ydGggY29uc2lkZXJpbmcuDQo+ID4+
DQo+ID4NCj4gPiBJJ2QgYWR2b2NhdGUgZm9yIGhhdmluZyB0aGUgV0FSTigpLiBUaGUgcmVhc29u
IGlzIHRoYXQgdGhlIHJldHJ5IGxvb3ANCj4gPiBiZWluZyByZW1vdmVkIGJ5IHRoaXMgcGF0Y2gg
aGFzIGJlZW4gcHJlc2VudCBzaW5jZSB2ZXJ5IGVhcmx5IG9uLiBUaGUNCj4gPiBIeXBlcmNhbGwg
Q29udGludWF0aW9uIG1lY2hhbmlzbSAoZGVzY3JpYmVkIGluIHRoZSBUTEZTKSBzaG91bGQgZW5z
dXJlDQo+ID4gdGhhdCB0aGUgaHlwZXJjYWxsIGRvZXNuJ3QgcmV0dXJuIHN1Y2Nlc3MgdW5sZXNz
IHJlcHMgY29tcGxldGVkIGlzIGVxdWFsDQo+ID4gdG8gdGhlIG9yaWdpbmFsbHkgcmVxdWVzdGVk
IHJlcCBjb3VudC4gQnV0IGZvciBzb21lIHJlYXNvbiwgdGhlIGxvb3BpbmcNCj4gPiB3YXMgaW1w
bGVtZW50ZWQgd2hlbiByZXAgaHlwZXJjYWxscyB3ZXJlIGZpcnN0IHN1cHBvcnRlZCwgYW5kIHdl
DQo+ID4gaGF2ZW4ndCBiZWVuIGFibGUgdG8gZGV0ZXJtaW5lIHdoeS4gV2FzIHRoZXJlIGEgYnVn
IGluIEh5cGVyLVYNCj4gPiB0aGF0IHRoZSBsb29waW5nIHRyYW5zcGFyZW50bHkgY292ZXJlZD8g
VGhlIFdBUk4gcHJvdmlkZXMNCj4gPiBhbiBhbGVydCBpbiBzdWNoIGEgY2FzZSBzbyB0aGF0IHRo
ZSBzaXR1YXRpb24gY2FuIGJlIGNsZWFubHkgZGlhZ25vc2VkLg0KPiA+IENhbGxlcnMgYXJlbid0
IHByZXBhcmVkIHRvIGhhdmUgdGhlIHJlcCBoeXBlcmNhbGwgcmV0dXJuIHN1Y2Nlc3Mgd2hlbg0K
PiA+IGFsbCByZXBzIGhhdmUgbm90IGJlZW4gY29tcGxldGVkLCBzbyBhbiBleHBsaWNpdCB3YXJu
aW5nIGlzIGFwcHJvcHJpYXRlLg0KPiA+DQo+ID4gTWljaGFlbA0KPiANCj4gV291bGRuJ3QgdGhl
IHVzdWFsIGFwcHJvYWNoIGhlcmUgYmUgdG8gdGhlbiBmaXggdGhlIGNhbGxlcnMgdG8gaGFuZGxl
IHdoZW4NCj4gYWxsIHJlcXVlc3RlZCByZXBzIGhhdmUgbm90IGJlZW4gY29tcGxldGVkPyBJJ2xs
IGxheSBvdXQgbXkgY29uY2VybiBwbGFpbmx5LA0KPiBwYW5pY19vbl93YXJuIHN5c2N0bCBjb21i
aW5lZCB3aXRoIGN1c3RvbWVyIFZNcyBvbiBBenVyZSB0aGF0IHdhdGNoIGpvdXJuYWxzDQo+IGZv
ciBjaGFuZ2VzIHdpbGwgbWFrZSB0aGlzIGFkZGVkIFdBUk4sIHdpdGhvdXQgaGF2aW5nIGZpeGVk
IHRoZSBjYWxsZXJzLA0KPiByZXN1bHQgaW4gdW5uZWNlc3NhcnkgY3Jhc2hlcyBhbmQgbGl2ZXNp
dGUgY2FzZXMuIFllcywgSSB1bmRlcnN0YW5kIEknbQ0KPiBhZHZvY2F0aW5nIGZvciBlc3NlbnRp
YWxseSB0aGUgc2FtZSBraW5kIG9mIHBhcGVyaW5nIG92ZXIgdGhlIGh5cG90aGV0aWNhbA0KPiBI
eXBlci1WIGJ1ZyB0aGF0IHRoZSBsb29wIGRpZCwgZXhjZXB0IDEgbGV2ZWwgdXAsIGJ1dCBJIGRv
bid0IHNlZSBob3cgd2UgY2FuDQo+IGF2b2lkIHRoZSBhdmFsYW5jaGUgb2YgbGl2ZXNpdGUgY2Fz
ZXMgaWYgd2UganVzdCBhZGQgdGhlIFdBUk4gYXMtaXMgaW4gdGhpcyBwYXRjaC4NCj4gDQoNClRo
ZSBhc3N1bXB0aW9uIGlzIHRoYXQgdGhpcyBuZXcgV0FSTiB3aWxsIG5ldmVyIHRyaWdnZXIgYmVj
YXVzZSB0aGUNCmh5cG90aGV0aWNhbCBIeXBlci1WIGJ1ZyBoYXMgbG9uZyBzaW5jZSBnb25lIGF3
YXkuIFRoZSByZXAgaHlwZXJjYWxsIGNvZGUNCndpdGggdGhlIGxvb3Agd2FzIG9yaWdpbmFsbHkg
YWRkZWQgd2hlbiB0aGUgY3VycmVudCBIeXBlci1WIHZlcnNpb24gd2FzDQoyMDEyIChvciAyMDEy
IFIyKS4gTWF5YmUgdGhlIGJ1ZyB3YXMgaW4gdGhlIG9yaWdpbmFsIEh5cGVyLVYgMjAwOCByZWxl
YXNlLg0KU2luY2UgTGludXggc3VwcG9ydCBvbiBIeXBlci1WIG5vdyByZXF1aXJlcyBIeXBlci1W
IDIwMTYgb3IgbGF0ZXIsIHdoYXRldmVyDQpidWcgbWlnaHQgaGF2ZSBleGlzdGVkIGluIHRob3Nl
IG9sZGVyIHZlcnNpb25zIGlzIHByZXN1bWFibHkgZ29uZS4NCg0KQSBtb3JlIGNvbnNlcnZhdGl2
ZSBhcHByb2FjaCB0aGF0IGFsbG93cyBmb3IgdGhlIGJ1ZyB0byBzdGlsbCBiZSBhcm91bmQNCmlz
IHRvIHJldGFpbiB0aGUgbG9vcCBpbiBodl9kb19yZXBfaHlwZXJjYWxsX2V4KCkgYW5kIGp1c3Qg
YWRkIGEgcmF0ZSBsaW1pdGVkDQpwcl93YXJuKCkgd2hlbiB0aGUgbG9vcCBpdGVyYXRlcy4gVGhh
dCdzIGp1c3QgYSBtZXNzYWdlLCBhbmQgd291bGQgbm90DQp0cmlnZ2VyIGEgcGFuaWMgZHVlIHRv
IHRoZSBwYW5pY19vbl93YXJuIHN5c2N0bC4gVGhhdCBraW5kIG9mIG1lc3NhZ2Ugd291bGQNCmxp
a2VseSBiZSBub3RpY2VkIGJ5IE1pY3Jvc29mdCBmb2xrcyBhbmQgdHJpZ2dlciBhbiBpbnZlc3Rp
Z2F0aW9uIGludG8gd2hhdA0KSHlwZXItViBpcyBkb2luZyB0aGF0IHByb2R1Y2VzIGFuIGludmFs
aWQgcmVzdWx0LiBUaGVuIGlmIDIgb3IgMyB5ZWFycyBnbyBieQ0Kd2l0aG91dCBzZWVpbmcgc3Vj
aCBhIG1lc3NhZ2UsIHJlbW92ZSB0aGUgbG9vcCBhbmQgdXNlIHRoZSBtb3JlDQpoYXJkY29yZSBX
QVJOLiBJIHRoaW5rIHRoaXMga2luZCBvZiBhcHByb2FjaCBpcyBiZXR0ZXIgdGhhbiByZXF1aXJp
bmcNCmVhY2ggcmVwIGh5cGVyY2FsbCBjYWxsIHNpdGUgZGVhbCB3aXRoIHRoZSBwb3RlbnRpYWwg
Zm9yIHRoZSBIeXBlci1WIGJ1Zy4NCg0KSXQncyBhIHdvcnRod2hpbGUgZGlzY3Vzc2lvbiAtLSB0
aGFua3MgZm9yIGJyaW5naW5nIGl0IHVwLg0KDQpNaWNoYWVsDQo=
