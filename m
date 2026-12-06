Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796599156;
	b=ayzVSdhlpDy59IwIGtiut7SpGV+yIbdotH1VUhTM9PpRBQXaiFzA2eO95K4r/6S7R5g9
	 U1FUSK8W/rNNQFnLJDUo9DH+vvJ4wX35GIv2Vs2Hlan9YTiBfAoJM4b2cfJLeHGPwICtM
	 u6GbBglVknDR4jfNuHnMO3Cc1TyWpLsR0F/SqA/ScqTnHtWCyugJf8LnSr4xvTY02zRfR
	 qxF2hrz8b7c0Y9fwvqT8W6wZbC9Qj5HRyMUYj0WnVp4KQlSuJJERrXyKoK0BF3f9lSABM
	 i2x7u6EesoceWniTZKn2Nxi9qTQ98/NnmOxaHCHMu59ECjXnYUUttnHYia9dldiXXaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599156;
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
	bh=dpbuQm+IXX3N+XphlpEa5M1tuWPDkLyy3iRcvz2riXM=;
	b=hspsenfqZrEBn5AKWkXN69jgRQCvtgSqMdAkJbZoaeWmjIFtmAmkO0o+Gcf5KfdjURor
	 HyfdnP6Z+x5DcAIhjl7Hmm+tNa0lW1VwU3IvVeYP40O79RLs5/TpIiUZ7SqYJ7/U+atwE
	 gztinlPwU93FMijRx9Ijw/9QGksgztB+nAkDjljVW8cDTXsK0+mNAzvi887GSmn+HDYxZ
	 egO8AtARm8vYOcmsYjR7/U3V/3JwoxaE5D8sWEwSzExVsuhzKsTCj+iWrQDbbYM4BKeq+
	 wNPZAuktl9zz2+H2irP/xfyHutXyLhoni3ztrrOiadOKn/iXg1DGSMCLVeGseS2aArw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dBrxAYhV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.24
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazolkn19011024.outbound.protection.outlook.com [52.103.14.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426AB606A31F;
	Sun,  6 Dec 2026 23:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 426AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dBrxAYhV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=txwSgPUzRwi2QFAyOeIGMYRF2VBoo0oqAgeCZSxKbp5S95SwEtg6mycf4ocBh6LZLfwPyEb5oeIKgq9iWerm9rzQydhwyPQszllZncowcss8TdxuqRZ+80JAnzp0FNvHL0YekBhbdSrb4is73YEkZEFk/DvIN5S4Bzm4mjnvIunIRdztbIxrn2aXC3knYkrt6UBn/JJp/ZQ0wyKBBWxH4k1cp7CuG5/tpoqZ3N7REgGHU0CCa6ShNYIIeoiEgP/Hzwm0Mack6A+Z3oPwC0ZLqnWqPWg9IyAsNwUPtJP2qSgwjrIRNqJoue0zX5tWlYGrXmXIKrMrabS2irXn7VH51g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dpbuQm+IXX3N+XphlpEa5M1tuWPDkLyy3iRcvz2riXM=;
 b=d999/JcPuCqkqsZRr/Pxtv2QHCDSBt0q865NSlFSgbS38llzu06A7FibocaWiQv8o6kTdk+1OY08GJ5Rp+P6O5T+2ZXNTpGe2vUyj14oEf7jzHBxXG5JnHBL2lQNDB0KnIm4zLJz04pRBxutGB68lL2Q0pDpGV5s1EPFbxIC/c3ZOsqHgl1vsEuke4SHIB8pfvGJN0R7CbbOfsAnsB9m8PPlGWhyi7WANSAdvJrZsBIcMjm9/rQtUv4xJ6Ki+bVaPkCDSCXoR7gGz5vYoE3/4v9j7s1E96XHuq7QbZLtgnkyj5cDo34ZGQa+6JJ1D+ZfSXNss4YfbOSfSf1TZTsx4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dpbuQm+IXX3N+XphlpEa5M1tuWPDkLyy3iRcvz2riXM=;
 b=dBrxAYhVYfd4MCUEZTKr545xFxUO1C7g3X3qWAujF9zUlJqtsG08sLjJb4Smk1yxa2KYwmOHiaAqTC49Av1XiDIE5kVRDU4fhgzfYu0tJ6uuRxtkjeyElCdmimQ8caiLyjSRbqseRu0U32OBZG3LStTEiGV8R5WSjPuXihsw0oCqnOya2ww0TQJ6b2VkNNbwLA+xmf8JfI4CrpZB3pfM/hIekXazhadSHXHpT/KhaD10Eh4fEhUd/+npbgrWLEhWWohFDpHrbYcEq0JVoI3UAWH6m1qI1ZKmZKMDpIhdiCh2vQUjNbG4yqEVUfTq5fZAP4S7c47EdNtCbzrsFB8ntg==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by CHAPR02MB11383.namprd02.prod.outlook.com (2603:10b6:610:300::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 23:19:12 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 23:19:12 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Naman Jain <namjain@linux.microsoft.com>, "haiyangz@microsoft.com"
	<haiyangz@microsoft.com>, "wei.liu@kernel.org" <wei.liu@kernel.org>,
	"decui@microsoft.com" <decui@microsoft.com>, "tglx@kernel.org"
	<tglx@kernel.org>, "mingo@redhat.com" <mingo@redhat.com>, "bp@alien8.de"
	<bp@alien8.de>, "dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"x86@kernel.org" <x86@kernel.org>, "luto@kernel.org" <luto@kernel.org>,
	"peterz@infradead.org" <peterz@infradead.org>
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
Thread-Index: AQHdgU2XJ7thVEqUBkCOCxdgCPVU5bdQrclg
Date: Sun, 6 Dec 2026 23:19:11 +0000
Message-ID:
 <MN2PR02MB68635EF5967949A3D3F4D425D4482@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261201043642.1054258-1-namjain@linux.microsoft.com>
In-Reply-To: <20261201043642.1054258-1-namjain@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|CHAPR02MB11383:EE_
x-ms-office365-filtering-correlation-id: a3130204-0b27-4eb7-e39f-08df53ef5631
x-microsoft-antispam:
 BCL:0;ARA:14566002|37011999003|24021099003|15080799012|12121999013|21061999006|8062599012|25010399006|8060799015|19110799012|4140399003|31061999003|11091999009|41001999006|51005399006|13091999003|10035399007|40105399003|1602099012|102099032|440099028|4302099013|3412199025;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?grwRJGy3yh6o+SeeFr7bRp+E2ZKJ+F57mlWSpRBjstgB7TNNR+lLNRUuv332?=
 =?us-ascii?Q?7dqzQ7hMb7U1szeMZxpcDQ4wsylCarwczx2RfzQI6UK9F0MnbnyUmsEhesSb?=
 =?us-ascii?Q?fR8TE61pupIwCScnbqei+wkYkC0QSfVO20FWQAw66hKE1ddlVVuXbYQbHp6+?=
 =?us-ascii?Q?6oTLN9jN4RaCkCSZt2q4XVEHgLbIv8OPVYcPEKDD/shyvbCtkd0IYhueSesT?=
 =?us-ascii?Q?3UpLZ2BSlvOMf8WuC9o+D7KadUV6kMZ3Itz4emUqGVFj4vwtNTJpCtoBLxrX?=
 =?us-ascii?Q?MwPVNwqBsUIMfcIGI9RAoap7WmrYaKusK7Me7MWumjUShIyVvz5xuDiEvZMB?=
 =?us-ascii?Q?E1WlEUO7jldKatCjcz7DHVJr2LcZhL0hh3VB+HBG6eRWVi3YAeU7Jcy/Us0G?=
 =?us-ascii?Q?IB8itvk6t+o497Ln2h1zOpLKr9lN1PhNToNuNTWxQ8xbMtPIhUYziip4UnK0?=
 =?us-ascii?Q?zaAQQh50rn1U4JCgxqQ6feNeVgavX6E/wK+Z9dC3J/eJwLB+Ll7bNlWo3YAJ?=
 =?us-ascii?Q?bVokCu9CbxYZGV6uVDUrUt9kfcibiYKrLHHDuxuT8iPwOFdqW3opy0fP2qrX?=
 =?us-ascii?Q?caAYni15X8rXy/J7aLQzJwouWrqfH+bf5EHoofgOtOx2O6iv6oD/WwG/oRYa?=
 =?us-ascii?Q?qW/EqtlrorkqzH+PuMY0RTPI+uguCVp7VA0BPk3TV4xty1xcTg6xGEaAm1gt?=
 =?us-ascii?Q?4p3WLXCkFA0gwxDH1j2ihjg8krjqBvbqcQ6ZHmBjBmxtBdn6guyqOrznaX5M?=
 =?us-ascii?Q?vLBVpPzhsrXB5WP9fDMUQvLlCXxhxIKr+HIXEYcGpP7o3qxsnR096Lg8WwJL?=
 =?us-ascii?Q?lW/yQwHQtrXX39B2Twgg9fnKqaAy5tntqgX2IK+Qi39LknGd+EJecoxIVJMP?=
 =?us-ascii?Q?pOEkUPLxbs+KaSnxug7vbpg6MHftfglmrhnLxwOYRj8FMVl1WIYumDjphiWD?=
 =?us-ascii?Q?tEBESMPOzVM2pJ/Lw1UL4Dg6oC3YSjR+cVlDvk14S1OqAueeatyPN38bxRRv?=
 =?us-ascii?Q?Gygrhk0MJi+UQJ3JPi52q/AP6vhL6/PFN1fQJiEjtANaPw+myJBZaINqzV2w?=
 =?us-ascii?Q?pxZTW4M8ZKYERAzmfhnKvKpa6Pe9tziLbTFgZVmUi+tkFGTmOP8IJY6L490j?=
 =?us-ascii?Q?hzjyMTGhY8rzOFfcVWB2lOfKIf5cyYbtdQal8VOzSOF6szLcgdDoVB0=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?zUrvbdlSX29RwSeEmv3diiTAjKlsX/v/bhX/JbCVL0rT/1Euw1nQWcaDJgsF?=
 =?us-ascii?Q?gcIf+mhVudCKY68yxO7PVYmSzfab2t0weh1cNszgQr+dlsLjooMi6RvuMckz?=
 =?us-ascii?Q?KebNoy610vojV3o5XJDpOzyPvjamE5jRQL/tElI6BmLgLRCFHE0rKRwjBeec?=
 =?us-ascii?Q?VR/hmJ7Tr2Ajp8GjMHMXE7hSBVPvfK/7zUO6sPMd9qVPcLRiwkZfuD5LaeIV?=
 =?us-ascii?Q?LSf72WRkQETV0E3xC2o0NikyB3yQZZmCnUvkvDzy6YkSZqBNFR6ttTBDM/1y?=
 =?us-ascii?Q?EWRl2zv4hc53rq/ouDNgG8grhYc+N0sAhx2l/WRGzF4usQlTHSFah1kEYNj6?=
 =?us-ascii?Q?vaQPbisU/Qyv0b4cwbkx2L4eZjtK79VX6YdtJZBnO8+riJDcDG3/5xnQwbzN?=
 =?us-ascii?Q?GSck1pGaWNlcyvlCN8MtqwEKopH6n6mBUBOJs65ll+70B+oA2rrvDMBLWGo2?=
 =?us-ascii?Q?Z6F65L6QRP27CvCHpV3LNZXzoE4ermELVhKMX0d1AslW082wmVncmVdbLmpc?=
 =?us-ascii?Q?yIMD4ACUwfzGNVZ08kf62Adv4m3eSyor21CazwrhQUqQOhF8UI6Awmlji5NF?=
 =?us-ascii?Q?Hu636viKiz6Snj0txpkkCxnLU8Rch+vaWiMvaJOTcD8A6QfYT0VE+GsUUDGn?=
 =?us-ascii?Q?tUj5SuaXCKuELdwbPMaeqnJ2yKDsp8oU99lzRvurgaQrsERZSVQurnSKMnHd?=
 =?us-ascii?Q?EddMbU9FhdH6u7BS9Rn3S7eWwPqnoskajfrF7cueVdd1LnydJ29sUcVRRd5y?=
 =?us-ascii?Q?JzGA20fwiftKae1gUq2IMW+5lZ6txNZod/6rw5jn9zHnjJIARoaDglmxHWbM?=
 =?us-ascii?Q?5eHt9AaS2CF4sMi7/hqCjebzBppIXMza1Hy36xUOwJMdTEEYrH8TxnzsOzwM?=
 =?us-ascii?Q?F9zY9brk3wp49BYhau5h2zqDohZK+JsOhC1Tmu9kz3Ui9OcxYN5R2AyQA2k2?=
 =?us-ascii?Q?4GClzGb2cjeEZ++klqo4jxbDk7fKauCr4ho0yqgfkQAmKqKO5XM5fjE1tBtn?=
 =?us-ascii?Q?cBWwJJ1IybN++BIRchRl/lEtW85S35ceShjETP0nBB3t4SRY7lSfmNNnKE1d?=
 =?us-ascii?Q?O+Wtelx1CHqSkUm2bzGTDgaHzYbj9zUFP6HgJbHUfM41fe8IRdtG81/WpT0V?=
 =?us-ascii?Q?ffG07k1M2idpzZ7sFmNgUcbXrd4V0qqc7caQIA9guXJKqO3IaLLnmZhzKZjM?=
 =?us-ascii?Q?CPI/522CSrZPKaM7T9FkwhtsJiN2EuBBt7mZ67kG5BG0uuf5EnA5Mnk+RRRt?=
 =?us-ascii?Q?P/hraZaMbrMJET+DrR8/9ZqyAC7WE0WBwoOo0Z839Q+b8EqOdj3ibPX54w/w?=
 =?us-ascii?Q?AGv+f9Mlxc5537OQ/8QWp9xYv3IRPJg3qY1Cf6qLn2yRj/Bs9xUJAMSiWcrN?=
 =?us-ascii?Q?dzBXCJg=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: a3130204-0b27-4eb7-e39f-08df53ef5631
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Dec 2026 23:19:11.8006
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR02MB11383

From: Naman Jain <namjain@linux.microsoft.com> Sent: Monday, November 30, 2=
026 8:37 PM
>=20
> Lazy mm_cpumask maintenance leaves a CPU's bit set after it switches to
> another address space. Linux removes stale bits by running
> flush_tlb_func() on the target CPUs. A Hyper-V TLB flush hypercall
> invalidates translations but does not run this function. Stale bits can
> therefore remain and cause unnecessary remote invalidations.
>=20
> hyperv_flush_tlb_multi() can also select HV_FLUSH_ALL_PROCESSORS from a
> mask containing stale bits before reaching its per-CPU lazy-TLB checks.
>=20
> The regression was found in SuperBench's eight-GPU PyTorch LSTM training
> on Azure MI300X VMs when comparing Linux 6.8 and 7.0. Recreating
> DataLoader workers each epoch caused host-to-GPU copy stalls and
> timeouts. Bisection identified commit 209954cbc7d0 ("x86/mm/tlb: Update
> mm_cpumask lazily") as the cause of the regression.
>=20
> Patches 1-3 prepare for target filtering in patch 4 while patch 5 adds
> immediate cleanup.
>=20
> Patch 1 falls back to native flushing if VP-set conversion returns zero.
> This can happen when the maximum VP index is at least 4096. The check is
> defensive; the issue has not been seen in practice.
>=20
> Patch 2 lets the Hyper-V PV TLB flush functions call should_flush_tlb().
> Its argument is const because the function only reads the request.
> A wrapper keeps the void * argument required by on_each_cpu_cond_mask().
>=20
> Patch 3 uses native flushing when mask trimming is requested or a global
> ASID transition is in progress. This lets flush_tlb_func() run on the
> target CPUs to clear stale mask bits or switch to the global ASID.

In current upstream code, the Hyper-V PV "flush multi" path does not
do any switching to a global ASID. The hypervisor could do the TLB
flush on behalf of the guest with the local ASID still in place. But the
handling of local->global ASID transitions in flush_tlb_func() is
opportunistic for performance reasons, not a correctness issue,
right? Just wanted to confirm that the current Hyper-V code not
doing the global ASID transition is OK (i.e., it's not a bug).

>=20
> Patch 4 uses should_flush_tlb() to decide which CPUs to include in a
> Hyper-V flush before choosing the hypercall format or the all-processors
> flag. When freeing page tables, it keeps the full mask to include CPUs
> in lazy TLB mode. Stale bits can still cause all-processor flushes in
> that case.
>=20
> Patch 5 requests native cleanup if filtering leaves no remote CPU that
> needs a flush. Removing stale mm_cpumask() bits lets later flushes take
> the local-only path when possible. Lazy CPUs are still skipped, so some
> bits may remain.

I don't understand what you are getting at with this last sentence.

I've had a chance to think about whether there's any better approach
to removing stale mm_cpumask bits, and unfortunately don't have any
better suggestions. But see below.

>=20
> The earlier mask-weight > mm_users experiment on a 32-vCPU Hyper-V VM
> found that lazy bits could keep the comparison true across 10,000 flush
> requests. With three remote readers, mm_users was 4 and mask weights
> were 26-32. Each reader received 10,000 native callbacks; the
> corresponding run using cleanup only when no remote target remained used
> hypercalls.
> A doubled threshold and a rate-limited policy have not been tested.
>=20

Maybe preface the next paragraph as "With this patch set, on a 32-vCPU ....=
"
As written, you jump from the previous paragraph about an earlier
experiment to the results for this patch set without any text to
indicate the transition.

> On a 32-vCPU Hyper-V VM, after a single-threaded process visited all
> CPUs and returned to one CPU, the reproducer's median time per iteration
> (two mprotect() calls and a write) dropped from 17.235 us to 1.622 us
> with the fix. On the reporter's 96-vCPU VM, the application hit the
> 600-second timeout without the fix and completed in 424 and 436 seconds
> with it.

What's the difference in the 424 and 436 seconds results? I'm guessing
these are two different cases, but it's not clear what those cases are.

An alternate approach to solving the problem would be to go ahead
and clear the CPU in mm_cpumask in switch_mm_irqs_off()
when a PV flush_tlb_multi function is set. In other words, put
the behavior back like it was before commit 209954cbc7d0 with
the assumption that for the PV flush case, the contention on
mm_cpumask is the lesser evil. Is it possible to get comparative
results on the reporter's 96-vCPU VM for this case to see if what
I'm suggesting is valid?

Note that Xen also has a PV flush_tlb_multi function that calls
the Xen hypervisor and doesn't do flush_tlb_func(). So Xen
guests would presumably have the same perf issue. My
suggestion would solve the problem for Xen as well.

>=20
> Changes since v2:
> https://lore.kernel.org/all/20261117091507.2088642-1-
> namjain@linux.microsoft.com/
> * Replace vague descriptions with function names in commit messages and
>   comments (Dave, Michael).
> * Describe the VP-set limit as theoretical and remove the confusing
>   explanation about filtering an all-present mask (Michael).
> * Use the agreed wording about successfully taking the Hyper-V hypercall
>   path, and the accepted patch 3 commit message (Michael).

The commit and code comment wording looks a lot better. I could still
quibble with some areas as too much about the "what" instead of the
"why", but it's within acceptable range from my standpoint. The "why"
emphasis is really for some future reader who wonders "What were
they thinking in making this change?"

Michael

> * Make the cleanup comment conditional and name mm_cpumask() explicitly
>   in its commit message (Michael).
> * Clarify that page-table-freeing flushes can still target stale members
>   (Sahil).
>=20
> Changes since v1:
> https://lore.kernel.org/all/20261029064234.362385-1-
> namjain@linux.microsoft.com/
> * Split the change into five patches with separate explanations (Dave).
> * Add the workload and regression context (Michael).
> * Explain ASID handling and filtering exceptions separately (Dave).
> * Test the mm_users heuristic and keep immediate cleanup separate for
>   policy review (Dave).
>=20
> Naman Jain (5):
>   x86/hyperv: Reject unrepresentable TLB flush VP sets
>   x86/tlb: Make should_flush_tlb() available to Hyper-V
>   x86/hyperv: Use native flushes for mask trimming and ASID transitions
>   x86/hyperv: Filter TLB targets before building hypercalls
>   x86/hyperv: Request mask cleanup when no remote target remains
>=20
>  arch/x86/hyperv/mmu.c           | 71 +++++++++++++++++++++++----------
>  arch/x86/include/asm/tlbflush.h |  1 +
>  arch/x86/mm/tlb.c               | 17 ++++++--
>  3 files changed, 64 insertions(+), 25 deletions(-)
>=20
>=20
> base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
> --
> 2.43.0
>=20

