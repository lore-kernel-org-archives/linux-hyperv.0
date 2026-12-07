Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796655684;
	b=NSyj+/XUFTEhmf87cONWe+lxAj/Bm8kihlGJbLB103Ne1gsek7UOrGxfeEwG3HBShRYO
	 S+QzIk+472QnCzWkpaZ6RQ5wExnD9kjNQaDIO58O4mSXiqO9pRIuAcxmPVUovNE++z2Vz
	 /a52BCPiVZ643QaP0tF7tnruYoiAORyjKkZsBdOLgXyMwj3XPSuShHlVFcNEn3d1VECMJ
	 fUYARs9MTvQg1mtcT3/mpFTAShP3L7+hpQ4POlOgieOhwe+B4wh1kwFyAUqxr/US/m8NC
	 smjvr70OWSugELh/ZHlvjJtXXmJnsrzLcFbPPCKYMiubSsJECiUHBCKktGBxKcgFiQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655684;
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
	bh=ummw3vJZfiOZxXorQgiVIU69OmbiBRFnbJxVPEASsEQ=;
	b=g/FXRV56xRboPKsZlfFdmPVLAAX/TLSjqo4mYbYLxnwgS7ha4FopRo6blVwhm0h2n5a6
	 7ZYdHjpnFtXUb9z5RRO6xHkw7LMER5EFP3Uc8SHmBS8dXPwx0+XURpih+ryv55oFTCUG/
	 EInJzTnaKMcxzK80qNHDjxzCMIwA4v9tDuvjmU3U6Ab3W5TuBlwIylRAsv4CbbI6qMqH6
	 HuNfAPPbnLbOTITfeZyx2FEaFNCThq0BjXZowshYGEpKxtK3e7ERdrC9BhuuxDMQa2odt
	 ifpb5X5fkh7DXxbW2FZSauA+MxNDgI9B0bsVBZ3p5qH3W4jJmCyF3ongRPb74Iq72pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="s/nbrvCn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.91
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazolkn19013091.outbound.protection.outlook.com [52.103.20.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1396D606A689;
	Mon,  7 Dec 2026 15:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1396D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=s/nbrvCn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e+8+OTLwcjLBEUyNKEI9iwkvBG1G1s2ItUgSjiik3sST6aYHLWFl7f6seRicYW1iTkMfWKDYN8kqjQ5N53b+3dmf1TOSoWW4Yble7K9oWvFIswKiAMDuJxDNYhuhfjnnu7XkADpf2OHM9WC2NZXpVx7W8kSYc5byfkslzMq4vzM8AFjAy+qiFGhoE+xA05Ejke+ZoMq00ZQ4PLQdyBatzwosbKkQegpDqNiJ+bZic/VSJ8s4p658S4CyIey3HdSjHV4W2oTckmTzd/n1QH+nTEy97yHgjVu+CKyb7o92v7/sDD9f22JQkSp3xcbK964sIRmTb3CSqjhxxE7qCbGw8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ummw3vJZfiOZxXorQgiVIU69OmbiBRFnbJxVPEASsEQ=;
 b=OQRv33IgVkSIo9n3wioOYK0yBfuSj6g98bajPFLya0X0PBPC4Ap2gMvGDvcBsMW9e46RLE1AoTRhSomxYCg0xl2IWn5q8aPmMy0M+YoY5xXi5lrQC8/Wa1TAOIUdWC9g9eSu+aDsQorIV9zwDWYiic4IAC4JM5pCmFSiSz7QIrXxeWwcaxZI20U+nHtbmfAV+gPhvNKGH1g+Uj5HH1DF+cjLNEBDcXsTVEFqBbVsGzbOjfyBkan6lg9lSZ9pwkVho3F865F98ZwgpNeSejyjh4dTKXQNqYooPZphDrCTTiN/2i6CduaBgwxpYBos7SkZCb+FsgVg+OVcb0yOdWJUYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ummw3vJZfiOZxXorQgiVIU69OmbiBRFnbJxVPEASsEQ=;
 b=s/nbrvCnE3SEIELA9Dkj2yDBmW5kRKFqOlcVMQ057P3qKRPQoCznQ+HSAk6aTN3SBfuN9SmCY8VuCJ0mGJN17OAeEoeggLJzbfh3dQDXI7RNSp/E5P1wxlvZ9xUemozWHm2HswL2MKXqhPdJgFAiw3TZRtdzUEMldw74WbWXbkBjIV4XsqY4MhxDHwfk1P3UxmbvgVUMJKOAzdXLMasT4oOL49mi9n6jhtDcgPvDwiiTo5azpiHm/D14pfxzluf7ksl86dbrEVwozkch871M/KZPePviXcC4teZmLpd1Wcse4noVxpjXTQ1OeR0eEdw4semTQuGzY1LLZ5zYdkUW6Q==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by IA3PPFCD3A462C2.namprd02.prod.outlook.com (2603:10b6:20f:fc02::25d) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:01:15 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:01:14 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Naman Jain <namjain@linux.microsoft.com>, Michael Kelley
	<mhklinux@outlook.com>, "haiyangz@microsoft.com" <haiyangz@microsoft.com>,
	"wei.liu@kernel.org" <wei.liu@kernel.org>, "decui@microsoft.com"
	<decui@microsoft.com>, "tglx@kernel.org" <tglx@kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>, "bp@alien8.de" <bp@alien8.de>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, "x86@kernel.org"
	<x86@kernel.org>, "luto@kernel.org" <luto@kernel.org>, "peterz@infradead.org"
	<peterz@infradead.org>
CC: "dave.hansen@intel.com" <dave.hansen@intel.com>, "hpa@zytor.com"
	<hpa@zytor.com>, "riel@surriel.com" <riel@surriel.com>,
	"schandna@linux.microsoft.com" <schandna@linux.microsoft.com>,
	"qq570070308@gmail.com" <qq570070308@gmail.com>,
	"houwenlong.hwl@antgroup.com" <houwenlong.hwl@antgroup.com>,
	"zhouchuyi@bytedance.com" <zhouchuyi@bytedance.com>, "jgross@suse.com"
	<jgross@suse.com>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v3 0/5] x86/hyperv: Account for lazy mm_cpumask
 maintenance
