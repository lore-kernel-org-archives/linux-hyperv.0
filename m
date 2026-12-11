Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029427;
	b=vvd+qZMgU6GCgNzN3Rb+7EnDoSdJyMNm5+FdaL8x14y2kG/OtPdPznCoRscLdsWkB3Qn
	 iVNpXLHL8rlSjNnQdYZKQr0fJA7fN1r/yCvUkUin8FvO6dmlF+skUZyv1YTiVXB3uUHQY
	 9qjNUKy76fdDKwB8XPRD5lm3B9sBOSeDSDRj/QW7U/kYdWYZOQlLuJwv7v0eXCciSHZLk
	 JrA1dabdt9AO25kxYEeYBwtZ8+kKmEDTrMKeePk9o4Syb0/rdXY+sX0ZMYNEB/oM2/YtA
	 kxbSsSkBk2RSlkNTI7VsOjiw8U9X4p1O8WtziLD9jvfI5oOhd9IS1+TlM4aTcawQi9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029427;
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
	bh=FbxpkuTHDEgt0odG33hqgn3dK8VJrKYk0xZpaINBweE=;
	b=Xd2bp3KHscILCcqK34BnDYUR7z4NGAvTbZ0TUbh8f+MJYDy4f+7vNUZvGaHDlxTKXpRI
	 FvJkXNjg2fqQSczaJUsqCm8sjuaHP1/8GmJ8h7AEuPdJHn9wvEXaWu0CYwwCy8iolW+nq
	 KMC7SqC7u7urbD8Cqez8Ij7h6KJmG7n7DpecrQ17u8VQmz9wo3SI2pye7tKmbYvgYY9C4
	 GsHdENRqGpcBoBm/1NfRtYYNB7WqeV5hlK/nvf01IagCnnkmX3zDhZZH6Lj6HMaqsBSf+
	 NCqieZsvnUHeridn9+GJHEzl8iNNB5mRgWJFlLGUTOjyqOPrMwjEn8m8/uPqznGv+kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=pEz35byw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.72
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19013072.outbound.protection.outlook.com [52.103.7.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C5E606AA22;
	Fri, 11 Dec 2026 22:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C5E606AA22
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=pEz35byw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HkoUE6ZOX6JQm+cxHA6tmcm+vmLPCnzJXoWGYNpQp7E4fK4czcNATNM4OzkUksuF/pXP8W2EPZhVf7sFRCNU+biqaAvd5rfqUUqSEcS/moDU8dOk7PuiABzNAyyP9gdcrCjFeX5kmg/c5+DRgGTo30A0xViecWhlmItRrZwPfg1pGMkQcRnq8K0IGw6uZl35vKEjIkk7mMObD/fk7VOHE7xY4EmH+YrOe05mA6RYA39Oo8gn6/k45MPwbmJ93gfJSS2bns0Dn4Wlq8RCE4FnET0Pa64YFxMF53lyZfun5QvgpXTKXfRGE+o3+9PwlOls1itq8OUV7AlJRiScNspi+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FbxpkuTHDEgt0odG33hqgn3dK8VJrKYk0xZpaINBweE=;
 b=p61uBpTE27OJxqzTEDtmOb1ClNYTv7Qu2vX/VZyBde+VWSIoPhQG03B2HqbEnl+Rrgod0vx8PRX4FStS7SApOEy/9hEbo5IB9VjjI7FD7Njbv01fO3SUf8tlNH8GYWPhewh6rq5ijfLulrlF+i/DjoeV5XE+btFAQgipxFbnm8m7ePz/eRUUVTaKEzcExT4lTf71tIpXE83cookZJQ809oesjchrYmjFKtm643+U4FzQ2PwMGGuzagFn83xSlTrw8LtOp1pgOeUBsKLNoo43v2SnKlTDlyvuFFvOm1VQLnLzsJnHmEIBd1p6qo7X4QkWvGImWESusHB+HHKqwRjyrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FbxpkuTHDEgt0odG33hqgn3dK8VJrKYk0xZpaINBweE=;
 b=pEz35bywBEXnwt3cRVOK87tcVDzIFZFwZfo3/7ObhXqeryQU1GXSIFpUtyjjTd38tEBjtClMBN+Md/7UQid/2ucBzztaaj4lBE/qu7EFKnnWqG+rrstiM0YnNovxglCNAQRZCSfeg7o06YvnUo4EehF7zY30n1ZV/MSWRZ1P1LA9mCq7c1Z5bl5VPiKOmNzDQF6d1Q6ZFsLM3Y59ab4ORE9NlWIHcKLWbR9d5bE+0uPN/dk1/RyiFbHW2hXzObZ7WhKfAhlziShBtq30HAH7BR+Bq5OrJrrvGH7tJ3OVsaAWz9py4kQmPqkdV/dORrimndjrgUCmZeYcHpmDeArW0A==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by IA1PR02MB462908.namprd02.prod.outlook.com (2603:10b6:208:5a2::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 22:50:24 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 22:50:20 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Lee Jones <lee@kernel.org>, Haiyang Zhang <haiyangz@microsoft.com>, Wei
 Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, Lorenzo Pieralisi
	<lpieralisi@kernel.org>, =?utf-8?B?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?=
	<kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob
 Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Jake Oshins
	<jakeo@microsoft.com>, Sunil Muthuswamy <sunilmut@microsoft.com>, Marc
 Zyngier <maz@kernel.org>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH 05/12] PCI: hv: Pass hwirq to hv_pci_vec_irq_free() and
 unwind parent IRQ on error
Thread-Topic: [PATCH 05/12] PCI: hv: Pass hwirq to hv_pci_vec_irq_free() and
 unwind parent IRQ on error
Thread-Index: AQJxv5tq8lNg4IHXvU7OyArA5e8SAgLKcrq1thmwE8A=
Date: Fri, 11 Dec 2026 22:50:20 +0000
Message-ID:
 <MN2PR02MB68636A0314A7103CBBA15420D4532@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261211162734.32596-1-lee@kernel.org>
 <20261211162734.32596-6-lee@kernel.org>
In-Reply-To: <20261211162734.32596-6-lee@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|IA1PR02MB462908:EE_
x-ms-office365-filtering-correlation-id: d743f19d-761d-49c7-b753-08df57d92242
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|37011999003|25010399006|41001999006|4140399003|31061999003|19110799012|8060799015|8062599012|51005399006|24021099003|13091999003|19061999003|4302099013|3412199025|440099028|102099032|10035399007|40105399003|12091999003|1141799003|11031999003|1602099012;
x-microsoft-antispam-message-info:
 =?utf-8?B?T0Y5aVdidVpWYmN6K0lWTUlQSVg3VkNRRnRwWUlDODBMVUpyL0dSdUVLV1lT?=
 =?utf-8?B?S2FuTkJweGtLbFZIWExqYzJiQWFQRGxYdHU5Q0NHVjUvN0czZHVIUHlDQmZa?=
 =?utf-8?B?K245b1hmdXhUOERPdkVnYUZOTXd5cGo1UXhVMjFHSHdROUpFa2lOSzZNNnVB?=
 =?utf-8?B?OUxUS2FFSzNQRXNrNE5saTk0K0RKWXhwMk1pZUtrVEtONkQyLytRTjBwZFhE?=
 =?utf-8?B?aU1KeDRsbWtMc1JLRTgwcW1yeVgrWEJ2elJYVnBZbWhwcW15d3pUc3h2UlVw?=
 =?utf-8?B?cFYvSHFTZ1JZaW84cTlKUDZjUEZoTmh3aWFFZi9QazFoaGpRRXVZNDRXSE92?=
 =?utf-8?B?MU41VGtucXREZEU0ZjZXNXh1aS9oaDdUeGNvcVlWSzVESzBwbnIrdTk3Rk9M?=
 =?utf-8?B?YUl1YzNtL3JHL1FpKzVKWllqN3YvNHFOWm1Xd1JHZVI3d29jbEk2YWN1bHhU?=
 =?utf-8?B?K3pZRmJ3Z1grMDdoSkYySTlzQTBEaGhXakdLMVo1UXRJNEpXOHFBN0lHeWl4?=
 =?utf-8?B?ZUsyZG5zUitnODdSamxuelpkcWZPYXk5R2svMzZxMlVPeDRUVlcrVjUrdjZz?=
 =?utf-8?B?YmNlU3p5b0FEVmNUc29IOVl4OG1TZmt5UHRIc3hpeHByQ3RqZE5xT1BTZTJH?=
 =?utf-8?B?M3JpbVJDYkV3eDVHdWgvZnRUaHB6VkcwODd6eVZRcHFXZDhxalJvYk9laTZp?=
 =?utf-8?B?cHBzcXc2VFVmbHV3SHE4dENBdmRWL3ZjQ2p6czQvaVlUaUNLQnFnZW8rNXpp?=
 =?utf-8?B?MDcxMGQwKzdud2lyOVJvSVcvNGVLaGZjMGZCcG5qM3dwUlVhdWh3VEh3NExv?=
 =?utf-8?B?Nlh2NWFYM2hjcXovSTRkbFpNcG5iVGJWaGcyK2FUUTlLR2d4RTdLeUdPZkJw?=
 =?utf-8?B?aTVHMHdjcGxqemxNNzJkTWpYWG9sSFREcGJTOGJTQTlDdmFxM1JuQ0VUUzB4?=
 =?utf-8?B?dWdtc255OVV1a2crVjlhV2J1RFBuRWF1bWt3VHZaNUwwZjYvZzhCMlAxMlhB?=
 =?utf-8?B?eWh6dGJlZUd3SnhLSTZjdm5RVERSc2NST0pxZGFOaDQ5VzJncUJmNjRCWWRC?=
 =?utf-8?B?dzQ0ZEdqNjY2YitKNGduZnFsVzZ4ZGRxNjl0aHp4d3FiWW5VWlpFUERhNmJi?=
 =?utf-8?B?bjErcDJhZ3RicENsQlpIYUtJanozQmpheDVlejRlTDJXa3djbjNYNzBXTTJt?=
 =?utf-8?B?aGttV0Y1bno0RjFMcHZkT1JYeXNwcEJKR2tIWis0V25HbUFNTWs5akF3ODI3?=
 =?utf-8?B?ZUJ5T0EvVVZsZVJxSUN3RjhhUUF2eklWMnhFR3ZWdHZ1KzFWcUphcUhHUzJX?=
 =?utf-8?B?YVAyblZlRmd6MHMrV3JYRDRqUHZVR1VLVFYxeGdKVWM3c3pJVU02Z3VFSWNm?=
 =?utf-8?B?MVdqTWsrYnZaNjVQZUc4dUNabVNCWGZpTFNIWFVGc1UyYXhuWE5IMXJnNkJa?=
 =?utf-8?B?c09Tb1dlNytlZHppM2tEMS9yeFRFZWJuYUNQRXA4VWdkdmRlSWJQbjlieXRl?=
 =?utf-8?B?RDduMmw1MURrWC9HN3dFd2ZZRUh5NUZnZWkxaElzbVRBRTh5bnhJc1RqQUZX?=
 =?utf-8?Q?tWc2dHBhfgLC5PqSQbNJfKWQAPqhWZwoLoORnROtE+/lwH?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?V05LN2NJSUhyOGdBYkhhNnBOTWtCT0t2dFRYakV2U2F6MzZPdFk1TVlKbXdj?=
 =?utf-8?B?MlllR1BMdGIrU0RxdFVzQzlyWG82WElhWjhPYzhpZjYvLzQrUXkrYlNhYk8x?=
 =?utf-8?B?RnB0eTYvSmF3UDhWOU1EVEo4SGZqTXlHSTB4OHZpWEFPMkRFalRMWUN5b3dL?=
 =?utf-8?B?SncrUHQzdG9COFRZZFkvbk9IVHpucnZtNDdOV3dSSDVhU05mOUpBVm9EREhm?=
 =?utf-8?B?cVdFSFpFWS9KL3JmSVhzbllBZVRLaXU1RnZSNVhEWGNncG5UWGgyb3J0ME1I?=
 =?utf-8?B?d095LytkRUVoVnE3VHZwTWdVeDJBbzBGVDFXdWpPVi9xc2NTUElrOS9UaVBS?=
 =?utf-8?B?NUZyL2J5Z21YamY1akhSRUVOenNhTWRvckhMNGlSdEEvL3FXNmhnTyttVmRT?=
 =?utf-8?B?REZaeWxCNEwrRWxUS2ZKOGsxb2w3NkxOWlBlVWVONjJGUVpINUc0MzQ3V3M5?=
 =?utf-8?B?TVNnRndZdy9XYVl2Q1JaUHA1cHgvQVBzbCtzb3ZJb3ZsUjltYUhRbGdIL1p6?=
 =?utf-8?B?RnVKODlzcFlrNmNodWtuK3k4dmMySXcvcmdPT3YxSzI3YWNqNElhKytES1FS?=
 =?utf-8?B?R01EQ2NlejVhY0Y4bXptRWpwVTNjMnJuTkN4S1UwYjZwMmtoNkNGVVJHZUQx?=
 =?utf-8?B?eWc4MEtXVTBYSzZjNTZmT2l5YWdYenFCR3FGcVltU0dKNVdLbUFPVXVZeDc3?=
 =?utf-8?B?OGE1REE5OGRiY216WndvcG5XTmxYR0RzMyt0OEpjV3NMUlBhOTJldFFiQXZL?=
 =?utf-8?B?R1BCYXZIOTVZb24rZVdGYVFrd0pndzNkb0JnS2sxbU9SWEppOC9icGhubjBr?=
 =?utf-8?B?ZzMzTURyekU2OElUcThkaE5TeVQ4bnJoekF5bnMvdzRWa0dNYjE0b0UyeWJE?=
 =?utf-8?B?Sld2YTJwTnRZNi9JdEIvQzQxT0huN0k3aUt2RmtYcWo3U3RmQ0hrbzZVeUs5?=
 =?utf-8?B?YTk2S3hPWHBTZmk5UEhvVVpIblJINGwycXVwMWE1THdGZWlBeDFvZDFOYlRF?=
 =?utf-8?B?SkFPcERMbkZHWUhodm5ZeE1CdVpRR2dMMXQxMXdQM3JtTFR4ait0ZkFvR2gy?=
 =?utf-8?B?N3I1eWhVMXFreVVjb2J4S2NRdERpeFZhZnZrQ2lmUXEySFJhVmZjL1F1c0Mv?=
 =?utf-8?B?Q0dEdE1Dc1hCNWNHaG1vdkFDTTZrZkNIMXFqRGI0NU9wTE8wTjVFTEN5NHMx?=
 =?utf-8?B?OE9CR3hMR0xPT3Y1Y3NIY2FmYUhma0taeXdCcmNtbzdIaEtIaDJoNzA0K01D?=
 =?utf-8?B?bzJ5c3dVYkFzRy94akJ3a2FTNXJvbGtZUktaMnVqN0xqWWl6b2NuUGVIT0s3?=
 =?utf-8?B?VFJBVFdYSFRualBPRFNOVHA3bnpBZkR1TFREUmNPSXZ4QVAyTFZPYmpzSEpH?=
 =?utf-8?B?VXVudDNwMHByU0VmMFcwSE5lemhBMHZCUHRINlRCcFFsSnVBYkNFV3RUdHJm?=
 =?utf-8?B?d2Mra2FPanFUSERqNnZXQ0pnNkNhTWtmd0VuM2UxNnV6akluVDNJWnBwK1I1?=
 =?utf-8?B?Y0lEbmx1QjhBRC8zaStYSm1BQkdsUWJ0dVJFeVIrT1pocGdMVTZXZ2lmc2ZV?=
 =?utf-8?B?QlZRcm1aSHVvNU4vclhQMzlqa1R1emNwaGl1Vit5VDFRYzRvVlhHZlNVem9u?=
 =?utf-8?B?ZGM3aDQ1eWJISVFCTno1M3Y0bVBuaE1iTFBMSEF2WUMwM3RaWEtEU0ZjbExM?=
 =?utf-8?B?VmNLcWFEVm9CTHJaRzg5MFFkSlJNL1pjVkpDM0NXUjJVdXpQNzgxa2VSOTF5?=
 =?utf-8?B?OEVRcE93b0ZsYlBBaWtXeTBWRGZrUTFqT3E2VEpxYUUwZVlGcHczdys4RHhq?=
 =?utf-8?Q?tiS9d6WCmATScdeluI11U9czP2Q3a/dsbejgE=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: d743f19d-761d-49c7-b753-08df57d92242
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:50:20.3966
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR02MB462908

RnJvbTogTGVlIEpvbmVzIDxsZWVAa2VybmVsLm9yZz4gU2VudDogRnJpZGF5LCBEZWNlbWJlciAx
MSwgMjAyNiA4OjI2IEFNDQo+IA0KPiBXaGVuIGh2X3BjaV92ZWNfaXJxX2dpY19kb21haW5fYWxs
b2MoKSBmYWlscyBvbiB0aGUgZmlyc3QgdmVjdG9yDQo+IChpID09IDApLCBpcnFfZG9tYWluX3Nl
dF9od2lycV9hbmRfY2hpcCgpIGhhcyBub3QgeWV0IHBvcHVsYXRlZA0KPiBkLT5od2lycSwgc28g
aHZfcGNpX3ZlY19pcnFfZnJlZSgpIGNvbXB1dGVzIGEgbmVnYXRpdmUgYml0bWFwIG9mZnNldA0K
PiAoMCAtIEhWX1BDSV9NU0lfU1BJX1NUQVJUKSBhbmQgd3JpdGVzIG91dCBvZiBib3VuZHMgaW4N
Cj4gYml0bWFwX3JlbGVhc2VfcmVnaW9uKCkuICBBZGRpdGlvbmFsbHksIGlmIGlycV9zZXRfdHlw
ZSgpIGZhaWxzIGluc2lkZQ0KPiBodl9wY2lfdmVjX2lycV9naWNfZG9tYWluX2FsbG9jKCksIHRo
ZSBwYXJlbnQgZG9tYWluIElSUSBhbGxvY2F0ZWQgZm9yDQo+IHRoYXQgdmVjdG9yIGlzIGxlYWtl
ZC4NCj4gDQo+IFBhc3MgaHdpcnEgZXhwbGljaXRseSB0byBodl9wY2lfdmVjX2lycV9mcmVlKCks
IHNraXANCj4gaXJxX2RvbWFpbl9mcmVlX2lycXNfcGFyZW50KCkgd2hlbiBucl9kb21faXJxcyBp
cyB6ZXJvLCBhbmQgZnJlZSB0aGUNCj4gcGFyZW50IElSUSBpZiBpcnFfc2V0X3R5cGUoKSBmYWls
cy4NCj4gDQo+IEZpeGVzOiBkOTkzMmI0NjkxNTYgKCJQQ0k6IGh2OiBBZGQgYXJtNjQgSHlwZXIt
ViB2UENJIHN1cHBvcnQiKQ0KPiBDbG9zZXM6IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9idWcvbGlu
dXgtZTdiMDAwMjEtNGI3MS00NTMxLTg2OWItZjYzNTc2NmZjYThhDQo+IENjOiBzdGFibGVAdmdl
ci5rZXJuZWwub3JnDQo+IFNpZ25lZC1vZmYtYnk6IExlZSBKb25lcyA8bGVlQGtlcm5lbC5vcmc+
DQoNClRoaXMgbG9va3MgZ29vZCBmcm9tIGEgY29kZSByZXZpZXcgc3RhbmRwb2ludC4gSSBhbHNv
IGdhdmUgaXQgYSBxdWljaw0Kc21va2UgdGVzdCBpbiBhbiBhcm02NCBWTSBpbiBBenVyZSwgd2hl
cmUgSSBkaWQgdW5iaW5kL2JpbmQgY3ljbGVzDQpvbiBhIGNvdXBsZSBvZiBOVk1lIGRpc2tzIHRv
IGV4ZXJjaXNlIHRoZSBkb21haW4gZnJlZSBwYXRoLiBObw0Kb2J2aW91cyBwcm9ibGVtcy4gSSBk
aWQgbm90IGV4ZXJjaXNlIHRoZSBwYXRoIHdoZXJlDQpodl9wY2lfdmVjX2lycV9naWNfZG9tYWlu
X2FsbG9jKCkgZmFpbHMuDQoNClRlc3RlZC1ieTogTWljaGFlbCBLZWxsZXkgPG1oa2xpbnV4QG91
dGxvb2suY29tPg0KUmV2aWV3ZWQtYnk6IE1pY2hhZWwgS2VsbGV5IDxtaGtsaW51eEBvdXRsb29r
LmNvbT4NCg0KPiAtLS0NCj4gIGRyaXZlcnMvcGNpL2NvbnRyb2xsZXIvcGNpLWh5cGVydi5jIHwg
MjMgKysrKysrKysrKysrKysrLS0tLS0tLS0NCj4gIDEgZmlsZSBjaGFuZ2VkLCAxNSBpbnNlcnRp
b25zKCspLCA4IGRlbGV0aW9ucygtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGNpL2Nv
bnRyb2xsZXIvcGNpLWh5cGVydi5jIGIvZHJpdmVycy9wY2kvY29udHJvbGxlci9wY2ktaHlwZXJ2
LmMNCj4gaW5kZXggZjZlODg1ZDk3NTMzLi44ZjAxOWU5ODFiM2IgMTAwNjQ0DQo+IC0tLSBhL2Ry
aXZlcnMvcGNpL2NvbnRyb2xsZXIvcGNpLWh5cGVydi5jDQo+ICsrKyBiL2RyaXZlcnMvcGNpL2Nv
bnRyb2xsZXIvcGNpLWh5cGVydi5jDQo+IEBAIC03NjksMTIgKzc2OSwxMyBAQCBzdGF0aWMgdW5z
aWduZWQgaW50IGh2X21zaV9nZXRfaW50X3ZlY3RvcihzdHJ1Y3QgaXJxX2RhdGENCj4gKmlycWQp
DQo+ICAgKi8NCj4gIHN0YXRpYyB2b2lkIGh2X3BjaV92ZWNfaXJxX2ZyZWUoc3RydWN0IGlycV9k
b21haW4gKmRvbWFpbiwNCj4gIAkJCQl1bnNpZ25lZCBpbnQgdmlycSwNCj4gKwkJCQlpcnFfaHdf
bnVtYmVyX3QgaHdpcnEsDQo+ICAJCQkJdW5zaWduZWQgaW50IG5yX2JtX2lycXMsDQo+ICAJCQkJ
dW5zaWduZWQgaW50IG5yX2RvbV9pcnFzKQ0KPiAgew0KPiAgCXN0cnVjdCBodl9wY2lfY2hpcF9k
YXRhICpjaGlwX2RhdGEgPSBkb21haW4tPmhvc3RfZGF0YTsNCj4gLQlzdHJ1Y3QgaXJxX2RhdGEg
KmQgPSBpcnFfZG9tYWluX2dldF9pcnFfZGF0YShkb21haW4sIHZpcnEpOw0KPiAtCWludCBmaXJz
dCA9IGQtPmh3aXJxIC0gSFZfUENJX01TSV9TUElfU1RBUlQ7DQo+ICsJaW50IGZpcnN0ID0gaHdp
cnEgLSBIVl9QQ0lfTVNJX1NQSV9TVEFSVDsNCj4gKwlzdHJ1Y3QgaXJxX2RhdGEgKmQ7DQo+ICAJ
aW50IGk7DQo+IA0KPiAgCW11dGV4X2xvY2soJmNoaXBfZGF0YS0+bWFwX2xvY2spOw0KPiBAQCAt
NzgzLDE5ICs3ODQsMjEgQEAgc3RhdGljIHZvaWQgaHZfcGNpX3ZlY19pcnFfZnJlZShzdHJ1Y3Qg
aXJxX2RvbWFpbiAqZG9tYWluLA0KPiAgCQkJICAgICAgZ2V0X2NvdW50X29yZGVyKG5yX2JtX2ly
cXMpKTsNCj4gIAltdXRleF91bmxvY2soJmNoaXBfZGF0YS0+bWFwX2xvY2spOw0KPiAgCWZvciAo
aSA9IDA7IGkgPCBucl9kb21faXJxczsgaSsrKSB7DQo+IC0JCWlmIChpKQ0KPiAtCQkJZCA9IGly
cV9kb21haW5fZ2V0X2lycV9kYXRhKGRvbWFpbiwgdmlycSArIGkpOw0KPiArCQlkID0gaXJxX2Rv
bWFpbl9nZXRfaXJxX2RhdGEoZG9tYWluLCB2aXJxICsgaSk7DQo+ICAJCWlycV9kb21haW5fcmVz
ZXRfaXJxX2RhdGEoZCk7DQo+ICAJfQ0KPiANCj4gLQlpcnFfZG9tYWluX2ZyZWVfaXJxc19wYXJl
bnQoZG9tYWluLCB2aXJxLCBucl9kb21faXJxcyk7DQo+ICsJaWYgKG5yX2RvbV9pcnFzKQ0KPiAr
CQlpcnFfZG9tYWluX2ZyZWVfaXJxc19wYXJlbnQoZG9tYWluLCB2aXJxLCBucl9kb21faXJxcyk7
DQo+ICB9DQo+IA0KPiAgc3RhdGljIHZvaWQgaHZfcGNpX3ZlY19pcnFfZG9tYWluX2ZyZWUoc3Ry
dWN0IGlycV9kb21haW4gKmRvbWFpbiwNCj4gIAkJCQkgICAgICAgdW5zaWduZWQgaW50IHZpcnEs
DQo+ICAJCQkJICAgICAgIHVuc2lnbmVkIGludCBucl9pcnFzKQ0KPiAgew0KPiAtCWh2X3BjaV92
ZWNfaXJxX2ZyZWUoZG9tYWluLCB2aXJxLCBucl9pcnFzLCBucl9pcnFzKTsNCj4gKwlzdHJ1Y3Qg
aXJxX2RhdGEgKmQgPSBpcnFfZG9tYWluX2dldF9pcnFfZGF0YShkb21haW4sIHZpcnEpOw0KPiAr
DQo+ICsJaHZfcGNpX3ZlY19pcnFfZnJlZShkb21haW4sIHZpcnEsIGQtPmh3aXJxLCBucl9pcnFz
LCBucl9pcnFzKTsNCj4gIH0NCj4gDQo+ICBzdGF0aWMgaW50IGh2X3BjaV92ZWNfYWxsb2NfZGV2
aWNlX2lycShzdHJ1Y3QgaXJxX2RvbWFpbiAqZG9tYWluLA0KPiBAQCAtODUxLDcgKzg1NCwxMSBA
QCBzdGF0aWMgaW50IGh2X3BjaV92ZWNfaXJxX2dpY19kb21haW5fYWxsb2Moc3RydWN0IGlycV9k
b21haW4NCj4gKmRvbWFpbiwNCj4gIAkgKi8NCj4gIAlkID0gaXJxX2RvbWFpbl9nZXRfaXJxX2Rh
dGEoZG9tYWluLT5wYXJlbnQsIHZpcnEpOw0KPiANCj4gLQlyZXR1cm4gZC0+Y2hpcC0+aXJxX3Nl
dF90eXBlKGQsIElSUV9UWVBFX0VER0VfUklTSU5HKTsNCj4gKwlyZXQgPSBkLT5jaGlwLT5pcnFf
c2V0X3R5cGUoZCwgSVJRX1RZUEVfRURHRV9SSVNJTkcpOw0KPiArCWlmIChyZXQpDQo+ICsJCWly
cV9kb21haW5fZnJlZV9pcnFzX3BhcmVudChkb21haW4sIHZpcnEsIDEpOw0KPiArDQo+ICsJcmV0
dXJuIHJldDsNCj4gIH0NCj4gDQo+ICBzdGF0aWMgaW50IGh2X3BjaV92ZWNfaXJxX2RvbWFpbl9h
bGxvYyhzdHJ1Y3QgaXJxX2RvbWFpbiAqZG9tYWluLA0KPiBAQCAtODcwLDcgKzg3Nyw3IEBAIHN0
YXRpYyBpbnQgaHZfcGNpX3ZlY19pcnFfZG9tYWluX2FsbG9jKHN0cnVjdCBpcnFfZG9tYWluDQo+
ICpkb21haW4sDQo+ICAJCXJldCA9IGh2X3BjaV92ZWNfaXJxX2dpY19kb21haW5fYWxsb2MoZG9t
YWluLCB2aXJxICsgaSwNCj4gIAkJCQkJCSAgICAgIGh3aXJxICsgaSk7DQo+ICAJCWlmIChyZXQp
IHsNCj4gLQkJCWh2X3BjaV92ZWNfaXJxX2ZyZWUoZG9tYWluLCB2aXJxLCBucl9pcnFzLCBpKTsN
Cj4gKwkJCWh2X3BjaV92ZWNfaXJxX2ZyZWUoZG9tYWluLCB2aXJxLCBod2lycSwgbnJfaXJxcywg
aSk7DQo+ICAJCQlyZXR1cm4gcmV0Ow0KPiAgCQl9DQo+IA0KPiAtLQ0KPiAyLjU2LjEuOTg3Lmcy
ZWMwYWI0MjYwLWdvb2cNCj4gDQoNCg==
