Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798005270;
	b=IICFLLSmbQAREJJCQclxYIzR7r4K7LTVmlrxcl12NDDVeNVv4RQXbD3q9ctPOiuu78C5
	 AGbWkCsnefdQeb5Box+n6TuVJv+GrQ8fphk++X+TLGpZJcDC358uBxnl9z46P1aUg5FaQ
	 Y1JtxGy4Pt+K/ADYyRvijnYWgnS/kuzW0+z4wdLv3fmIhrD+Lw4TiVkBjbc6i06DoVAR+
	 QSfrUkX1JzsChHekI77PUjVIATgkLas1xahT4geheC9nQbQtlySOU3ZdfdoAAo6rmHkoN
	 FDdd1muwwi/WbQiYs/XuPqFVcNVUR+NMb6vzbIBxxYDWPPi0hUq/IpYdNSrCU7ZG6RQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005270;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=NvMQ1KTduzV5uNm98mB4RnlHdOdNqBK/wKiuKdeGAE0=;
	b=V6WKi/5MZ+6xXT0tbTaLhg/JkMJWViRcatJqYk6pzvisgpYCA4cyqpQkX5fEhwZNJyup
	 4nYpF+bNJZIocyWWgXICS5CESQNKQ5if9ctgdVFfPEBZe5yd9bGEGhlce83+vC9GtuQzr
	 N4EIvEy6tYaA3PSCXbX0K0aybZ3fTQvgJC7e0QM6yG+0z5om4uQeHlbYxZKtOVDBRQhiW
	 zUO4egmyTLJ4mL5c//dG/iChi1UdAxg/jTZbk9LwtOtY/cEQcRPlK+n2sZw6fR/+B1cr5
	 cBJrxSkSI2I/AOXX6p5nk2HA1ComKCHpRl6lCk6xuQfcleDqTFIo2Udct5h006+Wm1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=N+XOuL0A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.82
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023082.outbound.protection.outlook.com [40.107.44.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C9C606A31A;
	Wed, 23 Dec 2026 05:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=N+XOuL0A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WEPnLMeWjNURLdIY5knHGq/57CSb+leNhHpNXpVf43fJ6CI5NxlhNQhwgV+/+ICzlGf+vyOqSeGp6Z9D39ej6rIIRv1ySEqgKtP/DoCDmAeIdHjxl2fgcQ+tURSrjfuZi2pMdwXBQzSXBF647nCC2B8o0TxsBd0T9OojTgS2Nv6lr+vlvdBiixaLpMDuUAgBwzfQgElbHSYhozlSLwyRXPZ9eROxlO/gG7Cge++rE84t2UQgNCcNIzgSnOa73/kRpUKMKJft3NlC9Ql7nkj+6teVmreX2AWkddeUEv30rQ4NiFnDSxDhMyY2tfXFn80CwRBS3s6l3/lx0xfqdEwn7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=NvMQ1KTduzV5uNm98mB4RnlHdOdNqBK/wKiuKdeGAE0=;
 b=qWhrM2pxlxKm9N0ACaE8/1FdD5DUBIRvy4yudYtlURA0RSkgax4fHmdlnlwKNSsDGjwqiAY5ogjYmSBJDUnYnUv+A7FhhtVVpBRzg+DkjYY7jo+ysN1668MIHFYyKRsT0v8P8U7kxuaTmBT8Qo3TrRcDDSiDiJnImSf5/iLh2GP+TsmeflksoMvnX884KVPHvJjcv79uBcnnwIJ93T7X4Lqr1KUMxPZgx3G7AncCnuWmXBFS3yihz1Fi3pmNGh6DQvCEXmth0s/zbOo4ZSZH6C9y9cuEpskNckWJ8u2dCqYZKB3oWjT451gRBFLBrM2yA0rZtR0SSjNe016SVz8kjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NvMQ1KTduzV5uNm98mB4RnlHdOdNqBK/wKiuKdeGAE0=;
 b=N+XOuL0A0N2qQysJLgzkP1hjB3NjUPQx2uQ7pifcBB26FTq7xXMQUL6p0R/B1kN304TivisaP3MfHQ4hSXaSmXNycVhheWXYMjb1MGlIPZJbnarLZuD8q7GfpmyPlC4eiqoKYVMgER2cOoAArLK3/LsPWaOl7uSYICzTE1bSziI=
Received: from KUXP153MB1681.APCP153.PROD.OUTLOOK.COM (2603:1096:d10:aa::17)
 by KUYP153MB2071.APCP153.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 23 Dec 2026
 05:54:23 +0000
Received: from KUXP153MB1681.APCP153.PROD.OUTLOOK.COM
 ([fe80::87dd:abc8:668a:476e]) by KUXP153MB1681.APCP153.PROD.OUTLOOK.COM
 ([fe80::87dd:abc8:668a:476e%6]) with mapi id 15.21.0779.002; Wed, 23 Dec 2026
 05:54:23 +0000
From: Ankit Patodiya <Ankit.Patodiya@microsoft.com>
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>
CC: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <DECUI@microsoft.com>, Stanislav Fomichev <sdf@fomichev.me>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Eric Dumazet
	<edumazet@kernel.org>, "David S. Miller" <davem@davemloft.net>, Simon Horman
	<horms@kernel.org>, Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [BUG] hv_netvsc: self-deadlock in netvsc_register_vf() moving VF to
 another netns under the netdev instance lock
Thread-Topic: [BUG] hv_netvsc: self-deadlock in netvsc_register_vf() moving VF
 to another netns under the netdev instance lock
Thread-Index: AQHdkqIPTzAUAwzyIUuPzyvAs8/R6w==
Date: Wed, 23 Dec 2026 05:54:23 +0000
Message-ID:
 <KUXP153MB1681625CD857F69E50F6F78B8927A@KUXP153MB1681.APCP153.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: KUXP153MB1681:EE_|KUYP153MB2071:EE_
x-ms-publictraffictype: Email
client-request-id: e0d6307e-2450-4e53-8483-dd15f2b09423
request-id: 7113daf8-ddd6-4916-6ce4-08df60b931f9
x-ms-office365-filtering-correlation-id: 7113daf8-ddd6-4916-6ce4-08df60b931f9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|6049299003|366016|18002099003|261022075727099003|261021135927099003|10067099003|7146999003|38070700021|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|261026121527099003|261026140227099003|261022115727099003|261022105027099003|6133799003|11063799006|56012099006|4053099003|3023799007;
x-microsoft-antispam-message-info:
 FldRqtUC5PT+mxMgkHLC8kpu4/jo9jnEfi/tXYFUryOaMbWY+Cg4jgTdj4ceDVhaAien/7BFwEs2Vcmsi8rhmHD0DjRJerpYvkit58g+AahenVne0fXCc2rMb4mjUD1j9+mDNzrBF/PO3B/hefC1s+Z5k173ia0H3khe7hmhb3Z7jfudXfZcW9MJAok39q5cncUfagnkGiI1NqMQ++8Hw+vlsel19+3PpO5IyBdw+e/MLWiMLV1IIy/zIavvwWWJ6Ev+7StwURkm4XgXBTPADinDwadzbWCkb6U9Zcq/R2FuW6m4BW+uUMxN3xTy75aI0JFqrOGsHmGp+DOqpGeJpzjsJSyTjKso7+9jdWpjppUR3l8MZaFxzoFpfwVcR23RpiwAxWDmkAe3wbkvOzR9jyadMyyX3sFePyWbHdF9vTZRH+QK6d7BQB9udzSEVg782LRHTDVUgH7mHPk0kxVE4WSk2HB0g0CpoJh1ep0tNrn69z4bykPkVxecX8YvKGHfxH307NWLSpFKtK/YXPBmfJipSdFNaZFKJlESQ0FTkEp4I6i/oaubfBuzEwIxiCq+6JKedzeNrrjs32XQ0PhBkQ0E5V90+cTfCs9zwgFOUvAN8mNum6Al3ARsWtCQTV2cybjNQmviA755xKZ/KLUsYu+y9C4mmvhsGAPW48OmmbbQqFiukgtfK+uiVjzbYTs9N0qvxln2CNnZjJ7BXtgPxDaYcuMFAGSZpTWcBS7iGt8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(6049299003)(366016)(18002099003)(261022075727099003)(261021135927099003)(10067099003)(7146999003)(38070700021)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(261026121527099003)(261026140227099003)(261022115727099003)(261022105027099003)(6133799003)(11063799006)(56012099006)(4053099003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?mVYW+MxUrbspfEmLa4EHeHiQpMmY4oYA/9FfT+pHUeGSNIw27rTyEMD+kTqR?=
 =?us-ascii?Q?nMp4QdvUnml+AFcB+M9QbaLCjlEVSD6CoFXGR5b6e0dh26+GX7o2iW+qqVgx?=
 =?us-ascii?Q?6lEuG4w3yeJdwiqCYvDJbGnwFBIGXtXkZ95Iuf059+TdqSde63ojz3aH0CKf?=
 =?us-ascii?Q?jxjLljLoTvRtf0SUAsfwmoWprZW559s9Y1Yg2sg4RqKKzqpJbGBcM4RM4sat?=
 =?us-ascii?Q?0iu2wuJ3WqUadAaDsIS4JzMitQ/ZEae00Kt+38waBOOPqx8VcMVMKHvqC4vr?=
 =?us-ascii?Q?JkPKT/17MIAWIWnJZYO6/PMJWP6DOkE/yFHBF9Gda4QC5SIYs3wS9Dt8ogQC?=
 =?us-ascii?Q?rVJZpwVF2dBVHtsOkbMPauN93HNcx50KiAV9v8KHSSDYoIhQul9gL6O3qmzw?=
 =?us-ascii?Q?xeIZR3uBdH/nqWrAsGCrwFpnHr+/U/MmRM0Yu9sksEvOvHOnMNIgPYyYqkj3?=
 =?us-ascii?Q?UiopnIQqGmUfe2w55PoH27/Iyk4ADcKsFFYR9iPqOAURAgAR9nVL1QsBBJCq?=
 =?us-ascii?Q?c9MVjr6bekaAAkaoN/HMOrUgIxhOXsF1rf9Ry12KYu08psJc1v4eryaxCBIu?=
 =?us-ascii?Q?SvzQkO1mIQPwkKUc9yumS1iSksivOOHe0JVpQMWXjQHDATTi7wfsawrx0aVS?=
 =?us-ascii?Q?/wRCTpOKa3L/yEJ0u4RvKIbXCdrOjiFH3BqxAhficKkqU9/VNzIh6E4tcfTX?=
 =?us-ascii?Q?t9pL42JEymc6T/eTb6iUdJBUsTMvgIiGeIBMBCMQqTRjFAG1ZFwKnhC1EzI9?=
 =?us-ascii?Q?4pcZqqP9L6WEo7YlCfrxOJ8onIb6lPF23zuMtAHyZSnSuJQT/vOHNjTvCb0B?=
 =?us-ascii?Q?eRa+Q0IOORxxc2u347UbY1gT6e6g4pFTdIIhrdsrjXPCxrtXx3K/jOPSEuYz?=
 =?us-ascii?Q?9LKQHUgkQnIRspY20yA9RjzBJIpkiFm4c3pN7z/FJQLupZVjroJHDwu4JlnF?=
 =?us-ascii?Q?msjRltHyyUTQm6BTWXgUfad5OsveINUjGufR+7Q8koOcJ/gBkB3c1/bmPXTH?=
 =?us-ascii?Q?bwSjGrEe8Zy3YsvaSu8flgI6BHgN1xN7yTyE0lxBvhOkGz7kaCpKtN35BDMo?=
 =?us-ascii?Q?CIVW3AiCF4cfwWQ1WEm/+8ajgdD4fDrfj5kYe5Xks+9AoApvcnqQbnypwvjj?=
 =?us-ascii?Q?oXmUijK/jiYhsi3U2iDxhbwepwF+aL15QOBHN3H6LPfk0gKVNYzYuZlP/6mR?=
 =?us-ascii?Q?N6VV0DX8Vp9y/VFeFd6dJ24rWXguhsinb4dsOabZXrz8P17w7w2oMyDKHmF4?=
 =?us-ascii?Q?iCqmHA007KWtnQAP1BNvyhAIee7VYCkmYr8BIdM6bZLcf9Aljg5Gqz6RG2ll?=
 =?us-ascii?Q?WP3FsVx2hvWxsW9sEmOBQGdjPmWOwPP/I17Y53fXL1zpYAo9oewYqmUkSw4A?=
 =?us-ascii?Q?W82CkGckdNkePF7S2FbgCceBrOyTirz4ofkZJhMovmBQGOPuGNsOjGzy0qBa?=
 =?us-ascii?Q?UDvN4s6fr3ulLFpyhQXQzlr0KsqXcDJWDM41zKo1dEBMpcYDgX4CCuD80CV8?=
 =?us-ascii?Q?JMd2+m/Mv9kvcmWHbFgp1YgHErEboRKbEYgMZgyzx2qkHyfVuP5ydit16aFy?=
 =?us-ascii?Q?bjCjAlAUK1M/ZYGkfreHPKqCPiJuxcVDYNZSfZf0gwIVZIkrFaeZ3AXoaizZ?=
 =?us-ascii?Q?sML3rKWf9JrTvBrto5V0zol8pt3Qhld88QZ4v946Wyc72LY6cLv9ApWbzB1P?=
 =?us-ascii?Q?RSPPKl2FgHXKq4dTOasvmRwoltb99Dwq0kOo0dIgGOsyMVMvKGSnwqzbwNmt?=
 =?us-ascii?Q?dL9djr1PUA=3D=3D?=
Content-Type: multipart/mixed;
	boundary="_002_KUXP153MB1681625CD857F69E50F6F78B8927AKUXP153MB1681APCP_"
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
X-MS-Exchange-CrossTenant-AuthSource: KUXP153MB1681.APCP153.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 7113daf8-ddd6-4916-6ce4-08df60b931f9
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 05:54:23.3067
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uJfUeoO79BPs36Wm6xAUY4Ijm1FERDXtFATVGIf7vmhP2/G1PRqXQuZyLHc/YYwtCsOMg5KFzvidGzv7S/+Vfw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYP153MB2071

--_002_KUXP153MB1681625CD857F69E50F6F78B8927AKUXP153MB1681APCP_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi,=0A=
=0A=
On a Hyper-V/Azure guest, hv_netvsc deadlocks when a VF registers while=0A=
its synthetic netvsc device is in a different network namespace than the=0A=
VF. The VF's registering thread blocks on its own netdev instance lock=0A=
while holding RTNL, so every later RTNL user hangs. Only a reboot=0A=
recovers the VM.=0A=
=0A=
It reproduces with both mana and mlx5 VFs, on 6.18.57 and 6.18.68=0A=
(Azure Linux 3 kernel-hwe builds). The same steps pass on 6.12.87. The=0A=
code involved in netvsc_register_vf() and net/core/dev.c is unchanged in=0A=
current mainline, but I have not run a mainline build.=0A=
=0A=
In production, the corresponding VF remove/re-add occurs during host=0A=
live migration.=0A=
=0A=
Setup=0A=
-----=0A=
=0A=
- Azure VM with two accelerated-networking NICs (eth0, eth1).=0A=
- eth1 is moved into another netns. Its VF follows it via vfns_work.=0A=
- Anything that makes eth1's VF register again then hangs: the VF=0A=
  remove/add during live migration, or a PCI unbind/bind.=0A=
=0A=
Reproducer (plain Azure VM, about 15 minutes)=0A=
---------------------------------------------=0A=
=0A=
1. Create a VM with two accelerated NICs from the public Azure Linux 3=0A=
   image (we used Standard_D2ds_v5, which gets mana VFs):=0A=
=0A=
  RG=3Dnetvsc-repro=0A=
  LOCATION=3Deastus2=0A=
  az group create -n $RG -l $LOCATION=0A=
  az network vnet create -g $RG -n vnet --address-prefixes 10.60.0.0/16 \=
=0A=
      --subnet-name s1 --subnet-prefixes 10.60.1.0/24=0A=
  az network public-ip create -g $RG -n pip --sku Standard=0A=
  az network nic create -g $RG -n nic0 --vnet-name vnet --subnet s1 \=0A=
      --accelerated-networking true --public-ip-address pip=0A=
  az network nic create -g $RG -n nic1 --vnet-name vnet --subnet s1 \=0A=
      --accelerated-networking true=0A=
  az vm create -g $RG -n vm --size Standard_D2ds_v5 --nics nic0 nic1 \=0A=
      --image MicrosoftCBLMariner:azure-linux-3:azure-linux-3-gen2:latest \=
=0A=
      --admin-username azureuser --generate-ssh-keys=0A=
  az vm boot-diagnostics enable -g $RG -n vm   # serial console log=0A=
=0A=
   Allow SSH from your address if you need remote access to install the=0A=
   test kernel. The hang can be diagnosed from the boot-diagnostics serial=
=0A=
   log even after new SSH logins stop working.=0A=
=0A=
2. Install and boot the kernel under test:=0A=
=0A=
  sudo tdnf -y install kernel-hwe-6.18.57.1-1.azl3=0A=
  sudo sed -i '/^GRUB_DEFAULT=3D/d' /etc/default/grub=0A=
  echo GRUB_DEFAULT=3Dsaved | sudo tee -a /etc/default/grub=0A=
  sudo grub2-mkconfig -o /boot/grub2/grub.cfg=0A=
  sudo grub2-set-default "AzureLinux GNU/Linux, with Linux 6.18.57.1-1.azl3=
"=0A=
  sudo reboot=0A=
=0A=
   For the passing control, install kernel-hwe-6.12.87.1-1.azl3 and=0A=
   select "AzureLinux GNU/Linux, with Linux 6.12.87.1-1.azl3" instead.=0A=
=0A=
3. Run as root:=0A=
=0A=
  sysctl -w kernel.hung_task_timeout_secs=3D30=0A=
  MAC=3D$(cat /sys/class/net/eth1/address)=0A=
  VF=3D$(for d in /sys/class/net/*; do [ "${d##*/}" !=3D eth1 ] && \=0A=
       [ -e $d/device/driver ] && [ "$(cat $d/address)" =3D "$MAC" ] && \=
=0A=
       echo ${d##*/}; done | head -1)=0A=
  PCI=3D$(basename $(readlink -f /sys/class/net/$VF/device))=0A=
  DRV=3D$(basename $(readlink -f /sys/class/net/$VF/device/driver))=0A=
  ip netns add ns1=0A=
  ip link set eth1 netns ns1                 # VF follows via vfns_work=0A=
  echo $PCI > /sys/bus/pci/drivers/$DRV/unbind=0A=
  echo $PCI > /sys/bus/pci/drivers/$DRV/bind  # never returns on 6.18=0A=
=0A=
   Run the bind detached and log dmesg to a file: new SSH logins hang=0A=
   once RTNL is stuck. Read the trace from the serial console log.=0A=
=0A=
   With mana, one PCI device serves all ports, so the rebind=0A=
   re-registers both. The eth0 port (init_net) pairs normally; the eth1=0A=
   port (ns1) deadlocks. With mlx5, each NIC has its own VF device.=0A=
=0A=
Results=0A=
=0A=
  Kernel      VF driver   eth1 moved to ns1   Result=0A=
  6.12.87.1   mana        yes                 OK, "VF moved to namespace"=
=0A=
  6.18.57.1   mana        no                  OK, both VFs rejoin=0A=
  6.18.57.1   mana        yes                 hang=0A=
  6.18.68.1   mana        yes                 hang, same trace=0A=
  6.18.57.1   mlx5        yes                 hang (2 of 2 VMs)=0A=
=0A=
Call chain=0A=
----------=0A=
=0A=
  mana_probe() / mlx5e_probe()=0A=
    register_netdev()                       rtnl_lock()=0A=
      register_netdevice()=0A=
        netdev_lock_ops(dev)                <- lock #1 on the VF=0A=
        call_netdevice_notifiers(NETDEV_REGISTER, dev)=0A=
          netvsc_netdev_event()=0A=
            netvsc_register_vf(vf, VF_REG_IN_NOTIFIER)=0A=
              /* ndev and vf are in different netns */=0A=
              dev_change_net_namespace(vf, dev_net(ndev), "eth%d")=0A=
                __dev_change_net_namespace()=0A=
                  netdev_lock_ops(dev)      <- same lock again: deadlock=0A=
=0A=
netdev_lock_ops() only takes the lock when netdev_need_ops_lock() is true=
=0A=
(queue_mgmt_ops / request_ops_lock / shaper ops), which is the case for=0A=
mlx5e and mana. That is why this did not show up with older VF drivers=0A=
or before the instance lock was taken around the REGISTER notifier.=0A=
=0A=
There is no variant of __dev_change_net_namespace() that expects the=0A=
instance lock to be held already, so the notifier cannot do the move=0A=
inline any more.=0A=
=0A=
Hung task output=0A=
----------------=0A=
=0A=
6.18.68.1, mana VF, plain Azure VM:=0A=
=0A=
INFO: task kworker/0:1:12 blocked for more than 30 seconds.=0A=
      Not tainted 6.18.68.1-1.azl3 #1=0A=
task:kworker/0:1     state:D stack:0     pid:12    tgid:12    ppid:2=0A=
Workqueue: events work_for_cpu_fn=0A=
Call Trace:=0A=
 <TASK>=0A=
 __schedule+0x467/0x16d0=0A=
 schedule+0x2b/0xb0=0A=
 schedule_preempt_disabled+0x19/0x30=0A=
 __mutex_lock.constprop.0+0x549/0xa00=0A=
 __mutex_lock_slowpath+0x13/0x20=0A=
 mutex_lock+0x39/0x50=0A=
 __dev_change_net_namespace+0x22a/0xd50=0A=
 ? get_netvsc_byslot+0xdf/0x1d0=0A=
 dev_change_net_namespace+0x17/0x20=0A=
 netvsc_register_vf+0x77/0x1e0=0A=
 netvsc_netdev_event+0x181/0x250=0A=
 notifier_call_chain+0x56/0x110=0A=
 raw_notifier_call_chain+0x1a/0x20=0A=
 call_netdevice_notifiers_info+0x54/0x90=0A=
 register_netdevice+0x704/0x8d0=0A=
 register_netdev+0x22/0x40=0A=
 mana_probe+0x656/0x950=0A=
 mana_gd_probe+0x330/0x400=0A=
 local_pci_probe+0x4b/0xa0=0A=
 work_for_cpu_fn+0x1e/0x30=0A=
 process_one_work+0x19b/0x3c0=0A=
 worker_thread+0x1a3/0x320=0A=
 kthread+0x111/0x250=0A=
 ret_from_fork+0x217/0x240=0A=
 ret_from_fork_asm+0x1a/0x30=0A=
 </TASK>=0A=
INFO: task kworker/0:1:12 is blocked on a mutex likely owned by task=0A=
kworker/0:1:12.=0A=
=0A=
With mlx5 the stack is identical from register_netdev() up, with=0A=
mlx5e_probe() / auxiliary_bus_probe() / probe_one() below it.=0A=
=0A=
Other tasks (udev-worker, hypervkvpd, sshd, sudo, ipv6_addrconf) then block=
=0A=
in rtnl_lock() behind it.=0A=
=0A=
Suspected cause=0A=
---------------=0A=
=0A=
Exposed by:=0A=
  4c975fd70002 ("net: hold instance lock during NETDEV_REGISTER/UP")=0A=
=0A=
The inline move in netvsc_register_vf() dates from:=0A=
  c0a41b887ce6 ("hv_netvsc: move VF to same namespace as netvsc device")=0A=
=0A=
Same class of problem fixed elsewhere:=0A=
  3ec523304976 ("hv_netvsc: fix potential deadlock in netvsc_vf_setxdp()")=
=0A=
  b84c5632c7b3 ("net: net_failover: Fix the deadlock in slave register")=0A=
=0A=
33caa208dba6 ("hv_netvsc: Fix panic during namespace deletion with VF")=0A=
already moved the synthetic-NIC-triggered VF move to=0A=
vfns_work, but the move done from netvsc_register_vf() in the VF's own=0A=
NETDEV_REGISTER is still inline.=0A=
=0A=
Possible fix=0A=
------------=0A=
=0A=
Do not move the VF from inside its NETDEV_REGISTER notifier. Return=0A=
NOTIFY_DONE and defer the move to a work item (as vfns_work does), then=0A=
let the existing re-registration path finish the VF setup in the right=0A=
namespace. The existing netvsc_event_set_vf_ns() can't be reused as is,=0A=
because it reads ndev_ctx->vf_netdev, which is not set yet at this=0A=
point; the work item would need a reference to the pending VF or a=0A=
lookup by serial/slot.=0A=
=0A=
Happy to test patches.=0A=
=0A=
Thanks,=0A=
Ankit Patodiya=0A=

--_002_KUXP153MB1681625CD857F69E50F6F78B8927AKUXP153MB1681APCP_
Content-Type: text/plain; name="hv-netvsc-mana-hung-task-traces.txt"
Content-Description: hv-netvsc-mana-hung-task-traces.txt
Content-Disposition: attachment;
	filename="hv-netvsc-mana-hung-task-traces.txt"; size=1701;
	creation-date="Wed, 23 Dec 2026 05:54:23 GMT";
	modification-date="Wed, 23 Dec 2026 05:54:23 GMT"
Content-Transfer-Encoding: base64

QXp1cmUgTGludXggMyBtYXJrZXRwbGFjZSBWTSB3aXRoIE1BTkEgYWNjZWxlcmF0ZWQgbmV0d29y
a2luZy4NClNlbGVjdGVkIGh1bmctdGFzayBvdXRwdXQgZnJvbSB0aGUgZ3Vlc3Qgc2VyaWFsIGNv
bnNvbGUuIFRpbWVzdGFtcHMgYW5kDQp1bnJlbGF0ZWQgc3RhY2sgZnJhbWVzIGFyZSBvbWl0dGVk
Lg0KDQo2LjE4LjU3LjEtMS5hemwzDQotLS0tLS0tLS0tLS0tLS0tDQpJTkZPOiB0YXNrIGt3b3Jr
ZXIvMDowOjkgYmxvY2tlZCBmb3IgbW9yZSB0aGFuIDMwIHNlY29uZHMuDQogICAgICBOb3QgdGFp
bnRlZCA2LjE4LjU3LjEtMS5hemwzICMxDQpXb3JrcXVldWU6IGV2ZW50cyB3b3JrX2Zvcl9jcHVf
Zm4NCkNhbGwgVHJhY2U6DQogX19tdXRleF9sb2NrLmNvbnN0cHJvcC4wKzB4NTQ1LzB4OWYwDQog
X19tdXRleF9sb2NrX3Nsb3dwYXRoKzB4MTMvMHgyMA0KIG11dGV4X2xvY2srMHgzOS8weDUwDQog
X19kZXZfY2hhbmdlX25ldF9uYW1lc3BhY2UrMHgyMmEvMHhkNTANCiBkZXZfY2hhbmdlX25ldF9u
YW1lc3BhY2UrMHgxNy8weDIwDQogbmV0dnNjX3JlZ2lzdGVyX3ZmKzB4NzcvMHgxZTANCiBuZXR2
c2NfbmV0ZGV2X2V2ZW50KzB4MTgxLzB4MjUwDQogbm90aWZpZXJfY2FsbF9jaGFpbisweDU2LzB4
MTEwDQogcmF3X25vdGlmaWVyX2NhbGxfY2hhaW4rMHgxYS8weDIwDQogY2FsbF9uZXRkZXZpY2Vf
bm90aWZpZXJzX2luZm8rMHg1NC8weDkwDQogcmVnaXN0ZXJfbmV0ZGV2aWNlKzB4NzA0LzB4OGQw
DQogcmVnaXN0ZXJfbmV0ZGV2KzB4MjIvMHg0MA0KIG1hbmFfcHJvYmUrMHg2MTMvMHg5MzANCiBt
YW5hX2dkX3Byb2JlKzB4MzMwLzB4NDAwDQogbG9jYWxfcGNpX3Byb2JlKzB4NGIvMHhhMA0KSU5G
TzogdGFzayBrd29ya2VyLzA6MDo5IGlzIGJsb2NrZWQgb24gYSBtdXRleCBsaWtlbHkgb3duZWQg
YnkgdGFzayBrd29ya2VyLzA6MDo5Lg0KDQo2LjE4LjY4LjEtMS5hemwzDQotLS0tLS0tLS0tLS0t
LS0tDQpJTkZPOiB0YXNrIGt3b3JrZXIvMDoxOjEyIGJsb2NrZWQgZm9yIG1vcmUgdGhhbiAzMCBz
ZWNvbmRzLg0KICAgICAgTm90IHRhaW50ZWQgNi4xOC42OC4xLTEuYXpsMyAjMQ0KV29ya3F1ZXVl
OiBldmVudHMgd29ya19mb3JfY3B1X2ZuDQpDYWxsIFRyYWNlOg0KIF9fbXV0ZXhfbG9jay5jb25z
dHByb3AuMCsweDU0OS8weGEwMA0KIF9fbXV0ZXhfbG9ja19zbG93cGF0aCsweDEzLzB4MjANCiBt
dXRleF9sb2NrKzB4MzkvMHg1MA0KIF9fZGV2X2NoYW5nZV9uZXRfbmFtZXNwYWNlKzB4MjJhLzB4
ZDUwDQogZGV2X2NoYW5nZV9uZXRfbmFtZXNwYWNlKzB4MTcvMHgyMA0KIG5ldHZzY19yZWdpc3Rl
cl92ZisweDc3LzB4MWUwDQogbmV0dnNjX25ldGRldl9ldmVudCsweDE4MS8weDI1MA0KIG5vdGlm
aWVyX2NhbGxfY2hhaW4rMHg1Ni8weDExMA0KIHJhd19ub3RpZmllcl9jYWxsX2NoYWluKzB4MWEv
MHgyMA0KIGNhbGxfbmV0ZGV2aWNlX25vdGlmaWVyc19pbmZvKzB4NTQvMHg5MA0KIHJlZ2lzdGVy
X25ldGRldmljZSsweDcwNC8weDhkMA0KIHJlZ2lzdGVyX25ldGRldisweDIyLzB4NDANCiBtYW5h
X3Byb2JlKzB4NjU2LzB4OTUwDQogbWFuYV9nZF9wcm9iZSsweDMzMC8weDQwMA0KIGxvY2FsX3Bj
aV9wcm9iZSsweDRiLzB4YTANCklORk86IHRhc2sga3dvcmtlci8wOjE6MTIgaXMgYmxvY2tlZCBv
biBhIG11dGV4IGxpa2VseSBvd25lZCBieSB0YXNrIGt3b3JrZXIvMDoxOjEyLg0K

--_002_KUXP153MB1681625CD857F69E50F6F78B8927AKUXP153MB1681APCP_--