Thread-Topic: [PATCH v3 0/5] x86/hyperv: Account for lazy mm_cpumask
 maintenance
Thread-Index: AQHdgU2XJ7thVEqUBkCOCxdgCPVU5bdQrclggAC5aICAAE3LcA==
Date: Mon, 7 Dec 2026 15:01:13 +0000
Message-ID:
 <MN2PR02MB6863DBF888E44A6BBD2638CCD4572@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261201043642.1054258-1-namjain@linux.microsoft.com>
 <MN2PR02MB68635EF5967949A3D3F4D425D4482@MN2PR02MB6863.namprd02.prod.outlook.com>
 <b16092e9-126f-46cf-aa00-0fad988b3318@linux.microsoft.com>
In-Reply-To: <b16092e9-126f-46cf-aa00-0fad988b3318@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|IA3PPFCD3A462C2:EE_
x-ms-office365-filtering-correlation-id: 3cc377c0-f23e-4750-8ce4-08df5472f019
x-microsoft-antispam:
 BCL:0;ARA:14566002|13091999003|37011999003|15080799012|11091999009|21061999006|41001999006|31061999003|25010399006|8060799015|8062599012|19110799012|24021099003|51005399006|3412199025|440099028|102099032|40105399003|12091999003|1710799026;
x-microsoft-antispam-message-info:
 =?utf-8?B?MGVlQ3NPTHdoYTByTHZWaUJCOEtzUEdnSzVsS1RsY0QyVU1USVp1UUo5eWZC?=
 =?utf-8?B?SndjR1o3djVIRFFBRVFRWnczdUVQRHJ1ckVIOW42SHZkZWhaaEV1cE5RdFJZ?=
 =?utf-8?B?WVEzeForZ2YyNklRZU1hTi9MMy9Hcnc2QjU3QkxLN3IzT3dKRXpJK0hScDlZ?=
 =?utf-8?B?NUlsSWJySjcvaFFQaHVqSnRPK2VmRW9pb1k3UkdTNEYwTWJXY2lYNEJ3aFIx?=
 =?utf-8?B?MXdmVkZVdGV5Qy9USlRPS2pwdjZlTkNnZ1RKdzdINms2eER1VWh0OTJiWGtI?=
 =?utf-8?B?NzNBZzkzeGUySkFtK3hHcnA4S0F1YWlmM1ArOTZiZ2NndXlFYUFaMmM1dkkz?=
 =?utf-8?B?U211NlYrM2NFMXZtWVo4YUFmRU45VW1pTUFkMTFCbFlHVHBhN0VobWRQaWZU?=
 =?utf-8?B?Y2JPS2VLUVBkOTlLQWxqVzhSSXZsYU13N0xvQk03KyticUM4VEtpUVlXdW1J?=
 =?utf-8?B?Mk9rcUlOUVpzSVJtZkM0SUdmQmhjeERWeWRqNkM4STE0d3JLOEMxbFJhS2xs?=
 =?utf-8?B?SUYzQUJJSnQwYnlFUXBIOXBmRnNsc1pnRUNaQ2Eyd3JmWGtlWWZDTThmVjdU?=
 =?utf-8?B?ZzJKRnNFYWwrWlVFbmpPNCtPRm9QVVkxakNEbnJpelVqcFBDQWRIdDRzWE1y?=
 =?utf-8?B?V2xIUk00TkM2ZVlTUFI4M2JJNFNCTWNWUGkyNzlGLzhQbmFkM2J4U2lBYmtj?=
 =?utf-8?B?RjJNUUhwV3hnczFBdXJTWEhuLy94VGxicVliNEYxMGFaSEo5VGhNSTExSG5X?=
 =?utf-8?B?a2x1UnIxenFLck5GTmVHWU1vVEpWZFAyRW94clBYUGNERGZCMnBLOFdnM2FE?=
 =?utf-8?B?c1FURkY1b2FqTWJoelVuY25nUlFTblZNZlVqTlhvbUlLOVpBQVROZW9CcEVt?=
 =?utf-8?B?MDhMcC9QTGo4NlE3Z0ttZ1A3aW9lUXNsQlVjYjFqTmpNUkVPYW9VZ3J4RDZM?=
 =?utf-8?B?cHd3K1RsckUvZC9ZeGdNemxZeEw2NnJ3bWhBNHZ1azZlVnBZZlBEQ2lYUzVh?=
 =?utf-8?B?ckFTdHJoUjJKeUl0cXZ0TXpZQmtPaHFYcjF0N1Z0TDY2MEZMdmd2T3JoNC9l?=
 =?utf-8?B?Z1FPRlJUTVFFKzZZRDdBSVA1VnBHbUZnVmR0NnR4YzZSZDZKQjcxZ05jajBh?=
 =?utf-8?B?bkRDQ1ViMHlqRkxybFZJVWIrdisxaEFmK3QwMFdvT3I3ZEI3N2xoUHQrQWl1?=
 =?utf-8?B?RFIxYndBS1NBZG5sRS95N09aaW04a3dhME8wWmJjTlNxTlQ0ZVVKM2k4QjZJ?=
 =?utf-8?B?b3paZXcvMVU5eUJkL1lXcXZ0SWRFRHpDYUs5K21CWUwvSlZlOWJleHE1c0Jh?=
 =?utf-8?B?RTZlVmRnRzNnSHd0RHo4VlI2MTZpSk5QWE5ZZXlZdkhkcCtta1RXVmIvdFNw?=
 =?utf-8?B?alFma3MzTUR2TDBpU3grNHU4aTNzTXhGS2FxcnRvRU9KeDhLTGxmaTVtYTY1?=
 =?utf-8?B?TUF1dW5Uc0p6bmxzbHVCMXNXUFJVVFVjSHA4SUtFWjNrcFdRalZWU0tEYm1I?=
 =?utf-8?B?d000UUVsVWl4NWYzbllOSWxTeEsyUWh4YytwSXRFSVUyOFJIeHl6dExHeVZL?=
 =?utf-8?B?Sndidz09?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?R011bENDUVEzV3Q1Um9sQThQQ2xUZlN6TlRYYkZuMWZJOVBDYXhKL29TUlBr?=
 =?utf-8?B?c0FBM3ZZQm9VOEF2Y2pSNk1TNXNqSWlIT00xQTBOdTdlSlhSTHYxVUhPNHpI?=
 =?utf-8?B?cGtXdk5CRC96cGFIZzRtUGYxS29oOEVFVUdaVVlwWVgvNlgzU1ZSN1ZDeCtp?=
 =?utf-8?B?bFdYcFRISHFPNFRPSWt6dDUrUzYrTUJsbWhxR1JURlR1dFJGTGtnc0plWnly?=
 =?utf-8?B?TUZoR2lDeG14Uy9PMDJDRWFVdktxb3phNjJFbjdLQm1aMksrcHBZYVpsSVNv?=
 =?utf-8?B?L0J6UXA5WUtYeHA5bG8wbmFiUDExMFN5T2FIanYrdmkvdmxrWTltSGdhWmpS?=
 =?utf-8?B?UWd4WHNacEdDNGhYbnFINVlKbWFwL3ROWGovOUhQbmV5cVpTNDVycXpRVXJV?=
 =?utf-8?B?UW1xb21rTUY4TURqbXRKYklyRTNRT2xLL0h2MVZ3WGt4ZEhuZThtRVUzc3Na?=
 =?utf-8?B?QW8xaU0yeXIwdHVJUDhNVzBIaHdra2Q1bjU3bTlZMjQ3R05mN0NKVThnMlhH?=
 =?utf-8?B?VlVvdVJmTUF3TmZMSm1zREo5SWZyMm5rR0NzdGhRcmFYc0tUbTgxSkh5R0Jw?=
 =?utf-8?B?U0FJOGlFSnlRMkJBSGtLdUFHVTdYcENZVGNic0VjSGxSMVNNMWxiL2RpT3RT?=
 =?utf-8?B?WGlXNTN5OFQxcXh5aUJsUkpCSkNBSE4yUGV6LzNUNmFxL2tXVjdobWVkZ2FJ?=
 =?utf-8?B?MzY3K1ZCWmJzSm02akJoYThuNUdnU1ZuUmtuT2Jkb2tSTHd3S09GWVZvdHJZ?=
 =?utf-8?B?M1lta0ptTklnSnJQNFdFSmRzbWtZb2hseHRqU2UwWXYxckpTWlk2MmkyL05D?=
 =?utf-8?B?VUVzcDlRVDE2ck93YXVGWHBQNGpxWFhxdFNUakJQcm5aY1VENGFrUG1BdDJW?=
 =?utf-8?B?aXhXM3ZnYkx5TnJpSnVISzhUVEVGZCtjU3BZdStOa1BhTTdWaklKbnlETm9i?=
 =?utf-8?B?N2dtQWxQUkU3TkQ5N1RLa0phS2R5TDh1WVFRUDZjMWdkeW5aTHJTN2s4VGN6?=
 =?utf-8?B?MGd1VjFQdWlHZ2ZBR3BNK1l2ZGJKQ1BPbWJaMjMvaloyV1N5eU95MXhJTCtl?=
 =?utf-8?B?TVYzVjYvMk9GemorRm9rbVpreVN1SWhlNG9rUnJlZ2hWTVRHTmRsaDFteGg2?=
 =?utf-8?B?aVVBbkJXbUNRcEg3VCtmcE10VnUwdGxnbElpM1FFeGh6WVZ2WGhVS1pYdGdO?=
 =?utf-8?B?ektFd2VPR0VKa0gzR3BHeFkwdDNUeEVhZ1llUmNiRTZ3dUVteTRGK1BPUjNX?=
 =?utf-8?B?UE1ndFM2TVh6TFR1ZlVSbmJtRVdhVlNDckpSRGR5bjFVcEVxSks5cVVYV1JL?=
 =?utf-8?B?SEVQNC9DVk9PZ2Y0dzhqU0p5TzltU21TanV4cGdzU3JaUjgvVGJPUkcwQ0pY?=
 =?utf-8?B?V2hqUC8wM2xsWDhzTXZQNlo3RHNDUUw1T2ZkdkVvUFVDNGJ2ZmNuWnBoYlR2?=
 =?utf-8?B?a3lqMlV6WjY1MEhxWHV4anFQK0c5dEdmNzRjekErV2RpZHk5N1NPQjNzM1Nl?=
 =?utf-8?B?R2pOd0hmQW9sN0tZbUlrak1XbUlUU2dOTUZmZ2NTalJiQmltdU5VWW9jSXFZ?=
 =?utf-8?B?bUJaMzFxNlNCR0pvN1JVdlNzdUdNVEdEbTZ5bHVkVXN5OS9LUHlXU3JKRFpX?=
 =?utf-8?B?c1dnT2o3V3p3VERqWlRveTJSaVBvM2R5ZmRzbGxFQU5Hc2d4L0I3ejhjT1NN?=
 =?utf-8?B?b2IwOEJ6ZzBmRGdlMWVwcE92U3Z2UWpnQXB3MkNLWWVqMCtaKzNuTmw3TnFR?=
 =?utf-8?B?eHczVStwdDVjcE9hUEt6TnJmTGxDWVNYNiswZHhZTXJxZ0Q1Yk9Edld4eVBz?=
 =?utf-8?Q?2Jx7ngdXQe1vAmPF16Fv+5idJXWsyhBJRZrWE=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 3cc377c0-f23e-4750-8ce4-08df5472f019
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 15:01:14.0808
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPFCD3A462C2

