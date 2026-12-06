Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796570709;
	b=AbIB7oev2hnSjZa8dVarslz1Lk3z/eImfJCy2yvAkyzn6d2F7ZJeerr/lEryX3jwdoz5
	 bFV8TixFL/m7VPGF2kt7OqABe6deu2xTP+roZ/mq8Gh2dB4SdxCmO4t7V+m4D0O122E+Q
	 Mr+15g471OGLb3K9e966NDyrfdawt+T7pAxxpOk7BQh+Gc83XH20y2UH4BH3+rs/AK4yf
	 TDf33LsoOiumMAJwgCdt4Tm4zfDPo8KwzSHcOvIIY1yUz7HMxtxl/+yDicWiHIghXad9G
	 5dCZdeDxW1oZtpGeaai5qtkBz17mKdPsvqjZa6owkhTNz6prqW69iaBC2t5VSlXRHeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570709;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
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
	bh=yQg5JqaetzX5JGmjg8KWsIDmcukLY17b1ecwp/L+aGI=;
	b=qeAc/PFTVeOtZJoeol8k/28Nc10x6RVDidqzaJvSQHZgClJbo46cfDEI0tCS8xEujnuX
	 gwjI2j+CWA9P3aSj8qKbGY7fAazn/f3K2HgDxU6Ne4TXTJu2qZZ7SaaDS5xSj7ZFgR23s
	 T0qed29xXypzCNJaOi2+o0By+l97dwCrcVScC4v8wonUswr+NI2Al27MuLd5iNIuyBemW
	 pmkDOv7r7Mbv/3ge8wZfb+63v8UVvABUaHMjewEs1s1vhkOZ+oZ8eL2Z/mK+fmc8ETXu6
	 9YBXGquLH+r/IkIDKDOjLoyyQiO9ba/czwkRyEPqE4UcpAfdxXYJRobiI8SjYdgp6MA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dBJHsL35;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.2
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010002.outbound.protection.outlook.com [52.103.2.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB10606A31F;
	Sun,  6 Dec 2026 15:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB10606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dBJHsL35
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JaJ4npfnayYwwESCQk5zh7fxjfmN1w/NAfHUFSIapDGtVEw23ZeSngErOifPAk4IjDHul8zlTwO2tbSgRk62PSJJ54ti6qAH9uyuf/JWkOaYfS9UOHgBj/fWcNxEhNRWQIva8p7Q9ie0JTy3ds6+WRg0WlprpLl2DJHj34SObOEFCf/Zcx+vLU6URRQftUKtS9Rx4efbI1PL8MyfS1RMSQ6I4zWi0riOlIvBU20XeNYGIf+edOhY4bWjUmcwp5gtDlkka2niw668hcBk/faeKLoTp1QnFbTve8OEy0qWRsMfRwlsigCs9VS+x8MlJFaUjl2tQ9nJc62/bl+7rf0Ljg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yQg5JqaetzX5JGmjg8KWsIDmcukLY17b1ecwp/L+aGI=;
 b=wbhBk/fANsyExaTauhSx0hIFywAI9PPjkd+HPSlW0A6wZAKyedWy7knYyQPpmPwDrKKMbQ/5jmDQL0b5RQx5ytGlgnGp14cYs9+W57U8AmNY+xPctHS0JUWvNs+syQtt9BD6qQdtSu41o+DMXcoyVoYQzeXwddCs7gnAuSxSOcJw9KyVd6gLTE8IFk9tVbkCDn02L6CW6P+A0FuoYtvOUBcY+5vSHrpcFy6JjRskh1Q0WsK070Ggq0CyV9zywjaH/3EJEvW+JBPyQmEl3TLyIGhO4u/yZl9Yqeu1HygzXOuxuVWuubUUpM5alQfEUwZoy+F7DIj+CpCpUa9G/un7cA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yQg5JqaetzX5JGmjg8KWsIDmcukLY17b1ecwp/L+aGI=;
 b=dBJHsL353GFwrBU+GDpvfgpyvHRydNnlI1I47ZkGbdfVv/r02H6y11v6zVXJr/L6VShiijKe8GJZPiCUlyYPIeU42uu7nOUKgK/4gzXH9/WdyesxRSgguWkoo66MIzi++XuF6YhGcM7i50NRb4cwsrjP/nAxyRaQZzywtmewRRC+1zqGilwICEKSV6vNOgscGjeYg10Y4cwUm+r68HiR62kDwY80u7CIiIH8y3XMnJdl9Sqgrros4XFuuMbtBmRPWOyB4L/7mFgNc6ajAkpmYL2HOxOQdz2wsZCNFKF0JhXxwX4zs74UVrQAmuleHFAy9a9IRza2+Jdt3o3TZpOPoQ==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by CH2PR02MB6759.namprd02.prod.outlook.com (2603:10b6:610:7c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 15:25:07 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 15:25:07 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Dexuan Cui <DECUI@microsoft.com>, Haiyang Zhang <haiyangz@microsoft.com>,
	"wei.liu@kernel.org" <wei.liu@kernel.org>, "lpieralisi@kernel.org"
	<lpieralisi@kernel.org>, "kwilczynski@kernel.org" <kwilczynski@kernel.org>,
	"mani@kernel.org" <mani@kernel.org>, "robh@kernel.org" <robh@kernel.org>,
	"bhelgaas@google.com" <bhelgaas@google.com>, "davem@davemloft.net"
	<davem@davemloft.net>, Jake Oshins <jakeo@microsoft.com>,
	"saeedm@mellanox.com" <saeedm@mellanox.com>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Aditya Bhamidipati
	<abhamidipati@microsoft.com>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH] PCI: hv: Don't use container_of() on non-vPCI buses in
 config block ops
Thread-Topic: [PATCH] PCI: hv: Don't use container_of() on non-vPCI buses in
 config block ops
Thread-Index: AQHn9rUsLTUIFzvGvhP1YJDkWhAeGLciMzHAgBU+MNCAA80hkA==
Date: Sun, 6 Dec 2026 15:25:06 +0000
Message-ID:
 <MN2PR02MB68632E9BDBC3CEE93B8E6215D4482@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261119192937.570043-1-decui@microsoft.com>
 <MN2PR02MB6863EA116937BB7CCA32E523D4782@MN2PR02MB6863.namprd02.prod.outlook.com>
 <DS2PR21MB4868AB97EFEFB2C56EE7E0D8BF4A2@DS2PR21MB4868.namprd21.prod.outlook.com>
In-Reply-To:
 <DS2PR21MB4868AB97EFEFB2C56EE7E0D8BF4A2@DS2PR21MB4868.namprd21.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=19c3f093-5c0d-49d8-be15-dbd02ca08b56;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-04T05:22:04Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10,
 3, 0, 1;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|CH2PR02MB6759:EE_
x-ms-office365-filtering-correlation-id: 8850b087-2938-4f73-2f43-08df53ad1bae
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|37011999003|13091999003|24021099003|25010399006|31061999003|8062599012|8060799015|19110799012|8022599003|3412199025|440099028|102099032|3071699003;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?yJZe3742BbHt+JKOIibV1+u8JVdDW4AYeirOV1GkMqLoWnR6Q3UBuyY0N3Na?=
 =?us-ascii?Q?abflNRbUpXQX9ROoPAs54DviG9bca9PjiYXrW6HobkebzwSmaHr8ExElD0w9?=
 =?us-ascii?Q?gR4Po2jtKhu66sW2zYEV+/P2PzVmQGmnzr8m1S/aYSdbAxycOByDiL08flxu?=
 =?us-ascii?Q?pZf44wXTlBCBYG56/p7L0FOrFymM3ntHGxnTHpfMUBsolm3oTl7jfZnwLz6p?=
 =?us-ascii?Q?O7CJPnisYW0hKv5C36g5pusdB6SB4hR+om1ScWw+wxZbyPPQEwsnymDI1eQF?=
 =?us-ascii?Q?jnp7P60WBAKS5i6crZWSZqBFqRqGBmtV6gswRswnZ2y6dTRJGpKIWV9+81W5?=
 =?us-ascii?Q?V26H6fGe3ib2PieBBsrrdXjkuQ7ZdXxJTwB1l8880ScWQXm0og4kFLh2tOiY?=
 =?us-ascii?Q?aFM0eqWXceDMqMin//uHEVxN79tu32nFnmozZoZhInIPME4IskUKpWgRNbLf?=
 =?us-ascii?Q?0L8tepk/5USLS4MWT2gET53/koGbT8Q+loDg86pFQ4hzxxaLoNj/25qPrUq3?=
 =?us-ascii?Q?R5mNL0WUkoqRDS7X5budFim2yDjfnAoA40JTfEdJ4IPYqS7dZH+6n6zBomzT?=
 =?us-ascii?Q?SBKMLjeZdnuz9p/vUOKss1qojVfkb2JgAeqkv36mzR+Z49ZzbS5zCzLyN3ZB?=
 =?us-ascii?Q?j1wLUdl2d4f0OL9ntBQkNazJZ+rQUW0PaBR/vHZ23oguN8+Gei/xrYjdwp1c?=
 =?us-ascii?Q?eWeC+ePnQxVjeD8GqKv+3TpRzFA4/yniy/w6vVT8dOy7p/+nBSObm5/8zyKH?=
 =?us-ascii?Q?bXapYPHgx4z2uec2KqSs2DtBclDXJeZP656qlvw5RL0vbWexcZoMkaDf/0au?=
 =?us-ascii?Q?hL2gA78HntW0TPJqcv4cYrCm1Mv4bQsPbxswhZWzL9kYrrJIGTTp0kutirgk?=
 =?us-ascii?Q?V7Ihk+uQHOxys2gMC4QPXmPsJW7Xq5VmpbqjCmr1pWKaNpiivcUpCdi/N5u+?=
 =?us-ascii?Q?B0jwxqet4DfJUD0DvC1qu5hX1IyKAtVBahFG+myPP9811S+VviH76sFwCy1G?=
 =?us-ascii?Q?68XY?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?PZd4iJRpiwj+78zCzRz0spqzYzOArLBLi8oyHibOIUGZYBmgn1NNowa3CQww?=
 =?us-ascii?Q?MHlXBtwpA9jX0m5qlh8939y7edS6UWSE+nIfh9cJqYT82BgslpJCPZNfRm6A?=
 =?us-ascii?Q?3Q7UX9O89Hym7/RYEhd2PlhTzr3LPVZtYgf6/ZdaUThBfDKBaBVlehznyjWe?=
 =?us-ascii?Q?kLtb0q7sidU2tkusZIlg44LOJiwJiLTRwqcysOdYwUMsN9B+cEKbFGpc43Vg?=
 =?us-ascii?Q?U0NYr32/na162rEGNWEIZtcHX4MhB3k5wWDzvVEDmi5mUmPKajeguILOpv8D?=
 =?us-ascii?Q?6Zxy3xDcx/2ndLOP+lEuMueFGo9x2r8jkGA2XcjtwZj8JkGxHttT5L/skp4u?=
 =?us-ascii?Q?Q5LXdpBv0wn/MONeKJRT4Rm0w+7FdpZyKkORslNNygjBc22EBWB4cg45Hox6?=
 =?us-ascii?Q?CRqRvmpWU2qbew314JCcl3qPISG+ou2Av0+7neLyx9SZ4dNBUBcSDSVoNgHl?=
 =?us-ascii?Q?lA8MnIVpX/clOZnMbpcPL6OsuOtZpTM77xPDo54S8tvSmL5VlxUA8TP7azFK?=
 =?us-ascii?Q?M30FjODZXkaIShfyztkPdi8uR6GaROhKnsziF/KB+TrUfU3iZD9Rf4FWcsZL?=
 =?us-ascii?Q?DoDRlbWKCNro5Ddi462194FYf1tMNIPWsVykj7SY4GxPAmOtH0na7gPDH45W?=
 =?us-ascii?Q?LtgYUfU7bQ6TkqmUqAx4ufdhyBzaLjOpZ/MWPoG+XiwCxGxcftIwDOgiCROl?=
 =?us-ascii?Q?/6ejC1CuxjIm6WiJ6UHIgt82x3e8KuRUIz7LGA7VMhscBYjaMJ2KHQ/VDJZV?=
 =?us-ascii?Q?KlBVJE0L+9opEUx8PPQR00Zg+zm0x8VuvcvjFN9PG8rPdc+yPvne3A963+wf?=
 =?us-ascii?Q?hoVxVbopMP7WOra3B3Ed/FpCZLQ7BeDEVazR9775LMLjAkfj8iybBSrM8x4K?=
 =?us-ascii?Q?v4OKGQ9lPLihwF9mCNGoOBpZkIe27dcN8lARFeIZXbOGizLTpulHnRP5gddb?=
 =?us-ascii?Q?+i9825PbSYhjHRIlUL34n9GvqQPnW4eA5RaEERQfWpu57EDUv+YpU0eYX+8L?=
 =?us-ascii?Q?Ve5houROMzvjyGblKTaygOGBUT8cqatRQspH3fh/QLn6mlBvMwhbtQCEssjw?=
 =?us-ascii?Q?aooXgP6CcJboNj1avpQf79IbkPnPjazLyex2DJinsbFf2Cx3y8KOloamTeFj?=
 =?us-ascii?Q?g6qH5J/5+U78lMzlDkOTWjWfz7tr4domZrU2MeRm0kD/2uE2ahQLNZa4zEyx?=
 =?us-ascii?Q?aydeEo9OyfQSFpj2L2Xg/ErQRmRDEqSvkbFSC6W4UBxvfocSA2ABmK+N6ekT?=
 =?us-ascii?Q?6iCZdhBnTvWhEx/jkyZ2LctmPizh8iK0U1HZGOdu7xpcRNxWxvqeKJkCKmUI?=
 =?us-ascii?Q?ryXac9jwbrgAE6TgD6qKCFWUGtBKMGjChTuDoFEul0Ty5Ife+wID07qU+hNs?=
 =?us-ascii?Q?kWW89NM=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 8850b087-2938-4f73-2f43-08df53ad1bae
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Dec 2026 15:25:06.8590
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR02MB6759

From: Dexuan Cui <DECUI@microsoft.com> Sent: Thursday, December 3, 2026 9:4=
6 PM
>=20
> > From: Michael Kelley <mhklinux@outlook.com> Sent: Friday, November 20, =
2026 9:41 AM
> >  ...
> Hi Michael, sorry for the late reply!
>=20
> > In addition to hv_read_config_block(), hv_write_config_block(), and
> > hv_register_block_invalidate(), there are two other functions in
> > pci-hyperv.c that do the same mapping of a struct pci_dev to a
> > struct hv_pcibus_device:
> >
> > 	hv_irq_retarget_interrupt()
> > 	hv_compose_msi_msg()
> >
> > Also, hv_pcifront_read_config() and hv_pcifront_write_config()
> > do the same thing, but starting with a struct pci_bus instead of
> > a struct pci_dev. Maybe hv_pci_dev_to_hbus() should become
> > hv_pci_bus_to_hbus(), and callers can pass pdev->bus as the
> > first argument if need be.
>=20
> Good suggestion! Will make a v2.
>=20
> > Finally, there's hv_pci_reset_device(), which currently does the
> > same sysdata container_of() trick, but based on the bridge. Even
> > so, the struct pci_dev as also available, so hv_pci_reset_device()
> > could use hv_pci_dev_to_hbus().
>=20
> I agree, but so far hv_pci_reset_device() is only in the PCI tree's
> "next" branch and is not in the "for-linus" branch. I suppose this
> patch should be based on "for-linus", and should go in the mainline
> first as part of v7.4;   v7.5-rc1 should have hv_pci_reset_device(),
> and I can post a follow-up patch for it.
>=20
> > This a long way of saying that there's a consistency argument
> > for using hv_pci_dev_to_hbus() [or hv_pci_bus_to_hbus()]
> > throughout pci-hyperv.c instead of just on the hvpci_block_ops
> > functions.
>=20
> This patch is tagged for stable, so I hope the patch can be as
> small as possible, but maybe I can make 2 patches: #1 only
> changes the hvpci_block_ops and is tagged for stable; #2 only
> changes the other functions and is not tagged for stable.

That sounds fine. I don't have any concerns about packaging
into multiple patches so that the backport to stable works.
My goal would be to get to a point in Linus' tree where
hv_pci_bus_to_hbus() is used everywhere in pci-hyperv.c
instead of the current open coding.

>=20
> > Separately, it seems a bit fragile for this mapping to depend
> > on the sysdata memory being allocated as part of the struct
> > hv_pcibus_device (vs. a dynamic allocation, for example). Of
> > course, that's the current code, and it works. But I'm
> > trying to think through whether there's a better way to do
> > the mapping. Just my random musings and not something
> > that needs to be covered in this patch ....
> >
> > Michael
>=20
> It looks like it's a standard practice to pass a private pointer to
> bridge->sysdata, and later when we have a pci_bus pointer,
> we can get the private pointer via pci_bus->sysdata, and use
> it. This doesn't look fragile to me.
>=20
> I checked
>     grep 'bridge->sysdata =3D ' drivers/pci/ -nr
> and found a lot of drivers following the same pattern.

OK, fair enough. It was just my musings, and I haven't
gotten back to thinking about it again. If the mapping
is always done via hv_pci_bus_to_hbus(), then it's very
easy to change later if I can make the case that there is a
better way.

Michael
