Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796355056;
	b=3+0SYTuyzkifXwgA7VsqJ5fmDMg7PUX9k7q0EfqqI1O44j4KHbPuW1htiB3UU3qVdHJD
	 t/v3hi1SZBstQLUzI8RvFaYfDV4rPEqrlJIPjDn00ZKt/iwL6+biMmlkFtoETl/kWeauS
	 qVI7mliq1Ievnz1Y4uBdwsIkHe2i47E+ptjHhSirTMPn1FMZKE4btH4pb/cPH/bzXnNyM
	 P+dGPELpQCIW9q+B9UDO5t/9Asv2zp0XbM+u5KOovq1g7SkDbKKphZWm0hCWl+uB9AAKS
	 cilspD1P7OzkLkjFUSTWrUkBYBkLYQkxc+/d0UAUp2qorEj4h5wA2j53HhBlSzF8F7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355056;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=NUXEbkr7EkvP4QxJXb8gCAAmrttp4s1b14+sxMnohn0=;
	b=pkxXCzF5fGvGtO08iW0H347/0h4kccX3GnvNIGiP74miCt+Z3mSCpwqAzP217OmegR0n
	 zX0HvJwirEkHjj41xxGD2y30O5qfQUg33pb7DEIK7IUPzWl0E+hVonFu/vUwVZqH4Yz6q
	 feTUHFDvuMSrXRSaG/bgZwD3YAyz58itqGfm4xv1/6uA1hh9l2V4REDdPk8LsfJ3nw19n
	 fEE6acr/TfbX10fFqK3q7blS775QKebKoSjYtyXzqD1CW2J2H6sYgRqRm/9vpQHEwXqrK
	 e9oZegTGuco4a5jgnZhdb5mowwI6Q7uTBZGQkLUEFkI83Q9xaYn8eWSbP4gvcUyrf5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b="c/IlzbBE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.109
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11022109.outbound.protection.outlook.com [40.93.195.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64159606A322;
	Fri,  4 Dec 2026 03:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64159606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=c/IlzbBE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZsQh71AM5pVCjH6yDZhMw5I/JACjULbPgyeYBYhxoGqlx9D1W79EyS7uItoAG/YhWVVKVCKEuy0EeDQ/COL6TOtzdvu6cLARgoz6zbkXmOE4C4PMsKE/wAKE8MiA9X9TPjr2IlSp8E/eVnLPAsSpiHxfgQUaoSpAM5p6/lWvau9gCuxulM/iQzd6anPy9ZPFb1/O2kpk+xGksths2jQ2NG6/mVxuvpQ3mDY1rF9puc0X/00L/8FXD7fAZKtGdHuIwbhoGhItFDGsg//zcFZj+gJMrO6hW0hIBeoezH5kfp+03Cd7uQ3gO2QYAWSSeOysZ07gaji+w+j8xF2fg2xjJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NUXEbkr7EkvP4QxJXb8gCAAmrttp4s1b14+sxMnohn0=;
 b=xUaDAGqvHakutMSbsKVFBTZuVMyfTRppXk41gbFw8E2n/+0jntzh54++dpe7N9Vq2KilwcpNIfR4GaFLK0mu6nVkMw9dHKignNHCAzaL4Rtv9TJPZ1WDsfg7tWuJ/4bPUpTKEEHeeYisMkNJdc01VUVzfmmjJ38uBj4J6EH+Lfs/TmJbe0Bp/HVaO/BN5PTTEx56db49s/eDlvPjvXswJHgfA0ww3EbN3Ta1KI7n/OMpriTIsTxgTbFu60xlT07Z1Ucezef7mS8kuOd4m/J+1F3KQ09p7JhKPO87FIxaYfpgXD/p5U9WyW77eIGi6c6IOd9PpMaDP0bsTIhzqRnWtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NUXEbkr7EkvP4QxJXb8gCAAmrttp4s1b14+sxMnohn0=;
 b=c/IlzbBER7J/vd6oMpXeQ1wv2PlLsgmEuLg3V9h2FmVPvbyIitJ99i25ZC7eX4aFryVTPX2G9QLybNMcBGlW8CzV+oiA4+0JobWtEtoTMuhgLk1U20eWtEoik9kbs+/3j0WV5v91bW8x7otcQQdNQbYTjYj8hyhrhha+nF3rDXg=
Received: from DS2PR21MB4868.namprd21.prod.outlook.com (2603:10b6:8:2b2::17)
 by DS2PR21MB5348.namprd21.prod.outlook.com with HTTP via P2P; Fri, 4 Dec 2026
 03:30:51 +0000
Received: from DS2PR21MB4868.namprd21.prod.outlook.com
 ([fe80::a348:74ac:3a15:9b9b]) by DS2PR21MB4868.namprd21.prod.outlook.com
 ([fe80::a348:74ac:3a15:9b9b%4]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 03:30:51 +0000
From: Dexuan Cui <DECUI@microsoft.com>
To: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
CC: Haiyang Zhang <haiyangz@microsoft.com>, "wei.liu@kernel.org"
	<wei.liu@kernel.org>, "lpieralisi@kernel.org" <lpieralisi@kernel.org>,
	"kwilczynski@kernel.org" <kwilczynski@kernel.org>, "mani@kernel.org"
	<mani@kernel.org>, "robh@kernel.org" <robh@kernel.org>, "bhelgaas@google.com"
	<bhelgaas@google.com>, "davem@davemloft.net" <davem@davemloft.net>, Jake
 Oshins <jakeo@microsoft.com>, "saeedm@mellanox.com" <saeedm@mellanox.com>,
	"linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Aditya
 Bhamidipati <abhamidipati@microsoft.com>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: RE: [PATCH] PCI: hv: Don't use container_of() on non-vPCI buses in
 config block ops
Thread-Topic: [PATCH] PCI: hv: Don't use container_of() on non-vPCI buses in
 config block ops
Thread-Index: AQHdeHvtSz0P6JMbpkGTdPgBmWdJE7dMRazg
Date: Fri, 4 Dec 2026 03:30:50 +0000
Message-ID:
 <DS2PR21MB486882BE3033CC4754F59C21BF4A2@DS2PR21MB4868.namprd21.prod.outlook.com>
References: <20261119192937.570043-1-decui@microsoft.com>
 <av+DI3Ff6qwD2yGc@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
In-Reply-To:
 <av+DI3Ff6qwD2yGc@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=bb826b7a-2e1c-4d06-a17a-8cb3fbf00691;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-04T02:58:21Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS2PR21MB4868:EE_|DS2PR21MB5348:EE_
x-ms-publictraffictype: Email
client-request-id: af1f6989-6546-4532-9c74-77ccfc6eb9fe
request-id: c6b0568b-9b25-4810-6cf9-08df51b6fed5
x-ms-office365-filtering-correlation-id: c6b0568b-9b25-4810-6cf9-08df51b6fed5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|10070799003|376014|7416014|22082099003|18002099003|38070700021|7146999003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|261009220027099003|261009221727099003|261009223327099003|261009221227099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info:
 YnV01CpnewSWwMVaVOrV+nC41LY1Za3S8d3nFwLk9krZ15UvGDRJnDj3Onk/mxBo1TjAkvjccYsKB0Y3aHvpZuIv+l/l9brLHpsUi2xluBxMO7/4oBm7JMnTn/qu/WOwBvdM4KT09sMSoZFm7n0AjcR8BdNONY4eEovnSRxpKmvCQg1gjhfrPTzC/bCO6VDvfvg3KRmC45D7joPOn3YVQ83zls/WqS2INKWvhDthFjZSsSAFsB7xm3Jmkx67+6+9RLwPLebpATquL1/dyDvXh8LtsbETzwJCNtkJ+10Gid7UhT4ceiQ8hBXVgWyrHG1B78qg+16hQr3SL8uuDxT3E+n2CYhLuxYBJTfDMwCtNOx3AGbg41Q8QZGZkCIknvSico+lZ0q+tCkA66PClS9OmOcEsdsDlQ9rjiSXtd/DtGVcVaQWMi8uZR9ezUAIUXPH0p7brFaLuXGi/D02TYO36o1fRZKem6Xg1WmsUHS1yGt7DyxVRE7gJz29DfFn69cNhiHw64AYOodK2IiThTzsqYExCkIPFsqPc+xKBaQ8IehEssnoh7rR/UU+GMXoYqZ8AjA1/ClFRESZ95egxf3pYmOcbr1CMVU/Um14AEWH52onWsn5bipeol8bC2W4HbVjwN9nC7FWwcphLjcmiOJdNt0eXYXh/iDVAAIrV1rGlJ53P6UVi1bjmDyXrIwZyzVpKBUiwepgFnRo1+oVlIag6JIyUlaUbbxC3/aWTkb6fQk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(10070799003)(376014)(7416014)(22082099003)(18002099003)(38070700021)(7146999003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261009220027099003)(261009221727099003)(261009223327099003)(261009221227099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?t7eESQHy9ldqacubyX8WxAUrrfbCEVD1yjy8J7wUzBLdNcmBdGYKh3pDvYjW?=
 =?us-ascii?Q?1NsFJHubmyp7SANFYHSJu0tjp0xB5t1xBQeNKkWucLVJPsaBO8MRV9RTbMne?=
 =?us-ascii?Q?sX0KZkLVry8Uu92Fe0ysgvbdCUXoxgnJrjF4fMuf9NvOakVw/f5vnyKw79VX?=
 =?us-ascii?Q?twcmPSjFoWA7HwjS3e6gdGQ7U4k5gEHjkHMUyJ648Q+dMxFSy4+jVVlCoe3p?=
 =?us-ascii?Q?pEij7H2ZvKsQMdA5UNzbmVBBWrdDGbJ1SpTlxnkkPbT7fxXIrr9NYpWgnjR7?=
 =?us-ascii?Q?S2S+WYtOLGfO252I0CwgmKV54FV6YWVUzp5IX1ckjpQbrQC2bLVCa2wxhKru?=
 =?us-ascii?Q?v8JLsSYIuS7tDyf5hiIH21qa7Nxq8dhjIszO0RUttU+SgtHHfWJS0Q56XGHe?=
 =?us-ascii?Q?k4hDxH8WVD3vgLe8bvr17S6GY2LR3q7HDESc8D2FilA74KT4bkUZLitjf5jD?=
 =?us-ascii?Q?TJcZXGQN7W50bnr3snBDsNvsJxw5IEjxbMdHJmgKf11AkKdB5Ii5l/nhEd4M?=
 =?us-ascii?Q?Ha+W+W/YKlG5fO6dbcitYIEO4nwZvWL54gbNPQlFzCrYpsd/z1SpYqP3CXNe?=
 =?us-ascii?Q?Hm33khY9jy0qX0ITodvpGDXwQ9sV8oh0iLNfB6RxsEYfGmTziPDQcFqy6gU0?=
 =?us-ascii?Q?LxH3Y5ym8PKbUDwZYu7idBoKf7EXPLoM6iymbMhKomufxgmPxE6voFicEACc?=
 =?us-ascii?Q?6WU0M5ztRKTL2zQHHSI/ajCP444vxg7j7MV3xwB9VD2aVB18axCWNE6wjgZB?=
 =?us-ascii?Q?yeB1yARKiU0odgrR+oePEtlVx4mPPkfcg1cyEUwsc7RHvHFDwf3jxnXhyNVr?=
 =?us-ascii?Q?5QfqCDS1TZQ9Ddr2s74LpljtUgYeNHSRfZpDgVY4MXZXyhxB8zNjCk4uq81K?=
 =?us-ascii?Q?p35kn1HUY0ZTdCS8JWDHmPTK2FoZasOjyJvRNqlqEG45DlYTyEawV0JxW4Es?=
 =?us-ascii?Q?WYlE1MTiCFYaYgyudPdxX/dwp9z9vDeA7SbzoBEO7saGMzBOaHEIYArAeRwF?=
 =?us-ascii?Q?c1wdZu/7UdllTX5zW8R64qQImpVXdMBBaBfDStWOcROQfYzLVnCEwcPIDHPR?=
 =?us-ascii?Q?zziZ6NaV/oDkeqxN8ykDCJBIHCtPc/djAyQCXae2ptQELJ/SrAb0zqXZSgAZ?=
 =?us-ascii?Q?TcIlwGrDEO3V96Kby7AujjltnSUh214pyBsumie870pDRQuSX/zAziN5O7Ih?=
 =?us-ascii?Q?uSdsuWzyfOnTjRdz+4BJIk08nwByrtgn5v0ADq4Gm54XjzMvjjJQQN2wSCZj?=
 =?us-ascii?Q?kfR4Llo8J1s7wlyIZzQNqCIBB9vRVeM5Us9+pgx0LdzgHyVV/un5oO4MH8tE?=
 =?us-ascii?Q?aJLstGUSA2UF3KzOC4qiOMtSgA/blCXjIvNpQ7uwe+XIAx3O+9pw5U1pXOnr?=
 =?us-ascii?Q?nZ5i0tcSwDwHTv3mhAxR/8rrC7IKBr9CtAdom9r3+V4AVCkbR726puRzlK/F?=
 =?us-ascii?Q?m7Q+NllISH65mU4KHI+3EfYufBRRzni4XUOncTuKu0gRidicfF8j2RjrRoa9?=
 =?us-ascii?Q?3XaeEuuz12Hr2qvAEhWM6THXJT270i5P7l+s6EctNXVSD3qiTVcaR02f8fVj?=
 =?us-ascii?Q?nAWtpjAg7AJFnP3qS/NXY1dU2uja0xSVblsttcamo17prefLkT6NNbyvIwZ2?=
 =?us-ascii?Q?JLPxIlH2AvPe/TisBlu4YiEIC1GBO/ecAZsa36qLG6bz1ftu+Zb29/0jrCMa?=
 =?us-ascii?Q?tH5lt1ObtZguGgeD7KthpNE08852FOkJDLT4gcVZ5gfQ5S1VbmugpH7t9QeH?=
 =?us-ascii?Q?IN4IzV5nadauXFoWZAK31wbOzoSm0AGjM7AGIUKP3UMogZD1avCV?=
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
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS2PR21MB4868.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6b0568b-9b25-4810-6cf9-08df51b6fed5
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 03:30:51.0670
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QZ8ds8aTX+IGm4fe9R5+wR56zTZKTcsE+z9vZJcRvhW2V0mE60T7yFYuHOMYfgfsVnhPXxYAxohWaqDs72afjg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR21MB5348

> From: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
> Sent: Thursday, November 19, 2026 3:16 PM
> > ...
Sorry for my late reply!

> > +static struct hv_pcibus_device *hv_pci_dev_to_hbus(struct pci_dev *pde=
v)
>=20
> nit: seems like this would be a good candidate for inlining.

Thanks, Hamza. The helper and its three callers are all in pci-hyperv.c,
so GCC can already inline it at -O2 without an explicit inline:
https://gcc.gnu.org/onlinedocs/gcc/Optimize-Options.html
I'd keep it static and let the compiler decide.

> > +{
> > +	if (pdev->bus->ops !=3D &hv_pcifront_ops)
>=20
> It's worth checking for !pci_is_root_bus(pdev->bus) here as well (since
> pci-hyperv only creates the root bus).
>=20
> Hamza
>=20
> > +		return NULL;
> > +
> > +	return container_of(pdev->bus->sysdata, struct hv_pcibus_device,
> > +			    sysdata);
> > +}

pci-hyperv exposes PCI functions directly on a root bus. It doesn't
expose any PCI-to-PCI bridges, so there's no child bus that could
inherit hv_pcifront_ops. A device behind an emulated PCIe host bridge
has different bus ops and is already rejected by the ops check, so IMO
here it's unnecessary to check !pci_is_root_bus(pdev->bus).

Thanks,
Dexuan