RnJvbTogTmFtYW4gSmFpbiA8bmFtamFpbkBsaW51eC5taWNyb3NvZnQuY29tPiBTZW50OiBNb25k
YXksIERlY2VtYmVyIDcsIDIwMjYgMjoyMyBBTQ0KPiANCj4gT24gMTIvNy8yMDI2IDQ6NDkgQU0s
IE1pY2hhZWwgS2VsbGV5IHdyb3RlOg0KPiA+DQo+ID4gQW4gYWx0ZXJuYXRlIGFwcHJvYWNoIHRv
IHNvbHZpbmcgdGhlIHByb2JsZW0gd291bGQgYmUgdG8gZ28gYWhlYWQNCj4gPiBhbmQgY2xlYXIg
dGhlIENQVSBpbiBtbV9jcHVtYXNrIGluIHN3aXRjaF9tbV9pcnFzX29mZigpDQo+ID4gd2hlbiBh
IFBWIGZsdXNoX3RsYl9tdWx0aSBmdW5jdGlvbiBpcyBzZXQuIEluIG90aGVyIHdvcmRzLCBwdXQN
Cj4gPiB0aGUgYmVoYXZpb3IgYmFjayBsaWtlIGl0IHdhcyBiZWZvcmUgY29tbWl0IDIwOTk1NGNi
YzdkMCB3aXRoDQo+ID4gdGhlIGFzc3VtcHRpb24gdGhhdCBmb3IgdGhlIFBWIGZsdXNoIGNhc2Us
IHRoZSBjb250ZW50aW9uIG9uDQo+ID4gbW1fY3B1bWFzayBpcyB0aGUgbGVzc2VyIGV2aWwuIElz
IGl0IHBvc3NpYmxlIHRvIGdldCBjb21wYXJhdGl2ZQ0KPiA+IHJlc3VsdHMgb24gdGhlIHJlcG9y
dGVyJ3MgOTYtdkNQVSBWTSBmb3IgdGhpcyBjYXNlIHRvIHNlZSBpZiB3aGF0DQo+ID4gSSdtIHN1
Z2dlc3RpbmcgaXMgdmFsaWQ/DQo+ID4NCj4gPiBOb3RlIHRoYXQgWGVuIGFsc28gaGFzIGEgUFYg
Zmx1c2hfdGxiX211bHRpIGZ1bmN0aW9uIHRoYXQgY2FsbHMNCj4gPiB0aGUgWGVuIGh5cGVydmlz
b3IgYW5kIGRvZXNuJ3QgZG8gZmx1c2hfdGxiX2Z1bmMoKS4gU28gWGVuDQo+ID4gZ3Vlc3RzIHdv
dWxkIHByZXN1bWFibHkgaGF2ZSB0aGUgc2FtZSBwZXJmIGlzc3VlLiBNeQ0KPiA+IHN1Z2dlc3Rp
b24gd291bGQgc29sdmUgdGhlIHByb2JsZW0gZm9yIFhlbiBhcyB3ZWxsLg0KPiA+DQo+IA0KPiBJ
IHRyaWVkIHRoaXMuIElzIHRoZSBkaWZmIGJlbG93IHdoYXQgeW91IGhhZCBpbiBtaW5kPw0KPiAN
Cj4gSHlwZXItViBhbmQgWGVuIHNldCBhIGZsYWcgd2hlbiB0aGV5IGluc3RhbGwgdGhlaXIgUFYg
Zmx1c2gsIGFuZA0KPiBzd2l0Y2hfbW1faXJxc19vZmYoKSB0aGVuIGNsZWFycyB0aGUgQ1BVIGZy
b20gdGhlIHByZXZpb3VzIG1tLiBLVk0gaXMNCj4gaW50ZW50aW9uYWxseSBsZWZ0IG91dCBiZWNh
dXNlIHRoaXMgcHJvYmxlbSBkb2VzIG5vdCBzZWVtIHRvIGJlIHByZXNlbnQNCj4gdGhlcmUuIEJh
cmUgbWV0YWwgYWxzbyBrZWVwcyB0aGUgbGF6eSBiZWhhdmlvdXIuDQoNCkFncmVlZC4gS1ZNJ3Mg
UFYgZmx1c2hfdGxiX211bHRpIGV2ZW50dWFsbHkgZ29lcyB0aHJvdWdoDQpuYXRpdmVfZmx1c2hf
dGxiX211bHRpKCkgc28gaXQgc2hvdWxkIGJlIE9LIGFzIGlzLg0KDQo+IA0KPiBNeSBsb2NhbCBB
enVyZSBWTSB0ZXN0aW5nIHJlc3VsdHMgbG9va3MgZ29vZCwgYnV0IEknbGwgdHJ5IHRvIGdldCBt
b3JlDQo+IHRlc3RpbmcgaWYgdGhpcyBpcyB3aGF0IHlvdSBhcmUgc3VnZ2VzdGluZy4NCg0KWWVz
LCB0aGlzIGlzIGV4YWN0bHkgd2hhdCBJIGFtIHN1Z2dlc3RpbmcuIFdoYXQgeW91J3ZlIGltcGxl
bWVudGVkDQpiZWxvdyBsb29rcyBjb3JyZWN0IHRvIG1lLCBidXQgSSBkb24ndCBoYXZlIGV4cGVy
dGlzZSBpbiB0aGlzIGNvZGUsDQpzbyBkZWZpbml0ZWx5IG5lZWQgdGhlIG1tIHBlb3BsZSB0byB3
ZWlnaCBpbiBvbiB0aGUgaWRlYSBhbmQgeW91cg0KcHJvcG9zZWQgaW1wbGVtZW50YXRpb24uDQoN
Ck1pY2hhZWwNCg0KPiANCj4gLS0tDQo+ICAgYXJjaC94ODYvaHlwZXJ2L21tdS5jICAgICAgICAg
ICB8ICAxICsNCj4gICBhcmNoL3g4Ni9pbmNsdWRlL2FzbS90bGJmbHVzaC5oIHwgIDMgKysrDQo+
ICAgYXJjaC94ODYvbW0vdGxiLmMgICAgICAgICAgICAgICB8IDEwICsrKysrKysrKysNCj4gICBh
cmNoL3g4Ni94ZW4vbW11X3B2LmMgICAgICAgICAgIHwgIDEgKw0KPiAgIDQgZmlsZXMgY2hhbmdl
ZCwgMTUgaW5zZXJ0aW9ucygrKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2FyY2gveDg2L2h5cGVydi9t
bXUuYyBiL2FyY2gveDg2L2h5cGVydi9tbXUuYw0KPiAtLS0gYS9hcmNoL3g4Ni9oeXBlcnYvbW11
LmMNCj4gKysrIGIvYXJjaC94ODYvaHlwZXJ2L21tdS5jDQo+IEBAIC0yNDMsNCArMjQzLDUgQEAg
dm9pZCBoeXBlcnZfc2V0dXBfbW11X29wcyh2b2lkKQ0KPiANCj4gICAgICAgcHJfaW5mbygiVXNp
bmcgaHlwZXJjYWxsIGZvciByZW1vdGUgVExCIGZsdXNoXG4iKTsNCj4gICAgICAgcHZfb3BzLm1t
dS5mbHVzaF90bGJfbXVsdGkgPSBoeXBlcnZfZmx1c2hfdGxiX211bHRpOw0KPiArCXRsYl9jcHVt
YXNrX2VhZ2VyX2NsZWFyID0gdHJ1ZTsNCj4gICB9DQo+IGRpZmYgLS1naXQgYS9hcmNoL3g4Ni9p
bmNsdWRlL2FzbS90bGJmbHVzaC5oDQo+IGIvYXJjaC94ODYvaW5jbHVkZS9hc20vdGxiZmx1c2gu
aA0KPiAtLS0gYS9hcmNoL3g4Ni9pbmNsdWRlL2FzbS90bGJmbHVzaC5oDQo+ICsrKyBiL2FyY2gv
eDg2L2luY2x1ZGUvYXNtL3RsYmZsdXNoLmgNCj4gQEAgLTI2NCw2ICsyNjQsOSBAQCB2b2lkIGZs
dXNoX3RsYl9vbmVfa2VybmVsKHVuc2lnbmVkIGxvbmcgYWRkcik7DQo+ICAgdm9pZCBmbHVzaF90
bGJfbXVsdGkoY29uc3Qgc3RydWN0IGNwdW1hc2sgKmNwdW1hc2ssDQo+ICAgICAgICAgICAgICAg
ICBjb25zdCBzdHJ1Y3QgZmx1c2hfdGxiX2luZm8gKmluZm8pOw0KPiANCj4gKy8qIFNldCBieSBw
YXJhdmlydCBmbHVzaF90bGJfbXVsdGkoKSBpbXBsZW1lbnRhdGlvbnMgdGhhdCBza2lwIGZsdXNo
X3RsYl9mdW5jKCkuICovDQo+ICtleHRlcm4gYm9vbCB0bGJfY3B1bWFza19lYWdlcl9jbGVhcjsN
Cj4gKw0KPiAgIHN0YXRpYyBpbmxpbmUgYm9vbCBpc19keW5fYXNpZCh1MTYgYXNpZCkNCj4gICB7
DQo+ICAgICAgIHJldHVybiBhc2lkIDwgVExCX05SX0RZTl9BU0lEUzsNCj4gZGlmZiAtLWdpdCBh
L2FyY2gveDg2L21tL3RsYi5jIGIvYXJjaC94ODYvbW0vdGxiLmMNCj4gLS0tIGEvYXJjaC94ODYv
bW0vdGxiLmMNCj4gKysrIGIvYXJjaC94ODYvbW0vdGxiLmMNCj4gQEAgLTkxOSw2ICs5MTksMTQg
QEAgdm9pZCBzd2l0Y2hfbW1faXJxc19vZmYoc3RydWN0IG1tX3N0cnVjdCAqdW51c2VkLCBzdHJ1
Y3QgbW1fc3RydWN0ICpuZXh0LA0KPiAgICAgICAgICAgICovDQo+ICAgICAgICAgICB0aGlzX2Nw
dV93cml0ZShjcHVfdGxic3RhdGUubG9hZGVkX21tLCBMT0FERURfTU1fU1dJVENISU5HKTsNCj4g
DQo+ICsJCS8qDQo+ICsJCSAqIFBhcmF2aXJ0IGZsdXNoZXMgdGhhdCBieXBhc3MgZmx1c2hfdGxi
X2Z1bmMoKSBuZXZlciBjbGVhcg0KPiArCQkgKiBzdGFsZSBiaXRzLCBzbyBjbGVhciB0aGlzIENQ
VSBmcm9tIHRoZSBwcmV2aW91cyBtbSBub3cuDQo+ICsJCSAqLw0KPiArCQlpZiAodGxiX2NwdW1h
c2tfZWFnZXJfY2xlYXIgJiYgcHJldiAhPSAmaW5pdF9tbSAmJg0KPiArCQkgICAgIWlzX25vdHJh
Y2tfbW0ocHJldikpDQo+ICsJCQljcHVtYXNrX2NsZWFyX2NwdShjcHUsIG1tX2NwdW1hc2socHJl
dikpOw0KPiArDQo+ICAgICAgICAgICAvKg0KPiAgICAgICAgICAgICogTWFrZSBzdXJlIHRoaXMg
Q1BVIGlzIHNldCBpbiBtbV9jcHVtYXNrKCkgc3VjaCB0aGF0IHdlJ2xsDQo+ICAgICAgICAgICAg
KiByZWNlaXZlIGludmFsaWRhdGlvbiBJUElzLg0KPiBAQCAtMTMyOSw2ICsxMzM3LDggQEAgc3Rh
dGljIGJvb2wgc2hvdWxkX3RyaW1fY3B1bWFzayhzdHJ1Y3QgbW1fc3RydWN0ICptbSkNCj4gICBE
RUZJTkVfUEVSX0NQVV9TSEFSRURfQUxJR05FRChzdHJ1Y3QgdGxiX3N0YXRlX3NoYXJlZCwgY3B1
X3RsYnN0YXRlX3NoYXJlZCk7DQo+ICAgRVhQT1JUX1BFUl9DUFVfU1lNQk9MKGNwdV90bGJzdGF0
ZV9zaGFyZWQpOw0KPiANCj4gK2Jvb2wgdGxiX2NwdW1hc2tfZWFnZXJfY2xlYXIgX19yb19hZnRl
cl9pbml0Ow0KPiArDQo+ICAgU1RBVElDX05PUFYgdm9pZCBuYXRpdmVfZmx1c2hfdGxiX211bHRp
KGNvbnN0IHN0cnVjdCBjcHVtYXNrICpjcHVtYXNrLA0KPiAgICAgICAgICAgICAgICAgICAgICAg
IGNvbnN0IHN0cnVjdCBmbHVzaF90bGJfaW5mbyAqaW5mbykNCj4gICB7DQo+IGRpZmYgLS1naXQg
YS9hcmNoL3g4Ni94ZW4vbW11X3B2LmMgYi9hcmNoL3g4Ni94ZW4vbW11X3B2LmMNCj4gLS0tIGEv
YXJjaC94ODYveGVuL21tdV9wdi5jDQo+ICsrKyBiL2FyY2gveDg2L3hlbi9tbXVfcHYuYw0KPiBA
QCAtMjE5MSw2ICsyMTkxLDcgQEAgdm9pZCBfX2luaXQgeGVuX2luaXRfbW11X29wcyh2b2lkKQ0K
PiAgICAgICBwdl9vcHMubW11LmZsdXNoX3RsYl9rZXJuZWwgPSB4ZW5fZmx1c2hfdGxiOw0KPiAg
ICAgICBwdl9vcHMubW11LmZsdXNoX3RsYl9vbmVfdXNlciA9IHhlbl9mbHVzaF90bGJfb25lX3Vz
ZXI7DQo+ICAgICAgIHB2X29wcy5tbXUuZmx1c2hfdGxiX211bHRpID0geGVuX2ZsdXNoX3RsYl9t
dWx0aTsNCj4gKwl0bGJfY3B1bWFza19lYWdlcl9jbGVhciA9IHRydWU7DQo+ICAgICAgIHB2X29w
cy5tbXUucGdkX2FsbG9jID0geGVuX3BnZF9hbGxvYzsNCj4gICAgICAgcHZfb3BzLm1tdS5wZ2Rf
ZnJlZSA9IHhlbl9wZ2RfZnJlZTsNCj4gICAgICAgcHZfb3BzLm1tdS5hbGxvY19wdGUgPSB4ZW5f
YWxsb2NfcHRlX2luaXQ7DQo+IA0K
