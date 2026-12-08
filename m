Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754594;
	b=mgXP9AmedxwrlORoCDcrKNN82q8/IUwAa9F9ZJHlD/aLCYmbOo+/p2q2ZPyR8vS6HTD9
	 S4deI0H/THGwSctqcCejSj6cnKZAi2XsRy2600H8Cc5vmQVk1TeZ4q0B+zIKCZUPMjnV/
	 i3Kb9k4duHJWy4vXytIf40GsyXEHT6CVjT5ZDt92yuej2Jza0QIqvntWAG2Avzz/4V4uI
	 WgUO58TIzo8PDzSg5t9nopaMqiyVheuQhQZOn/cWhQAP7NrXrCjvG/ajt+itArOtZRS+Q
	 SiY5Zm6/V93bNYX2dR1TR3FlpMPzq165xYE08cENyKapmG0I9+adOG80K7JUsE6zakg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754594;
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
	bh=ULv6Q9i8i4JjV+Pv/yenTR7gTWQqP3W4YChIe0WqwlM=;
	b=XntjIftKS6xUeR0Wlb07WON51mDfnLYfR7IcoO7LS3IenC36SbK2zy9cKBbbrItlNhX2
	 INvW7OiJzNMK4i61JJ1c2bNx8S3CRK0UBrm6Yecwe6LoKcqDqk+ULzdQiDWlWZDXLP0ya
	 qZCPpdcLHsHlWKlCJtIgQSG+QBSB2lW3psuNlg4ob+zkEvYmiyjnyr/GWYckgjVzfRK3R
	 JP/kpYYSPiNvADT7jvrvnn8aDbajjeRxqAK/KvyabaTzFnDfLYdK7LmjhHc38Tve1bAfz
	 vmS6m+hy4D19Rus8QL4aKTjwz3I7fRwRBxfBbx6jCgeZpf35hePPg5jv8c7ne3/AZVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=nF0mNnYr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.38
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19012038.outbound.protection.outlook.com [52.103.23.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33ABD606A32F;
	Tue,  8 Dec 2026 18:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33ABD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=nF0mNnYr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jQy9dZujuanw4qeW8gru61jzU+5rw5uF57507S9Nl3a5M40PrwAd6BlPrb+vyv9d9YX9R1U+s9/6oaQ1EGBVROcVUXg/E7SrprO31QUtRm3u6/+h7ZX5SXiinJADYCQVvBN7D55CQDEJOrOuWL2VHXfBhQ6g+SVVCcS0WDvJzyGFYgXaS6QkRiCg3ebWcHoDQlpcouHhJA4l2c47bsRmS8OKJ7W/h2y7leeYYk9n+10TAKhj8MEnivv/IbTxEEgk7/sTYdjqOD6SpZsHWbkAktzCtvLvh5tPbFUF82tOvcZ0MH/ZabVWs8fn6y4Aey1jQorWZXoUiuzLg92flh+NSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ULv6Q9i8i4JjV+Pv/yenTR7gTWQqP3W4YChIe0WqwlM=;
 b=cX65W+Vysq99LGkPWPVSZfnFUUgjNW7dGHtSWwG44UWEDYVscRfblIQMMNheyLvtM3OrgI6+BREGB6xfF4CckZBu71EykJyd7YggttqRXpUGEOYlOj8TMrhTogZ7qN1LA/Ldq2qWqqEd2eQ5uHwGo5LqzjqHuER5fIQhsh7EvW6ghdkiz8qcwCzf1gYH+Pvkj76BHCrzO3rynal+n24ANEvbbRDCjw0GbXx5nemubW447BJ+mzBPgc/3QEtqMtO5fn/aiQPV3KLqNRi4iiP3UWfDRV7wjwhD/q4TK3P+YKP8JBOMEQQgu9LMTZha9O6PRyqVcPWu2YQtQMwRHvoVMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ULv6Q9i8i4JjV+Pv/yenTR7gTWQqP3W4YChIe0WqwlM=;
 b=nF0mNnYrMcCwlz0Kq1TeMhiZz+FAH3j3E7fulZbZlEXucbuBTN/AdY8egm00V/Po5GTJqDuxUxDxoUqJtas1z3ASeEykMwWRJd08I0mxwaWLPeat30i5+gx79KJalEIWaN2wTvpQsLt+oNwwfPSR/SYEXqkG0PWqmsUcoLVlgbGHeLHea4NLfk4zLiDtICZDdM6/dA7d1xIToN86PzB3kXcQenspCxS/f6gBTamPelcon03pLWgFzk4Y+znZ186E/k0jIgvR4UpjGEYcZE2H6yFEDLfSjmwQQrPU883HVkIJjxkR1YNL7GrPjn9hyqvefQZli5NdJQHviejCxF5P+Q==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by DS4PR02MB879275.namprd02.prod.outlook.com (2603:10b6:8:53c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 18:29:52 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 18:29:51 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Mukesh R <mrathor@linux.microsoft.com>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
CC: "haiyangz@microsoft.com" <haiyangz@microsoft.com>, "wei.liu@kernel.org"
	<wei.liu@kernel.org>, "decui@microsoft.com" <decui@microsoft.com>
Subject: RE: [PATCH] mshv: Do not map mmio in map user memory ioctl
Thread-Topic: [PATCH] mshv: Do not map mmio in map user memory ioctl
Thread-Index: AQHdc1jYKri8GZ4IqU6twvMrOri3fbc7I4DggAFX2oCAFyImcA==
Date: Tue, 8 Dec 2026 18:29:51 +0000
Message-ID:
 <MN2PR02MB68632163465175C59D280B2ED4562@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261113031343.896489-1-mrathor@linux.microsoft.com>
 <MN2PR02MB6863AD86B89C4055793E6724D4452@MN2PR02MB6863.namprd02.prod.outlook.com>
 <e66367e8-b6d0-b9f2-6e0a-691790c99d27@linux.microsoft.com>
In-Reply-To: <e66367e8-b6d0-b9f2-6e0a-691790c99d27@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|DS4PR02MB879275:EE_
x-ms-office365-filtering-correlation-id: c1b2c7fd-fc03-4b05-8129-08df55593fa8
x-ms-exchange-slblob-mailprops:
 02NmSoc12Dcj/mAxI/NGvzdUkjNASRo/Mp7rDHxm7DJCuMHNBRCiBo/gHJdwNIJb97xzvRoJKJk/8lVcURJA4yh+pOlQc4eM9JhtGmauV3xVBbF9GV3lkJuDZ1q/wOrd48S9beW9+F7pxSlHYn5qa0NDXQzDMx3nEb0cRXJQ/ePZHSvtl+yKQQsPVn6qgKsOBva2FifvZa/RnjW2i57dhdZnS+/gcKdgMTmebYgbve4+FwS0MvWgYwsLnzbLJ4Df0ag0ovIqknvwuO6uEkfUmuBvBIa2V6yjNtYjQjlOExWDWl5mR+UP4r3rMVc6JddgF7vyLkrET1pMPY/z14QelOBOzgFvRKRN5urG6FMfq8zfNqo/srZJibu1v5KlNgmNCIoCb7sNqTy5Y8jn2uFIlXZ+r2hQ+AP8PttSvjxZUlE0WskMQmj+WEmqi0Z9MXy+NDiFmPI6/gdPGnY447mP/pbF16u1iL0HZDgP9z/hhDSXhekFWrTjt7SSRhrjAvHMebBY2lFosZZsbw5rAEMztcV/2sXbH8TbgjKoRH2PlZvwS4sV3QpaMXx8O5tO1U9WPwc9OnBxG43eKg8lIAH14BD0uxApulx+h6gPUjA4e63U4TTSYgYqqb4isvUtxHq1bTIb940d7rIQ69v0RrnRU6MPorsBwsRtis/+XWCKJKK6q5+xfR9L7VHVyd2ekVX2RvoGsmASQHg3wudCe5W+J6ib/+qIjugxLiDhk4tuWq4SuegYS7IvDxONYzn4NXB4
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|25010399006|13091999003|8062599012|8060799015|19110799012|31061999003|24021099003|37011999003|41001999006|15080799012|40105399003|56899033|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?utf-8?B?WXFXSlh2UGJReTlwc3JNTC9aR0d5WHRMc1k4cGtSM2lSYkdZZm1GbjVKcDQw?=
 =?utf-8?B?QzFMZ3I2Y2lqMG51L3dxODN2K1pjejloNWs1WDFDTmJPSXpwaG1SMzRmZ1Z0?=
 =?utf-8?B?Yk0xNC9RRG1vUGNEd0xUM3ozUkNLZXJvdEp2d0cvTFFoUUxnNTZGTmwyT1FU?=
 =?utf-8?B?NG5CS2xqeEdkbWxwT2I2RThXU2pKcS9rVFAxVS8yTDhxSXhHeTk0b1huMFpG?=
 =?utf-8?B?am9jQjBBR1JTa2NpeGdMTnkvRHJReFl2L2RwRWx0dEs3elhHUkFtZXR4M0Qx?=
 =?utf-8?B?Y3YwOWI5bjllYnJjS3l0ZWxMK0gyV0ZhZUR4cnNOV3ZVOFpkTURUUFVQVnBS?=
 =?utf-8?B?UURsTlJpYXI2cjZucVJnbGZlUXgrbWhiL3JHUnJKY3lDSUtnUUtQbEZVTmVU?=
 =?utf-8?B?OFFXYTFuamRHYkI1WGtGQmV5dGc2N0dtVHhCZHR2cXIyemJ3ZkxqaGtLT3RC?=
 =?utf-8?B?TEhLdE1qYkxJb2NkUlZNM2tPRnRWbEJCa1ptUjFSN3luTGJYZ3ZYSE1icmRn?=
 =?utf-8?B?RkdYa0N2U1pIQmN5UmZnbHJDSHJIcTd1UTZqOUVPenRualRJMGdQaG56NDBs?=
 =?utf-8?B?R0hpdHlWSTk5a1NTVVp0NjdTOGhkZUxaQWd4aVJjVEV2R0dtWkJrWHhxVnh4?=
 =?utf-8?B?SSs0Y2ZoelE2MVdtRHVWZ2x0S1NaODQzdkJJT1BnU0hWRnNEMUFkbk91UUM4?=
 =?utf-8?B?KzRJUm1wOFN2OGZ6VjczSnNhaXprZGJqS3BBbndwZmJqR3o3QVRSczJWQ2Yw?=
 =?utf-8?B?Ym5FNzRLZ1N3WWxhVWdiQWJleDVZUzdjdTJRMUo2YWEwblBua2dmSjArbGxI?=
 =?utf-8?B?MzNuWGUyVVV6dTBJOVdoWGVydHgva3dBOUNFMXpicVFseXh3V0xSK0FXbXFv?=
 =?utf-8?B?clBzZlE3UkhLdTRkbnJMNjVrVGpsN1VmbFNnQ0lqWE1ROEpNdVNRMDlCaGtE?=
 =?utf-8?B?VWRHMmJkOGFuZVpMMko2U3NiRDJ2V0RMMTI2blpxdlJhL2dBQm5qa0pSMFlu?=
 =?utf-8?B?ZG1oMlJsZEtDRHYrYk1qeWw1RHd1TG1TbEVZRndJUEVmL1Q1L3g0T3p5ZGxT?=
 =?utf-8?B?WUtWZ2pMSHRyaTNudWVFV1FLVE8zN0hoakU2aHArSWxqeUg1LzlzbVdjVDE2?=
 =?utf-8?B?ZmlRNlE1Nm5zUWk1OUJscm5yWVhVblR6WEc1YUNrSmZNZDdCemZvUnltVmlk?=
 =?utf-8?B?ZXBTRWp1S0NEUzJBMEFISmpEVUxSWjhpb2VZVDlKQldSTXppRVNmNG5TU2xK?=
 =?utf-8?B?T1JHV1BJYjEvbW5ia2NCeEl4Y3VCWlVKWWk4SUtNc252U29yNVMvYUZHODJi?=
 =?utf-8?B?WlM3aXFrRDNyb01XU083UGdqVUVDUVZIVWtFbWdnYS8vcmg2a002eUZGQjNm?=
 =?utf-8?Q?MGrwqmqtJtdGqoxXQUrtA5GGtnO0/DQw=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QWdRbGxOQVRWWVRUNzUvTVpmSThoMy9mTG1NZTdtT1krSFRpMUtidExTVE5i?=
 =?utf-8?B?djF4aG0xTXMxVUpETjhhN2dxcjBFRWNSa09LcHVPS0JSTXZMNGoyclRodjlF?=
 =?utf-8?B?WlArVmx3WmJEcWlGRFdTaXlIeVpyV0ozUis0MDg5Y2VKODV3WG5qZVh3VUcw?=
 =?utf-8?B?NHdaa2xaWXNicytQTzhqUlI0WlB6WlFPMVJGWE5qdm9DTlAyUmdaK3FLd2Z3?=
 =?utf-8?B?T1gvcmxLWVowNkVWRTZoSXk5WHliREE1QWFzM3dPakJqaDA1UjQ0WEQvU0Q5?=
 =?utf-8?B?bjdhVHdFZEw1U0czZ2F0SVd4K2IvOVNhSUdDTTljdHgwbWVKKzdOV05XaDlC?=
 =?utf-8?B?a0wzWVcyTzJJbHFCSDREZU5MbjJocDU3WGlkVXBIbTN4WEw0dExtamtxem5r?=
 =?utf-8?B?VFBycWtGb1hHcnZsZkUycWM3U0FyK1k5MHllTGc4VlJOZE55QlA2aldaT1lH?=
 =?utf-8?B?bUs1TUJaWE1PZ2YxYXl5U2xGVk5Bc3k0R0VEVkJzV3c2R2themJjSHExVjBG?=
 =?utf-8?B?eHQxZ0xOVFQ4aERWRlZBWWhuVUVFVE9MWXRUbkVuZmZ0bkRwNVhmUFpUdG9B?=
 =?utf-8?B?c2tRMmxva0V5c2UrRXlxNEZTcEZYQWpUQUkwSERrdkZMTUZxRmVJcno5QkpS?=
 =?utf-8?B?MEdsQ0Fzc0VOa21KMU10eXVVNmdWMlJ5c2Zvc252M1M1QmJ4Q1RXWCtEN0Nr?=
 =?utf-8?B?Y09BelNtQUo5VXV0cGZZblJUQkRBWkFjZEc1bkYxcEZSKzJZVUdjZ3lSVDdP?=
 =?utf-8?B?OUh2U2VlS0wrNVd1R04wU00zRGdyWHRiWEN5SkFDaVptdnFpZ3NVamkxYnNp?=
 =?utf-8?B?OHFVYVMzSjdSRWpYaXJtYm43ZWdERWdhc2kwMUtqMXFSRk1VMnU0S0ZweXJz?=
 =?utf-8?B?SDFqN1p0aVlJdmQyazJBV2Z3OVBTcnR3WVhHMXhQWm1EU2FqMnpCK3JMS1FS?=
 =?utf-8?B?MTc1a2dRY3BVR2EvczFscXlOQnlTQkRRZ1VGWUpraHVLQ0xNUCtuRG9HV3Br?=
 =?utf-8?B?Mi84Z2paZ0tjaG52Sm1BYXNDaklHZFVrU2kyM0ptbWtyZllPT3RXTlIvS2o0?=
 =?utf-8?B?RjFENFI5N0lEa3pJWXRySVpQZUt1RjhrR3VKU0d3c0pHbHVWb0VZTHVHT1NR?=
 =?utf-8?B?aUEzWWRwSUtyUXVESEIxWGlDa05jaGdOaFdGa2cwVFZYYUVXRE9yTm12OEhh?=
 =?utf-8?B?a0lYY21UTGt0K0h0Zzg0U1dRYUNncmQ1NnJsd0xuWnFYQXRjOUpadjVrdTNW?=
 =?utf-8?B?NXVQbU1Wd2NicmZoNzFhYmxZOGFldEdKRnNZY1piQ2ZxNk9rSGxsdThSeGlp?=
 =?utf-8?B?U0sxakFJM01pWTdTQzlPb0pKb1FoZWF0c0xsTSs1TlY4SU1yK0REVEZUL0h0?=
 =?utf-8?B?dHB2VXE4bjN4WTBWUWxiV3I2NUFPdllrYkt1UjVZT1JLR1hCVStVNDB4UGtz?=
 =?utf-8?B?VlBCeWF6anRYMG50elBYWmp5RXRoQ3VFc290UmhVb2dQVWRud0FPZkZIODh0?=
 =?utf-8?B?bERQZnRqMlk0c1FjUDFHNHRoYThpNFFMRW5vNmV4Q0JmcmNXalN4bUdXN3NV?=
 =?utf-8?B?ZWtDT29Fd0k0N002dW4zLzdUSUFQVy9MdGxQTG5LK1ZJOHIraU9peWhLOXRP?=
 =?utf-8?B?QkF4UTJ1ZFJiVUkyUzB5OE14a2VtUEMxT0hjWi9YWlBEaXpvMnk3cFh0Ukto?=
 =?utf-8?B?N1pYV0RJcFRsWjErbm4xejJGd2FJZzk0eVk5YXBJVm5TM20vTmJWWXVDWm84?=
 =?utf-8?B?bzhOQTNaK085Mk1DUkJaaVVhaXRMODgrL2ZsaUJuMDJoQ3AvSXdNUXUzK3N1?=
 =?utf-8?Q?9jmyk4eSGviDn5fXMajAfI+6CkQR2PR5k6dJc=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c1b2c7fd-fc03-4b05-8129-08df55593fa8
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 18:29:51.8032
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR02MB879275

RnJvbTogTXVrZXNoIFIgPG1yYXRob3JAbGludXgubWljcm9zb2Z0LmNvbT4gU2VudDogTW9uZGF5
LCBOb3ZlbWJlciAyMywgMjAyNiA1OjE0IFBNDQo+IA0KPiBPbiAxMS8yMi8yNiAyMDo0MiwgTWlj
aGFlbCBLZWxsZXkgd3JvdGU6DQo+ID4gRnJvbTogTXVrZXNoIFIgPG1yYXRob3JAbGludXgubWlj
cm9zb2Z0LmNvbT4gU2VudDogVGh1cnNkYXksIE5vdmVtYmVyIDEyLCAyMDI2IDc6MTQgUE0NCj4g
Pj4NCj4gPj4gQ3VycmVudGx5LCBtc2h2X21hcF91c2VyX21lbW9yeSgpIHNub29wcyBpbnRvIHZt
YSB0byBnZXQgdGhlIG1taW8NCj4gPj4gcGZuIHZpYSB2bV9wZ29mZi4gVGhlIG1taW8gcGZuIGlz
IG5vIGxvbmdlciBzdG9yZWQgdGhlcmUgYW5kIHdpbGwNCj4gPg0KPiA+IERpZCB5b3UgaWRlbnRp
ZnkgYSBzcGVjaWZpYyBjb21taXQgdGhhdCBjaGFuZ2VkIGhvdyB0aGUgbW1pbyBwZm4NCj4gPiBp
cyBzdG9yZWQ/IEdpdmVuIHRoYXQgdGhlIGlzc3VlIGZpeGVkIGJ5IHRoaXMgcGF0Y2ggY2F1c2Vz
IGEgc3lzdGVtDQo+ID4gY3Jhc2gsIGl0IHNlZW1zIGxpa2UgdGhpcyBwYXRjaCBzaG91bGQgaGF2
ZSBhIEZpeGVzOiB0YWcgc28gaXQgY2FuDQo+ID4gYmUgYmFja3BvcnRlZC4NCj4gDQo+IE5vLCBi
ZWNhdXNlIHRoYXQgZGlkbid0IGJyZWFrIGl0LCBpdCB3YXMgbmV2ZXIgc3VwcG9zZWQgdG8gYmUg
dGhhdA0KPiB3YXkuIHZmaW8gZm9sa3Mgc3Ryb25nbHkgcmVqZWN0ZWQgYW55b25lIG91dHNpZGUg
dGhlIHZmaW8gZHJpdmVyDQo+IHNub29waW5nIGludG8gaXQsIGJ1dCB0aGUgY29kZSB0byBkbyB0
aGF0IGhlcmUgdW4taW50ZW50aW9uYWxseSBnb3QgaW4NCj4gdmlhIGluaXRpYWwgYmlnIGRyaXZl
ciBjaGVja2luLiBUaGUgY2hhbmdlIGluIHZmaW8gaGFwcGVuZWQgc29tZXdoZXJlDQo+IGFmdGVy
IDYuNiwgYnV0IGxpa2UgaSBzYWlkLCBvdXIgbG9va3VwIHdhcyBpbGxlZ2l0IHRvIGJlZ2luIHdp
dGguDQoNCkFwb2xvZ2llcyBmb3IgdGhlIGxhdGUgZm9sbG93LXVwLiBZb3VyIGNvbW1pdCBtZXNz
YWdlIHNheXMNCnRoYXQgdGhlIGlzc3VlICJ3aWxsIGNhdXNlIHRoZSBzeXN0ZW0gdG8gY3Jhc2gu
IiBEb2VzIHRoYXQgbm90DQp3YXJyYW50IGEgRml4ZXM6IHRhZyBmb3IgdGhlIGluaXRpYWwgYmln
IGRyaXZlciBjaGVja2luIHNvIHRoYXQNCnRoaXMgcGF0Y2ggd2lsbCBiZSBiYWNrcG9ydGVkPyBP
ciBhcmUgdGhlIGNpcmN1bXN0YW5jZXMgc3VjaA0KdGhhdCB0aGUgY3Jhc2ggZG9lc24ndCBoYXBw
ZW4gaW4gcHJhY3RpY2UgKG1heWJlIGJlY2F1c2UgdGhlDQpWTU0gbmV2ZXIgbWFwcyBNTUlPIHVz
aW5nIHRoaXMgaW9jdGwpPyBTb21lIGV4cGxhbmF0aW9uDQpmb3IgZGVhbGluZyB3aXRoIChvciBu
b3QgZGVhbGluZyB3aXRoKSB0aGUgY3Jhc2ggc2VlbXMgd2FycmFudGVkLg0KDQpNaWNoYWVsDQoN
Cj4gDQo+ID4gSXMgdGhlIG1taW8gcGZuIG5vdyBzdG9yZWQgc29tZXBsYWNlIGVsc2UgdGhhdCBp
cyBhY2Nlc3NpYmxlPw0KPiA+IEknbSB3b25kZXJpbmcgaWYgdGhpcyBwYXRjaCBpcyBhIHRlbXBv
cmFyeSBiYW5kLWFpZCB0byBwcmV2ZW50IHRoZQ0KPiA+IGNyYXNoLCB3aXRoIHVwZnJvbnQgbWFw
cGluZyBvZiBNTUlPIHNwYWNlIGNvbWluZyBiYWNrIGFnYWluDQo+ID4gbGF0ZXIgdmlhIGEgbW9y
ZSBjb21wbGV4L21vcmUgY29tcGxldGUgZml4Lg0KPiANCj4gSXQgaXMgc3RvcmVkIGRpZmZlcmVu
dGx5LCBidXQgdGhlIHBhdGNoIHRvIG1ha2UgdGhlIGxvb2t1cCB2ZmlvDQo+IGZ1bmN0aW9uIHB1
YmxpYyB3YXMgcmVqZWN0ZWQuIEluc3RlYWQsIGkgc3VwcG9zZSB3ZSB3aWxsIGRvIHdoYXQNCj4g
a3ZtIGRvZXMgd2hpY2ggaXMgbG9vayB1cCB2aWEgdXNlciBhZGRyZXNzLiBUaGF0IHdpbGwgYWxs
IGJlDQo+IHBhcnQgb2YgdXBjb21pbmcgImd1ZXN0IHBjaS1wYXNzdGhydSB1c2luZyBpb21tdWZk
IiBwYXRjaGVzLi4uLg0KPiANCj4gPj4gY2F1c2UgdGhlIHN5c3RlbSB0byBjcmFzaC4gTW9yZW92
ZXIsIGl0IGlzIG5vdCBsZWdpdCB0byBvYnRhaW4NCj4gPj4gbW1pbyBwZm4gdmlhIHRoYXQgbWV0
aG9kLiBTbywgcmVtb3ZlIHVwZnJvbnQgbW1pbyBtYXBwaW5ncywganVzdA0KPiA+PiBjcmVhdGUg
cmVnaW9uIGFuZCBkbyBiYXNpYyBjaGVja3MuIFRoZSBtbWlvIGVudHJpZXMgd2lsbCBiZSBwb3B1
bGF0ZWQNCj4gPj4gb24gZGVtYW5kIGR1cmluZyBpbnRlcmNlcHRzIGluIGZ1dHVyZS4NCj4gPj4N
Cj4gPj4gU2lnbmVkLW9mZi1ieTogTXVrZXNoIFIgPG1yYXRob3JAbGludXgubWljcm9zb2Z0LmNv
bT4NCj4gPj4gLS0tDQo+ID4+ICAgZHJpdmVycy9odi9tc2h2X3Jvb3QuaCAgICAgICAgIHwgIDEg
LQ0KPiA+PiAgIGRyaXZlcnMvaHYvbXNodl9yb290X2h2X2NhbGwuYyB8IDE1IC0tLS0tLS0tLS0t
LS0tLQ0KPiA+PiAgIGRyaXZlcnMvaHYvbXNodl9yb290X21haW4uYyAgICB8IDI4ICsrKysrKysr
KysrLS0tLS0tLS0tLS0tLS0tLS0NCj4gPj4gICAzIGZpbGVzIGNoYW5nZWQsIDExIGluc2VydGlv
bnMoKyksIDMzIGRlbGV0aW9ucygtKQ0KPiA+Pg0K
