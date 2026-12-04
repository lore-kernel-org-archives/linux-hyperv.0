Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796363168;
	b=n8My/hSGpuBcmHb9kkLMbPXINlKaJgQ96kHVUvJJ5JKvUC1oOJgzGzHCszD7T2t2gTpj
	 y9Gv4dOAej2oc5dH01vmEU1quCW6i+8RbKsXfSCeHXQDiJGag5Mooq8LqlS+DjAF1AikB
	 6n45GnJFOZSKiBdr5Pmw9RK8eIUa0GayjypbQ5DbF5P545X+Y0yeEHZVBP5dUUz8840WC
	 YiyOlwBpic3TfYFbHRd2MRtQXzqP+hgob1HYvvJ1GnZxbh84zdPsQ73WrGhL1F3aPx+o6
	 nqO7Kpu2KKD+YRt8i8zftPHIm+rVO+FYCTY8GOuC7s1VqOPezW+thbBAk7d8Dqc72kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363168;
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
	bh=m8792X6f/cTZKMCeAe2+RtDnKOjyu4+Ed4Zjnzqd7Mk=;
	b=pE0P+HQudOV++PLmKCZwirC+F7u68VbOohYnRLLg54TpW5/an/ZfmuyogOkHuVc62FmR
	 n3F7am1V13An/0eZJMkgC8SHIfc0gsR6T3TyngcL7bSf1jQIXB+Qqz3nCdqUDamfccrj4
	 g84KWZJUJ3Lhptple8onbesgXwqy71FoB8gVlA8QguI6onlxeWKfXXtM2Jv5s4hvY8Pzd
	 E7wFxN7owCxBOTTTfVZAaIJOAUXRo2dH59987p3cmiKmTwP0F0obK3pwrxMIhBQQid+cf
	 0ymww5BMLw845qACGgUSVXKbGKxm2kuyzYt5yzzrhAXrhuEDAM+mttnz6wxTGNqTA7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=Fr54Pr+J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.109
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11023109.outbound.protection.outlook.com [40.107.201.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7A8606A322;
	Fri,  4 Dec 2026 05:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A7A8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=Fr54Pr+J
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gsqN3Bseq3M6Gce3qPn9xxHz6+8EEWIVUbEr/zj65b3u+EFGbu71IcQiM5iv3esEnYyTR7Fc99jeA69KjksMPDhZ+/Z6VCkTm64i9sBCJPbDn8q+pvrIk+4xs4HV9tcHUye/pIF11uObzMj0+AYFhJoifbOhkU3WNA3mMm8iaqi+ba4uHmGXtHy3pQKcvVJPbl6FpZe0E86Banqo+WLoeICbhbVJYSB+huAWFBj2QSEH1D9yU3oKDRFQGi3Xg9yW7Gz8Ad0fqP+PvvSvBQCMT3oqgYqTBrpF0Blaa4gr3A4mJmvlBQJbu3hA4DxcF4HRbhjEu5t32S/F101JX0KgrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m8792X6f/cTZKMCeAe2+RtDnKOjyu4+Ed4Zjnzqd7Mk=;
 b=QPOnwT14K2HfIT9SMWo2pzccWt8JojxFaCmQ2R7q+/aG3zW1XnL8OcLNNeLc9EiJv84KGwhuWhF5q4vb3eowv/VCOgR3jnH5R7QIlQjsnVMsizKiDO1e7P7Pf83j2azKapz/sFzNFLDzpQzzZ08C//uSPNOWKsSjS5OLLlAtgEg4MURv6IfVipDWZOTkSvUWx/8mmuuXCaZmZ9CC7jdbCz8vGr9aZ2mqx1slg980pOHxDfNB25Cla0aorzTDan81P4XyCVLKYAJWe1Uaxf9LnukSG+4Lg8JW0Rha91H64y2dZ4Cb6kIhbmiUwjv06l2slcZLUZuAu2gZCDo5LsYpTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m8792X6f/cTZKMCeAe2+RtDnKOjyu4+Ed4Zjnzqd7Mk=;
 b=Fr54Pr+JNMPS8NsWvUivEM+KTtitQqiY8yzqd6yoaRQQWyv3eRZ0ZanLyGKcqtXte3QfUYxW9Q8vTWExBW1O9I2Fzom2wXgIN4Re7ooK1At525WlP7w3G4KQ+ynot+BMKiVL5396+NkVqTj5pBtXjrfYP2yj59NDMJlAJ2AK3MA=
Received: from DS2PR21MB4868.namprd21.prod.outlook.com (2603:10b6:8:2b2::17)
 by DS4PR21MB6284.namprd21.prod.outlook.com with HTTP via P2P; Fri, 4 Dec 2026
 05:46:04 +0000
Received: from DS2PR21MB4868.namprd21.prod.outlook.com
 ([fe80::a348:74ac:3a15:9b9b]) by DS2PR21MB4868.namprd21.prod.outlook.com
 ([fe80::a348:74ac:3a15:9b9b%4]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 05:46:04 +0000
From: Dexuan Cui <DECUI@microsoft.com>
To: Michael Kelley <mhklinux@outlook.com>, Haiyang Zhang
	<haiyangz@microsoft.com>, "wei.liu@kernel.org" <wei.liu@kernel.org>,
	"lpieralisi@kernel.org" <lpieralisi@kernel.org>, "kwilczynski@kernel.org"
	<kwilczynski@kernel.org>, "mani@kernel.org" <mani@kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "bhelgaas@google.com"
	<bhelgaas@google.com>, "davem@davemloft.net" <davem@davemloft.net>, Jake
 Oshins <jakeo@microsoft.com>, "saeedm@mellanox.com" <saeedm@mellanox.com>,
	"linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Aditya
 Bhamidipati <abhamidipati@microsoft.com>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH] PCI: hv: Don't use container_of() on non-vPCI buses in
 config block ops
Thread-Topic: [PATCH] PCI: hv: Don't use container_of() on non-vPCI buses in
 config block ops
Thread-Index: AQHn9rUsLTUIFzvGvhP1YJDkWhAeGLciMzHAgBU+MNA=
Date: Fri, 4 Dec 2026 05:46:04 +0000
Message-ID:
 <DS2PR21MB4868AB97EFEFB2C56EE7E0D8BF4A2@DS2PR21MB4868.namprd21.prod.outlook.com>
References: <20261119192937.570043-1-decui@microsoft.com>
 <MN2PR02MB6863EA116937BB7CCA32E523D4782@MN2PR02MB6863.namprd02.prod.outlook.com>
In-Reply-To:
 <MN2PR02MB6863EA116937BB7CCA32E523D4782@MN2PR02MB6863.namprd02.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=19c3f093-5c0d-49d8-be15-dbd02ca08b56;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-04T05:22:04Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS2PR21MB4868:EE_|DS4PR21MB6284:EE_
x-ms-publictraffictype: Email
client-request-id: a8b9825c-b1a0-40dd-a542-d14b29193c69
request-id: 89d72e0c-8a9d-44da-b48e-08df51c9e2df
x-ms-office365-filtering-correlation-id: 89d72e0c-8a9d-44da-b48e-08df51c9e2df
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|10070799003|7416014|376014|22082099003|18002099003|921020|38070700021|56012099006|261026121527099003|7146999003|261026140227099003|261102123227099003|261028144727099003|261021121427099003|10067099003|261022105027099003|261009223027099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info:
 xENZ44SFJlClq8WxUHA3uBmlsXodMq7vKkmh+HPGJpCFcvFf2Mkv50aOPxJfhTjWGTPYHqMdLG1cDB9og/N6G/fKjQndkuRDbpO7QOQdHnDcNIz7uqfiU1ZH95sBYhsimpg8/mvMGKywedIFCSL1AD89NWAInzAGSJvI0PTZQHzxBdMl82eWb+QdMTZrJfnU+7I2GYNcs8QpcLwtTOA1XqBg69CUlVQ2MVcvf3ZwmpVMoEIvYuxnCyPAgV1kodOqR5G7MyrwuQAU85fpil5/OKZIpzuisR4HkG82K6DNDuGr+lCdGkw1qV99XbnXbcEsy9eClg8vbqG/KWfdsjMXFqtyaFWWUZptk+y9OT/wXUnOnOBd9yM10dV8V1sGi5MHTbmlfBu49jvKLNAyN3fqli0oYkqtUEg5/dz7FU55jO130G3PZUJLrQ4ezPl2Emqe7TWAZuyOnyAgAfywJJw5OpGZrPVg5H1Xw8Sa9h8dHsWnpT9DcTHDimP79JfFR+7t88af4PtQWTfB7egrsBL9E77zkltTCrAZSUQ7JGI0XnWk9/uLDlaGrE01FU7ZyBoXZd1krzbWQfKjA0FrLjiKIny0U8hTzZEvRcpJeuh0dfjDeAGoU65/7rQ3+s2kj5XYeZ+o3ABdxhlhNFTPD8/egSJEjQTlhEVHqkm8jOifPE2+qNOmJAYbnT4WzGNQu+5gZICt793ETRxjfA46/us8fl20Qu6I/fu6lzMYfzo+jYj8RPste3yc5vNylaLh8emY
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(7416014)(376014)(22082099003)(18002099003)(921020)(38070700021)(56012099006)(261026121527099003)(7146999003)(261026140227099003)(261102123227099003)(261028144727099003)(261021121427099003)(10067099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?E2PMypL0DSGfVyc1TNt3aZ4ZEe5qMT7Mm4STQaUFAl63DJroXrieCPOZfY4X?=
 =?us-ascii?Q?TO8SJXwGb53jeCfUfYlJ/buurlYPy4LzFj9nfNW3HWFBs5lW4OJC8Ccl5MfY?=
 =?us-ascii?Q?lDn9QBxiUJiBcZSm30mnxMVGN0r0S+Ne6Whmub9Dr0tpY/uStRaegCfgPU9Q?=
 =?us-ascii?Q?BHiSrYvuR179Cx5SZ+oDPLV6ZMvYKDPFyOWbcjf5fw/s5mqqfs+DwDNJ7lVV?=
 =?us-ascii?Q?WTL0Dbqx7iDHfKoMi3pOSePHreA+8yYxzEBFiVQMzKL94JLqUC0F4BOLFf7e?=
 =?us-ascii?Q?J9oLvkE68BQkdn0nS46RLF39HaAv3BhrVHhkLRqubVVMjlg8SyDQuTE++ATf?=
 =?us-ascii?Q?1MWrQFZ8UQ1l7PRhV6FWF9AgMT82VEndvPeTN10aIh8E5zPBoi8R7Yl6O+5d?=
 =?us-ascii?Q?Om9jduOWnjp6jz8g6fsTNpckQilkv8XJymLwOb2LWUX3wR9uStAbFBQPS6uG?=
 =?us-ascii?Q?uOHwBwNWPXFJiDD2zrdbLEm1t4gI+Q1WQLhW7J77nqPlatqv87dlGO+7iqJ0?=
 =?us-ascii?Q?rmMHQRzrdKaofI3Qk4OHGXrMr/8bawKugaCe1K7mnnD/Tj1sBe30xbecjiX1?=
 =?us-ascii?Q?tTSxB3Tzu/uWjKYOmEWqyN1KDdNFswON6dQLt0TbEY1qushvbjqKnk/aRD80?=
 =?us-ascii?Q?MNtU/rN94F6yj+XDXakFUHcWc+w4cJrOGkzq7BdF2NlbDmdr2XQ9eG5u0EkA?=
 =?us-ascii?Q?FtkpbLThGI43kg1t4Zy0J4MOnMr4ifsYTolnvqmGtTkJXZnuaLiFni+UeZM2?=
 =?us-ascii?Q?MVrmZl1l/mlmq8zil3EtIVobyUXVWSScDGW8Dn7Ba6dlJYac48crbk8JCPRv?=
 =?us-ascii?Q?6gvLsqbsd4caQsWbs4Bioq52HYrqWacjMkyRXeMwrmxAmjyXIQtRT2fsVKQ7?=
 =?us-ascii?Q?e8qwrvOvTQxJg7DDKkhY5W/u3IfORWEnKbKTspEr59KcSI4C5NLk6YVqvE3+?=
 =?us-ascii?Q?jzGCfGWOy6YbP/FIh2yNbVFMxau9ESrhQ7lgQ6qojsTk5w27p1a5oGqRNqTV?=
 =?us-ascii?Q?PMZfeVOwQzrhRUG17RDV9aZm2dETPTdqPq+8A8z4JQ4Uw5fkqKezn96DnCf9?=
 =?us-ascii?Q?gITZewqVtBefjFIYSRcOy0QcDGYAd86fTi7bsUyOJ/DXr8gMxRcpqgeN3TR8?=
 =?us-ascii?Q?6648N577Qgc0UOGH6gDUlu7+T2Ffv1JMrms6rTe0TZYO844Cs+Rg8oP+7Bm5?=
 =?us-ascii?Q?JxSboiojCZLTSe9Q3iJHBH17dO1bfyKUR7AlX7IVJfjTF8aCK6GKGkPbsLRc?=
 =?us-ascii?Q?CUaMf/PjGfdplym3XS+kKqsKikzR/6IvSXiZKl+eel6UVAjC031NudNTVnIv?=
 =?us-ascii?Q?bpsmGKX9SbRcIkJyo3KdK5uk8fgrj4wnZLQNJtGNXoeHV1DWGW6Ca5XATQqJ?=
 =?us-ascii?Q?el7OiF0TJNfrqdsELK2DhKYQ9BarAZbIEH7q4exYcl7ycROz+V3NPT6Zd3kl?=
 =?us-ascii?Q?amceSYmBAZCvTev+4j01PpTQyhZr3lOt7Z09HNcE/Z4sYDdTFGZY18EZso5r?=
 =?us-ascii?Q?uK1SRKG+fZyPhle745hxqSKqwn/TVTfNgSJ+xpZl0fzHzPRtulMZOctMdvC6?=
 =?us-ascii?Q?F+L61QqWOdBDXxo80oNI/F+NdM9hqxBYiuZQCcZRxZZwH321slOHjvKhYyyf?=
 =?us-ascii?Q?thW28Z//I+6OsfIY1YnLuTQPNJoC+z41VdUHJFceRaWI4Scji2imNZQMTfoq?=
 =?us-ascii?Q?Waki8pZw545SYpniRBL+a5tVmdJER4zOpB4zHrKXpgpVdL0a8DVNp8bwcIHt?=
 =?us-ascii?Q?Olh72cQIthQvRoy8ZNjdnCDp8lUPHUA1uJMQL/TiD7Q3Ztadr9tr?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 89d72e0c-8a9d-44da-b48e-08df51c9e2df
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 05:46:04.5895
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Li2lNfUe/+4DU2DnbMWj0UnbRKgaMqJBaBPUTuVt4d4lopcXtVJopHNrO7hEExPe7V8jUgirHZYr6IS8+O0H4A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR21MB6284

> From: Michael Kelley <mhklinux@outlook.com>
> Sent: Friday, November 20, 2026 9:41 AM
>  ...
Hi Michael, sorry for the late reply!

> In addition to hv_read_config_block(), hv_write_config_block(), and
> hv_register_block_invalidate(), there are two other functions in
> pci-hyperv.c that do the same mapping of a struct pci_dev to a
> struct hv_pcibus_device:
>=20
> 	hv_irq_retarget_interrupt()
> 	hv_compose_msi_msg()
>=20
> Also, hv_pcifront_read_config() and hv_pcifront_write_config()
> do the same thing, but starting with a struct pci_bus instead of
> a struct pci_dev. Maybe hv_pci_dev_to_hbus() should become
> hv_pci_bus_to_hbus(), and callers can pass pdev->bus as the
> first argument if need be.

Good suggestion! Will make a v2.

> Finally, there's hv_pci_reset_device(), which currently does the
> same sysdata container_of() trick, but based on the bridge. Even
> so, the struct pci_dev as also available, so hv_pci_reset_device()
> could use hv_pci_dev_to_hbus().

I agree, but so far hv_pci_reset_device() is only in the PCI tree's=20
"next" branch and is not in the "for-linus" branch. I suppose this
patch should be based on "for-linus", and should go in the mainline
first as part of v7.4;   v7.5-rc1 should have hv_pci_reset_device(),
and I can post a follow-up patch for it.

> This a long way of saying that there's a consistency argument
> for using hv_pci_dev_to_hbus() [or hv_pci_bus_to_hbus()]
> throughout pci-hyperv.c instead of just on the hvpci_block_ops
> functions.

This patch is tagged for stable, so I hope the patch can be as
small as possible, but maybe I can make 2 patches: #1 only
changes the hvpci_block_ops and is tagged for stable; #2 only
changes the other functions and is not tagged for stable.
=20
> Separately, it seems a bit fragile for this mapping to depend
> on the sysdata memory being allocated as part of the struct
> hv_pcibus_device (vs. a dynamic allocation, for example). Of
> course, that's the current code, and it works. But I'm
> trying to think through whether there's a better way to do
> the mapping. Just my random musings and not something
> that needs to be covered in this patch ....
>=20
> Michael

It looks like it's a standard practice to pass a private pointer to
bridge->sysdata, and later when we have a pci_bus pointer,
we can get the private pointer via pci_bus->sysdata, and use
it. This doesn't look fragile to me.

I checked=20
    grep 'bridge->sysdata =3D ' drivers/pci/ -nr
and found a lot of drivers following the same pattern.

Thanks,
Dexuan
