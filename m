Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796572450;
	b=sXyo3vvPk364b30pz2B+1U6NHcQuOv2+9YgxKguyUO18Vri1UV7h4+Gqqu8JoEDeRXL6
	 WdzqQ1wBixd4wlrtMY3h0i8VdkU3PvUAAd4+MKNoW1qfk8QxINWv1zht5Oql9fG0xCj+B
	 S5f6rLPIaJ3aWcgd+3Wo++rignUwdBn2Y9tif5R8tq9EXF0xcltJihGzwCB0HCtYL6xJO
	 6rvXjpdt/TvFaxudjKpNenp6TnZKNsI/G6QDcrraWdnqe4d0lhs2wCFcxAC1mwJCR55t6
	 OWNL+/lMS2I9SkAShQ7mmlkBd7U0V+dW6K082olbH/BGVs/z/UQ7B8uzyAzTsMR4A3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572450;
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
	bh=J1msQweZX4ISspzKZ7Nf0a/in7xtHBa3Yn55I9Cv6Q0=;
	b=kI/Ck5IVTj9yzlKBmbKAAUhC1/u0JWbb5W9YaVVW7EbQkdwcX7uwrDYBMPaoSHHDxGED
	 nq0tOONlYMYrQn93cHlSWoBqMSbvJ1oRQ2VRH3YC3di40tbJ/666ZPy/weUH0f0KBW+Ph
	 vQW/1vshBKcoDI1qot49dY73Mb1jNIaqjWqStTSUr2al1eQIFdOVG0RlbNfElPW2q6GK/
	 kpQpVovH94Nk8p3lyfeRq9L7hMF6sbIL+uFPBNxoKDv5DzCdKTwdUu/z37Vj31uPI7iVe
	 vvFg2KNQbJ/0tfEU27u+B1/p5+wR8u7ELFwLyS7x1pgYp/gbxIZeqDVrKA9mySVqgTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="tDm/QPCM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.84
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazolkn19012084.outbound.protection.outlook.com [52.103.20.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04689606A31F;
	Sun,  6 Dec 2026 15:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04689606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=tDm/QPCM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n1QUMor2yjCprfQJfWCDwFXSbn4Ae2KwnC7/Nn15kR/hLeXPbyaDcxInJxpny7iZlgFiUXGFo1ExG1z3cBDcfv3gjo7K5O2WgO42TV693R7U14P5k1SurPYtMM7h3l4Sm3oWR3MaM3HhqSFIVJm7ZFzrTFqEn+TI5CySbo9HgZU/EwVXfiaJT8qDmZSHVzXO++K39mecQ9rbeHW54kxeSQXMwkC0r/TcA6cWVuc53k4Pfy60Kpg9nCCta6ZVN0GLmIaLsguM2VeI4ffLMujEnhDnd4vCtkk7v6EFNU0BXAzTqFDZmdmYYe5bP39/TRkIbcqbhHfASE4YkkmussEbWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J1msQweZX4ISspzKZ7Nf0a/in7xtHBa3Yn55I9Cv6Q0=;
 b=o3nbrjF6HSN4BWhKmjuS++FgNR17N3BEhdsMPk1/BtyTvG9mcnreoQG8cu0K85Nuuzc72wTFrIPacY8SbG3FGUxH/0BXAQFXn8HFz7Tr7PxYHN3hPlceQJboCFVJLAYAH2oey66wLwWW4gaUcldLJVIWJtk9mlVGrGIGYjRQ48KjQopkzo15nwiSloLj7ZKcQ47LUQeDUNfFcmRoO901CLkP5k7a5FY3+TWIGM9iuYjAURD3d06075ib0q41j3LBeKVEUPAzhtOaCyKMLou8rFtYdw4Lcd174yAJJRRPSQbQ9DMqPflJ4Uh4+sdUxNvWYr2pNrhF3xceubpz3KVSKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J1msQweZX4ISspzKZ7Nf0a/in7xtHBa3Yn55I9Cv6Q0=;
 b=tDm/QPCMUFvvxRSW7GCOmyN2hRcgOJuNK7i7ohTfCeTT0D/jfUairjvIzj83+K6fzY41gDiD9GV1j1KNdUnm17t4QXkSYrCPzliV8B29ltXuhCdY458RUp0ZWg7O6uj+uJmHiuU8WMT86p5hIrCpSnezl+APVRSKtCO7G0F95XnJ6u6WOxuavVrEwisruvqBHNttuHvK82uu1LmGM/rd9ai8NAsEOJfUHlJZvZM31lG6Rw2txseyXt6rDB7N/u/Ri9mfwPY0M8LBhK9aC6JYM9cW5wrkH0e2cn66/g/+nQS6xZ6mXWyG75isAvtidHyUWNccBR7xApEB2R/l4ZnJjA==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by MWHPR02MB10426.namprd02.prod.outlook.com (2603:10b6:303:285::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 15:54:07 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 15:54:06 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, "haiyangz@microsoft.com"
	<haiyangz@microsoft.com>
CC: "wei.liu@kernel.org" <wei.liu@kernel.org>, "decui@microsoft.com"
	<decui@microsoft.com>, "lpieralisi@kernel.org" <lpieralisi@kernel.org>,
	"kwilczynski@kernel.org" <kwilczynski@kernel.org>, "mani@kernel.org"
	<mani@kernel.org>, "robh@kernel.org" <robh@kernel.org>, "bhelgaas@google.com"
	<bhelgaas@google.com>, "jakeo@microsoft.com" <jakeo@microsoft.com>,
	"linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] PCI: hv: Fix potential MMIO leak on bridge window
 allocation failure
Thread-Topic: [PATCH] PCI: hv: Fix potential MMIO leak on bridge window
 allocation failure
Thread-Index: AQJUIELNudGLgx6o5u4ESzlSnk0nYbZi8nwA
Date: Sun, 6 Dec 2026 15:54:06 +0000
Message-ID:
 <MN2PR02MB68638C79C139F8D2C3EEB744D4482@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261206014239.3413261-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261206014239.3413261-1-202300460064@mail.sdu.edu.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|MWHPR02MB10426:EE_
x-ms-office365-filtering-correlation-id: 91b8641a-1166-463e-911e-08df53b128ce
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|13091999003|37011999003|15080799012|24021099003|8060799015|8062599012|31061999003|4140399003|19110799012|25010399006|440099028|3412199025|102099032|12091999003|40105399003;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?t3VeTP7xamiB8r3M7rOy3+C1dpQFJeaUQo37pXisHA8lsL9OAzCABtE0t/um?=
 =?us-ascii?Q?cv0tOJ4Dt1zYbCUCTcIZb/PwMHXVibyux23wp5aVGUZQvcJ44Oiom90f3lsr?=
 =?us-ascii?Q?MYryMYt+p9MZ+t1epKv5+SbGN8tuEJRt4PNpd9alo9d1J3rPTPTOEH9jUd7m?=
 =?us-ascii?Q?CiyZTuHevSYL0xXbZZXFUgEw3+KIKJNmz3FcujKk4wFiMhHxBBXeRrWncxct?=
 =?us-ascii?Q?5GXXkxa5mNI6NCIX5zdLFg2PljMXfw+BXrHq9f3bSIWj1dOvd9tmo7MLMJNN?=
 =?us-ascii?Q?1YINzcUEbjFOke/CLcIWNyQMrDPKIlAafUUCj9Pltstx1Oak6sdZfztr9Xg7?=
 =?us-ascii?Q?Me41Dl9iWPFshC6qWJZcX10C+p3zQ4KVcyw4t6oJF3jVaGr+JdHQjgPOY7QZ?=
 =?us-ascii?Q?U0gT6U39m20/6hVv9/3FZnzlPf74ORVHWPcmiFxT2qTd0OfczXec9mfOoGTA?=
 =?us-ascii?Q?mdjNWRRjyWgLRAuJacVipDdwk4Hhwp8MWQX9P3X9pdEeEBx3xyoaJ8z6lm9h?=
 =?us-ascii?Q?Pkibksd2mNtp8fTJmhGhgLMaCNFMgu1cI9jc6oz0jUQnkkccYHAKf8DerIWs?=
 =?us-ascii?Q?f+hBxeS97xs7tP17ghq5bt7QXc2fJLl4ZIkBo95Mv4XnR+JBZf3QUZZ0+b+/?=
 =?us-ascii?Q?KMZ3Bda9ElOMYndudqobvHIqYttP3WYQBZ5P7xg/nT4y3jD94xW1SfpTOpde?=
 =?us-ascii?Q?FwdklKTMtkRBioe/sAsJrrpKfagAqFTE7kex4Yix6SJPY3j3OcBwMvYNfoCH?=
 =?us-ascii?Q?pml5XBl0pJDDv8bm+RHsHEnLXBuSMzci4WqiT9++90EVbcsCJTamxJuo6EAs?=
 =?us-ascii?Q?LCI2Ls0bRVtCB6GPJompjGwhZcq5fKz7nRWlnGdIXmd3f+JwaB0fT3R3YPn5?=
 =?us-ascii?Q?dOpHznhyPVQ2k1Nec/bWzEpVU3U1MuvLdkv+OdCjwZjS7ZdGyp7EpGgD1UCS?=
 =?us-ascii?Q?iLyr7Z0nwA52Jvyig1BUtej0gd00txGSThqPikIkom7XGltbfy4UzrGzA7zZ?=
 =?us-ascii?Q?irqVAOBFa/82PquhuvDwHLEDcPSdFxnWQ8wRhAqdit1VX5A=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?2rH6Wem3pi0EKijTt74nTFIp3UOtlGFBoWCrOZ5U9gtnVuf0cbqcOmeJzj3J?=
 =?us-ascii?Q?czcsIERWMALXLEBXaAT4SJj2dtdKpYWjhSEOvC7Qre9gGabZQuO9zENbCwOs?=
 =?us-ascii?Q?aL3N60j7RzmRGoHCacfGMU/4l4Gcg/7yorC96n4nU5pzaUcFwWpYQDVnHCHY?=
 =?us-ascii?Q?ZcNrsxYUVvuPAC4rvWrP2RnIZbPWL8dSkufkIU/gvxCCJd5zi/9gMAraypTH?=
 =?us-ascii?Q?vLmZe166Hfduv5uah03YXGA3JVb7zbUEdlXjpgqEHytyLoeukLCESqOmI/70?=
 =?us-ascii?Q?J60Rxc+UZlcdkmaJBOFalwsy5sIKdFHXTZcWM9QwqY+2f+E28uVNTZ9SK0nX?=
 =?us-ascii?Q?PQofpsDI4dURYRnlmRIQ1vWx1gZKW7Og14edYZKaVw/7YCDw4nKyP1okR5Mw?=
 =?us-ascii?Q?PLBHamSZ/cE1eJED1FQ4gC5E6Fhrsqgoy1rScmXbH47i4Q/ZcOF6oitUI5L1?=
 =?us-ascii?Q?z1tp/WeOkduIia/Iay4x+VH/70Riipoyv0C/bGshhe/qG1yksxs7PMyl2swM?=
 =?us-ascii?Q?ve5jsIFjH+8OCZosy0xjhEBbve2qZLrq0v+E9bzhP6HKhm3BCSVksYQ248Ih?=
 =?us-ascii?Q?VzqAgTCFt/uvQCDNg4vP2VYf/SzLXjCkolpvrVexgM3YgPPUp2aGobsS6vu/?=
 =?us-ascii?Q?nRb8HA2r8TyX7liyjRb865EWVr82MZesIHqyNEUAlh272NWhPgk0kd0FqrJB?=
 =?us-ascii?Q?iv6+4zfW+TafcS8upHK2s2NpKuZBGsIE8U2p3McCodPDSO9px6NjfmzxG/Ew?=
 =?us-ascii?Q?iX+jPrrYzz1xUOZU0nlRsYGR3UY2U080x9GACvjyX8e5pFY5c4G9zCZdNScY?=
 =?us-ascii?Q?xuu0JkoLdlifoT3eat0JKAT2v7UZ6EUoL+E+mDqpdlGttWykvFv+1UWBOoOr?=
 =?us-ascii?Q?fb0E3YSdodkqi1RTG+Qt9vPHDe9FIWhhgyqgEBjMwzfkpQlJB2lg3fKZ731U?=
 =?us-ascii?Q?ZVJRZnz6fSiA+wd8jwYOIYO1G8m+Ir20anp11BvujSW0K1NGeBbBkziCZZE9?=
 =?us-ascii?Q?I5PlQc6xcmujBcI2w+I/NWo25gOQfpJDHRWhibtEY5f4DN0TpdepEnmTWSZA?=
 =?us-ascii?Q?yZhlHC94jEZJU4LaUjtuIN3F7nwdvYpEKqWvyfgvCj/7epfCt8H945v6USdi?=
 =?us-ascii?Q?DmdcIsV67EX6HRnCUBRqVeGENgTVcun4yFIBhVzJl6fYUdLz2BfSijxTUZBJ?=
 =?us-ascii?Q?8U+lYvsaCSaK0ENQejT0cQUbll4k+/HYxlUfbSZzz5Bne3JWWLIszT6B4Dtk?=
 =?us-ascii?Q?ompG38ggyhn4BNF5FE5S8qqMbB0SPRomDNclKM4Xks6X/IiGq3rxKxH9lo6B?=
 =?us-ascii?Q?xrqrEFnqgncyXNCv+B34gJtSx7S51rVhfdLMZv3SB4oKJ99kEj9hVn8yhpCg?=
 =?us-ascii?Q?h9xc38Q=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 91b8641a-1166-463e-911e-08df53b128ce
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Dec 2026 15:54:06.7871
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR02MB10426

From: Tian Xuechen <202300460064@mail.sdu.edu.cn> Sent: Saturday, December =
5, 2026 5:43 PM
>=20
> The low MMIO resource has IORESOURCE_BUSY cleared when it becomes a
> bridge window. If high MMIO allocation then fails, vmbus_free_mmio()
> cannot release that resource because release_mem_region() requires
> the busy flag.
>=20
> Restore the flag before rollback, as the normal teardown does.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: 4daace0d8ce8 ("PCI: hv: Add paravirtual PCI front-end for Microsof=
t Hyper-V VMs")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Michael Kelley <mhklinux@outlook.com>

> ---
>  drivers/pci/controller/pci-hyperv.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/pci/controller/pci-hyperv.c b/drivers/pci/controller=
/pci-hyperv.c
> index 89816a2..5344e4a 100644
> --- a/drivers/pci/controller/pci-hyperv.c
> +++ b/drivers/pci/controller/pci-hyperv.c
> @@ -3390,6 +3390,7 @@ static int hv_pci_allocate_bridge_windows(struct hv=
_pcibus_device *hbus)
>=20
>  release_low_mmio:
>  	if (hbus->low_mmio_res) {
> +		hbus->low_mmio_res->flags |=3D IORESOURCE_BUSY;
>  		vmbus_free_mmio(hbus->low_mmio_res->start,
>  				resource_size(hbus->low_mmio_res));
>  	}
>=20
> base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
> --
> 2.53.0
>=20

