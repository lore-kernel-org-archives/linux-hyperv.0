Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796867946;
	b=yNMWIc1GaZnyim9FC2Z3iJMH0OIG6UHAMGT7kDatgbrdP3P8hUUYqPXcVznGayr19E27
	 p3+fs3/F+kJihbtBhSgJc+aJwQNYRrh6LVl1sOqbp/m6GvGYyPc7d2Y56MB9chx611cuV
	 ml4YDmmTUjSFOL3fsNlK2kmaw4Br59OIhleWxFTsXKlRxaLcvQvuCNLEvceJJXJcWi07s
	 b9LcmigqkTZnxq2v/d1O9o+pnADzQxX47jG1GgqZdUibnJuv5HL6Jcp7Nrqu9JUqUMjRz
	 3RklekMf0wi/mitkdDyo1J34gQwnaYqugpGCMRJFIkhSSq9Yw/+xWsJ3fNahE85y6Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867946;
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
	bh=2P0AxV+FmZlgji8Ytf7PpVe6yuHoIdky9kPiWlzJM8s=;
	b=sSM71RwBJlHTrjtDNZv9ZOPLk/nN7iNy/DHbyjrGugvM2OyxAmLDnrOAp04lREIrztrL
	 s5MaBeSOLpHO4At5PBErPH1vT79xMdhNYSm/WYcC4rZf7Y5ySMshdlwwXLq7pWs1VkEe+
	 hm6ajS49uN3FUFvKAEGfnvtqLji7qicn4obdutypRBOi7husxS+w3SPbcXmNJKkfnSrZi
	 t19E1NeLvSrpzY6CwbA3UxkjaupMRcEQHUMONgSKalUehqT7pOsmG/PcpK85yDtVzEV/O
	 kfgGETZArIWdkIYe8hE7s6rkt86aKVqEHVVOLSej9bWDEmR04R6p25V5fPTD5gNy3AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=H+3lbSYA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.22
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19010022.outbound.protection.outlook.com [52.103.23.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB27606A323;
	Thu, 10 Dec 2026 01:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB27606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=H+3lbSYA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CICPbh2GKu9hfc+VotUfxvB85gGSri8XEtyMjB3TuNJaOZHTR5qdcC2OE+6+vfwHb96RExuDAV1xe38s9pyx8THVVE2pqNgmU3gmpFo0khckPVwTdP1LPCI+sLPyCzieRFV/xP7MK9f8mk43+AVreOFqRt+24RnyEcGN/rKM3k0D7sMFteJM4hKxE3UQFsA1CO3HcLbjbFGeFmdNSOBOrhcqNpJrhSEwDaODQvrd8KWQ0l+Hh483biXPAp+r71zzkLmVh+jQ4Udyv5kopheJI0JfSBdJOYz7Xd1NwMY7b/uDZuLPzgjzfAw8v9JkZOs+zjhv1MOLXFYR3+yZcRvekg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2P0AxV+FmZlgji8Ytf7PpVe6yuHoIdky9kPiWlzJM8s=;
 b=UoCZ9N9Z2akh9cnnVdH/c1EpDLGud+bfIIqljc1hzcATdFcTE6Ulia051avtPn4ssvsQcW9KPFcLIst0h26JYlAP3RvutqZkVpwPHZvOcFUyJsLjrklrPxBjKap3GZgQtkIke9pXT3MD+SPOEDoPKgTISdZXY7q4LftiZP8gys4AyMnoxlhbPhyYH0XghGVKOl9d+VTvlIUzueETG6C0N+XU6hLW2yYhS4HpaaVGvymAxl859/t9tsuS4aLMpl9Z+OrMMQR93rJM2NAzJ/EWdanPfgNh89x6k4KYugGy7cINRYOov0F1LZJz3eTPQQyKjxwZVUk8F+0wnHMnXGb3iQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2P0AxV+FmZlgji8Ytf7PpVe6yuHoIdky9kPiWlzJM8s=;
 b=H+3lbSYAJRhrEX+O1m1kx58/ccTSiz9xwNsFUe9udjHWSkdFsoqAD8l36dLYCmrtyVoukNbXRo6tI63el+YvizHdlO9Btw8kM+JH2ezWToaZak0eipAxqC+pM+8YdopEmmFiIg5ol6wHpKILmW/zjq1R/6qeMbg1+m2jqeBBeFazfufWwGDVwhiixgMmOII1vmjb4MRz6gkCSlNQbgdLSqbpeURwkB08uWaTN/uA+2RH9NbXQIJc7fkW/3Zg2FRtUkKgZXez/L+XcRrvlI1nqmSDTcYSR9rvdGyBYKTa43JX3SmgqQ8aovXJ/hT6pWKfl81Z8LkyMIYUUNQcHfffWw==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by PH0PR02MB11653.namprd02.prod.outlook.com (2603:10b6:510:3bb::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 01:59:03 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 01:59:03 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Mukesh R <mrathor@linux.microsoft.com>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
CC: "haiyangz@microsoft.com" <haiyangz@microsoft.com>, "wei.liu@kernel.org"
	<wei.liu@kernel.org>, "decui@microsoft.com" <decui@microsoft.com>,
	"kameroncarr@linux.microsoft.com" <kameroncarr@linux.microsoft.com>
Subject: RE: [PATCH 3/3] x86/hyperv: Handle hypercall timeouts on hw
 confidential VMs
Thread-Topic: [PATCH 3/3] x86/hyperv: Handle hypercall timeouts on hw
 confidential VMs
Thread-Index: AQHdg5tnglWfK/+hBEeLioYn1Rg/L7dVjNew
Date: Thu, 10 Dec 2026 01:59:03 +0000
Message-ID:
 <MN2PR02MB6863FF662BD4BD71FFE9A25BD4542@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261204025836.3855312-1-mrathor@linux.microsoft.com>
 <20261204025836.3855312-4-mrathor@linux.microsoft.com>
In-Reply-To: <20261204025836.3855312-4-mrathor@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|PH0PR02MB11653:EE_
x-ms-office365-filtering-correlation-id: ac2b008e-358c-48bd-6b1f-08df56612ab5
x-ms-exchange-slblob-mailprops:
 02NmSoc12Dcj/mAxI/NGvzdUkjNASRo/Hx4GG/vCN3C+hS+k8vyR+yiqK38lP9scciy3aGV62QVijYIQFQYZzdTGsaTJTKgL4INQcemUR20qkZT+x8qyp8+s/Jugy2LpCDQOIBy5n/ixFIGP+c/Rrgz3ngqgKtJmblIaACCHihWCQuQY/7d4yPYZsETXN+S57byFB7yAKkbYDfEysSE+dXqFCiR5iR3tpf2Lh0Us4I2b1sS9c+P2v2xR8q1BbSTFHaiy9qWennwJ/kf9vMD9VdpogE3wbi4jSEcNTZk7h6nB4T0BUfgN1fbjtCsS9KN2K0yAzyHIKxnzfEJ+hqaP+5yhM0sVf2VtYpj1SofbcOFGGtxUuuKP2o8TwYyq1x1O0DJ0c1tYPK+ZjjEpKS3ZWx1gWVq6JXW/094ilv2djs7AjQnptKt8m+h31EWlx/3BiMgbc8wi8KaSB60nUc1epYnhbxmQbhFsujDsuYN0LkPe8Vxu/bfhjPBZjZU2/jcot8kFMAhit4cc/4RdbY6HUBD/nMcPmw9Izsl0j+kayKqaOU+Im+nExx4jq7nmetrdBIsfxn2sB5Bb+SE4YRwE0jGwYTbZAMO+UManIsJERJt0cS9E++JBzmwLLGMOQq53o6Iu3GO+T3snkiKfCx9SBD2b+huNobSGJybfv7fGhMDSJeSGuBbmX3OXc4ZhKqk+zlCdvebO22jRfFY8j2kGEcJtQnYevS6Wb1BkPQzcw32kDsxK1fmgZcyyt1RLVUOE
x-microsoft-antispam:
 BCL:0;ARA:14566002|25010399006|51005399006|31061999003|19110799012|8060799015|24021099003|13091999003|8062599012|15080799012|37011999003|41001999006|40105399003|440099028|3412199025|102099032;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?GKCCeIzpZRFjL21Fk1MWxYLIO8qdlPv9BCw3nEw2B23WZiackNuxqPze0IIH?=
 =?us-ascii?Q?NHK1jfHaFSo5zdBesgNK9QRAeftPz5cBPeLAvQsaBT7GPohnrLVSGtBx2TQZ?=
 =?us-ascii?Q?lTx75ICf708QV3lPzfUl1IOP5ciIlPNp75RURpJ4mNyrOvk6D5WJe0+gMi+y?=
 =?us-ascii?Q?yn+gsaSz5Y5bOp7dvLV+OW8RNM4f/AP/GjPvVTFZa7qWqpHBgMKRv+r+D11J?=
 =?us-ascii?Q?P3S+ki2fxoVgfBuMxhTfA0qlEzwqjIpwbtrVa+3Vz80bxpXtfFPbyqvdS3gw?=
 =?us-ascii?Q?Bqva7DKkwpgTBSrzc6volj7qybSsr5SGDBUBQU7/x4FahlrLJBv1rMX2c4L6?=
 =?us-ascii?Q?qJTEKXCx6ONI7ht9ej09yyNUB7JxIH7qF8JbOJEXVJqM5KhcVU7uccc8Daen?=
 =?us-ascii?Q?KyAodRgFkISTfmorNSH192yAlqAy+h91V+ZjyTk7i3zR8yQza72fmenOaq3/?=
 =?us-ascii?Q?OVIsO9g0Xjie2A5rKkzc2L8351SJLEoxzciELliceqCzKbcMoZed4MMkS9hS?=
 =?us-ascii?Q?SXhTiZ0VMITdz0GK5IUy7K7oG3K9mQ/am2U/ysF77QH0BY0GMGEH21VPLG8p?=
 =?us-ascii?Q?6lsOJMXdFXtvS3sl8D6jMYaM1gdJDAKZsUhZ8EbFBpdduBSIPvavznVdUtCg?=
 =?us-ascii?Q?SKwGUg9+9yMDwmJmKdmFoZfsyYukTewLRy+HaDPNw/g6uGNfrTriK7yyepa2?=
 =?us-ascii?Q?KniceRsMp+NGOVTv2fwFouMLUVq6MJqsh381lSmJol3qdvMrdHr43an5sVum?=
 =?us-ascii?Q?4SeYO3Z2XnQoKaGNYyi/aYYtZyIVSrNd1jWn3EZdFtJAU0i5Dy7DdmrGPsZ+?=
 =?us-ascii?Q?YSyQvSC7lSD6HneaIaBDnig6L27Kd7OdF3BWVgnYUpyKvK32ofrk36zBgX5e?=
 =?us-ascii?Q?poKuPX0LAtamYBmdHPIrG8ma4T5aSNMerdyPKTeD59mmP4hik4hRxissvQnp?=
 =?us-ascii?Q?b3fuOcoH371TsWeFeaYY3L0aI25YPrddNofT93g9U6xqIsKflOKMnaku6NKN?=
 =?us-ascii?Q?ExXatMLItC7pxp06y0fEzN4FnSmJnkCAa192PDxCIs1TIck=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?B5i8oXEWVERVhWgAHcQ/800NkuCpHmy8otHuaa0uqcB/HW+siMuFwDYX0YWQ?=
 =?us-ascii?Q?7dUjCGpw7nYjtb1y4S87ZSMklT0im4cuTdsGYhoq+ryRgBHcOV2TCDYFPH48?=
 =?us-ascii?Q?JtWtduqnsexeQmGD3zREdQTi2vjK/F0EvXD9mTUoDzCLMT4CyXktnYHMLKZn?=
 =?us-ascii?Q?BO2k0o4F3Oto4OId+/IWsv/BH7ZiHGiCPsNszg7DQJdKzu+giYxiDx4xdsZQ?=
 =?us-ascii?Q?LGgnDPjf9mPslIdvOUjQoeIZgThzFx5JppkhNc0VMaLtSo49f3iQ0BdVZaqt?=
 =?us-ascii?Q?+57lPRhRdCGyUxrDl/sqLlwqsu6UUK6UMQIsG/JoeyzoCxC8JjG6n0IvJZ8G?=
 =?us-ascii?Q?jVtlXRgj+A+SLrJxJ+HPNLeV/Mpmy5hAueTKSs1//IfDvj8LH3FEiFXj2q/T?=
 =?us-ascii?Q?FOAa9XUSLzlJT0iK3a6AC2gXS036rIXm3THx4Y3OSNqrPpDVBarfa9iZ035C?=
 =?us-ascii?Q?P+U2adEzYocjzkfEgcpwtbLgqjHFd0XWxaxEcdFAyS3YCopsrRlOStFRX23F?=
 =?us-ascii?Q?eiMJFWq3ZxINAEt9C8v959fy7YtCv2SibyTnoED5RDRAzgyVSCt5V4RhkwCB?=
 =?us-ascii?Q?sIuQaJhSGoA0AJotGS+aZmdKUYgqOsSVKd9WhT9N9ZDj2zdz7pg7IUszverv?=
 =?us-ascii?Q?Bcnbzbbdkd+MLrCjN5SnIDovKkN5OGaXfrQu4Hr/3xTzRpwvdBYN8RG5lPry?=
 =?us-ascii?Q?ZLGDYfXjw4JZqlF4mPlvfu7w4q/8Jxk7z1Tvd/qQR7/6GmBfGD5daWOLe7YL?=
 =?us-ascii?Q?e5A50CfmU4Eh3dWAecvIScyNxmK+8qZ4gw5RyEwTpBM53exRVIGD+5FP/onh?=
 =?us-ascii?Q?+pLDV5p2mH6WlOO9nKxT+0KizOnLwDsCsykffM0lq7Cbpriyb4mYvsLaET8F?=
 =?us-ascii?Q?MUq2lpMxudmp86Zya1fD/KqquimWKM0spQ8m519FqYEWSuOlk6iQFs5HPNxj?=
 =?us-ascii?Q?mbc9Rubl/JORUrJgFF2Da5tIqofzOZ1NxTICpEJKc8CRRpO7sAGeRD4bFpV/?=
 =?us-ascii?Q?2+fDt0qucUYNfDjW2eurUC2btZhhR1Tp5EC66dHTCSl7ju6J5m5knRr3vr4G?=
 =?us-ascii?Q?LJQ2RfMwNCRyV0HqTcvf5puIbYYfasDERxCMa6XUbO51D9j1RjK86uJeQhx8?=
 =?us-ascii?Q?QsXJv1cKX6fbi2BBZbQu4Xr1hcu1QXAmGaYgRn/kAeqxgUuJSQhtBRCWg+ct?=
 =?us-ascii?Q?S9xqpFo1k5K7ULJfbW99blow1oFNGtQ/4LctLFBvFsVo5XJK8rU/kXN6ZVgw?=
 =?us-ascii?Q?V/yAOLaqBi2kqEL6/WrQgluEIqc9TKs9aEgTJygmN8dAUQ+ti44FlCLGepbV?=
 =?us-ascii?Q?mu65RNnYOmeMA0FbyOIKZ9WxJhX/9KdJkva9Td4feTI6NxycvvSf9zMVa++x?=
 =?us-ascii?Q?vJ+rcrg=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: ac2b008e-358c-48bd-6b1f-08df56612ab5
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 01:59:03.7761
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR02MB11653

From: Mukesh R <mrathor@linux.microsoft.com> Sent: Thursday, December 3, 20=
26 6:59 PM
>=20
> On Hyperv when running on hw enabled confidential computing like TDX/SNP,
> any hypercall can return with a timeout. In that case the hypercall must
> be re-issued. If it is a repeat hypercall, then the caller is expected
> to adjust the repeat start index in the input control parameter. Note,
> this does not apply when running with paravisors. A paravisor will never
> return with timeouts.
>=20
> Easiest is to modify the bottom most leaf function to handle the
> timeouts with special handling for repeat hypercalls.

The code in this patch looks good to me. I made one optional suggestion
down in the code.

Our earlier discussion about handling timeouts included a discussion
of removing the looping behavior in hv_do_rep_hypercall(). If that
loop stays, the added looping below means there's looping at two levels.
I had sort of expected that this patch set would include an additional
patch to do what we concluded about hv_do_rep_hypercall(). What
are your plans in that regard?

Separately, it seems like this is actually a bug fix, as heretofore
hypercall timeouts on SNP and TDX with no paravisor have been
incorrectly treated as errors. What do you think about a Fixes:
tag for backporting? I don't know if that ever actually happens
in the real world.

Lastly, linux-next has the function hv_do_rsi_hypercall() for
ARM64 CCA. hv_do_rsi_hypercall() presumably needs the same
looping behavior that you've added below for SNP and TDX.

Michael

>=20
> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
> ---
>  arch/x86/hyperv/ivm.c          | 52 +++++++++++++++++++++++++++-------
>  include/asm-generic/mshyperv.h | 12 ++++++++
>  2 files changed, 53 insertions(+), 11 deletions(-)
>=20
> diff --git a/arch/x86/hyperv/ivm.c b/arch/x86/hyperv/ivm.c
> index 87857b2b2fdb..0cbfaf53d28c 100644
> --- a/arch/x86/hyperv/ivm.c
> +++ b/arch/x86/hyperv/ivm.c
> @@ -365,7 +365,7 @@ int hv_snp_boot_ap(u32 apic_id, unsigned long start_i=
p, unsigned int cpu)
>  	do {
>  		ret =3D hv_do_hypercall(HVCALL_START_VP,
>  				      start_vp_input, NULL);
> -	} while (hv_result(ret) =3D=3D HV_STATUS_TIMEOUT && retry--);
> +	} while (hv_result_timeout(ret) && retry--);
>=20
>  	local_irq_restore(flags);
>=20
> @@ -389,12 +389,26 @@ int hv_snp_boot_ap(u32 apic_id, unsigned long start=
_ip, unsigned int cpu)
>  u64 hv_snp_hypercall(u64 control, u64 param1, u64 param2)
>  {
>  	u64 hv_status;
> +	bool rep_hcall =3D !!hv_repcount(control);
>=20
> -	register u64 __r8 asm("r8") =3D param2;
> -	asm volatile("vmmcall"
> -		     : "=3Da" (hv_status),
> -		       "+c" (control), "+d" (param1), "+r" (__r8)
> -		     : : "cc", "memory", "r9", "r10", "r11");
> +	for (;;) {
> +		register u64 __r8 asm("r8") =3D param2;
> +		asm volatile("vmmcall"
> +			     : "=3Da" (hv_status),
> +			       "+c" (control), "+d" (param1), "+r" (__r8)
> +			     : : "cc", "memory", "r9", "r10", "r11");
> +
> +		if (!hv_result_timeout(hv_status))
> +			break;
> +
> +		if (rep_hcall) {

You *could* always update the rep start mask, even
for non-rep hypercalls. For non-rep hypercalls, the reps
completed value will always be zero, and putting a zero
in the rep start mask is fine. Timeouts on non-rep hypercalls
should be very rare, so updating the rep start mask when it
isn't strictly necessary won't add any noticeable overhead
and makes the code marginally simpler.

Michael

> +			u16 rep_comp =3D hv_repcomp(hv_status);
> +
> +			control &=3D ~HV_HYPERCALL_REP_START_MASK;
> +			control |=3D
> +				(u64)rep_comp << HV_HYPERCALL_REP_START_OFFSET;
> +		}
> +	}
>=20
>  	return hv_status;
>  }
> @@ -438,15 +452,31 @@ static void hv_tdx_msr_read(u64 msr, u64 *val)
>=20
>  u64 hv_tdx_hypercall(u64 control, u64 param1, u64 param2)
>  {
> +	u64 hv_status;
> +	bool rep_hcall =3D !!hv_repcount(control);
>  	struct tdx_module_args args =3D { };
>=20
> -	args.r10 =3D control;
> -	args.rdx =3D param1;
> -	args.r8  =3D param2;
> +	for (;;) {
> +		args.r10 =3D control;
> +		args.rdx =3D param1;
> +		args.r8  =3D param2;
>=20
> -	(void)__tdx_hypercall(&args);
> +		(void)__tdx_hypercall(&args);
> +		hv_status =3D args.r11;
>=20
> -	return args.r11;
> +		if (!hv_result_timeout(hv_status))
> +			break;
> +
> +		if (rep_hcall) {
> +			u16 rep_comp =3D hv_repcomp(hv_status);
> +
> +			control &=3D ~HV_HYPERCALL_REP_START_MASK;
> +			control |=3D
> +				(u64)rep_comp << HV_HYPERCALL_REP_START_OFFSET;
> +		}
> +	}
> +
> +	return hv_status;
>  }
>=20
>  #else
> diff --git a/include/asm-generic/mshyperv.h b/include/asm-generic/mshyper=
v.h
> index 9d4b4d1cdac3..c59d8464ea77 100644
> --- a/include/asm-generic/mshyperv.h
> +++ b/include/asm-generic/mshyperv.h
> @@ -122,6 +122,11 @@ static inline bool hv_result_success(u64 status)
>  	return hv_result(status) =3D=3D HV_STATUS_SUCCESS;
>  }
>=20
> +static inline bool hv_result_timeout(u64 status)
> +{
> +	return hv_result(status) =3D=3D HV_STATUS_TIMEOUT;
> +}
> +
>  static inline unsigned int hv_repcomp(u64 status)
>  {
>  	/* Bits [43:32] of status have 'Reps completed' data. */
> @@ -129,6 +134,13 @@ static inline unsigned int hv_repcomp(u64 status)
>  			 HV_HYPERCALL_REP_COMP_OFFSET;
>  }
>=20
> +static inline unsigned int hv_repcount(u64 control)
> +{
> +	/* Bits [43:32] of input control have 'Reps count' data. */
> +	return (control & HV_HYPERCALL_REP_COUNT_MASK) >>
> +					HV_HYPERCALL_REP_COUNT_OFFSET;
> +}
> +
>  /*
>   * Rep hypercalls. Callers of this functions are supposed to ensure that
>   * rep_count, varhead_size, and rep_start comply with Hyper-V hypercall
> --
> 2.51.2.vfs.0.1
>=20

