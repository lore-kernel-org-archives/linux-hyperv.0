Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531257;
	b=CyDk5Ort9EWPoVj5aE8BUHXTSsn3aAG4eMcjw3GJTtQbfgFdIR+15HjkRyxy/eeg7WdD
	 jzJF6b8pzQdKAXDiOQ3SCcyZIQ2TjCY+mGMC3t3xax/WuaGNb7QWOzPC4UTOIWXvfFlGf
	 L4H+g+DdznlIvG7zuXTqHhKG3XiSSGPUSFaPSFkuozYnOHfKtpJm4kGJWeTJkILlhEq8r
	 zcsZ1aXaRe8L16X8O2kCskxTG655kkWVabB4MJ613pti51tsUsWMUlp3Xewnragd2f137
	 6yVIQl6rlC7yL/3cwAHWPdZJu008beRUSwVBqfE97uEi1NJY1b7pp662h9V5DJxdjLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531257;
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
	bh=FdvsvzQ4LJ1T4dBCb9QB2RaJsVu/JdDl0LMScqzE+90=;
	b=0GRA8C/y9QsmhnHTCOftanlVupPeE7V4D0abuf1nXgDDxPbdVpSurVHOusWIcb8vwaXz
	 XptV/2r/oz+J3GcQv0PQa0sIwEC23wFgcfJjJ21a5RdyHYsFMLBh/0X82QD4d017i1Ytv
	 yhgfUgdERL7ixBggJx+M3ywGVO2E5L1BhD4zLJl4rYzoRH592u6Jt1gt6XVXH2wfZQ8zm
	 wWMM0Clet70J5bF7bzwvQZO++hYjmyGgPYacEmF5aq5nnfGsHEpq0uzthoCdKMiivavbw
	 bfMOiyzmAIctumEbHrFTNMp8zDAZDmoOXBUhls4zomWfTxJGJAo6Kh723xu74JUs10Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=GgNZN7Ci;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.4
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010004.outbound.protection.outlook.com [52.103.2.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DEC606A31D;
	Thu, 17 Dec 2026 18:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DEC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=GgNZN7Ci
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c35PPhv1ejAMUVwa+ZvkiB2kke/v8o59P8b3ywXKyp9Ug2gyeRWHVB49Ii1YrMSxCuGWdjL7AICOrEq8snOEwBUFbPxJmRXgVZ8WrjacfqakxnbTf2sq7Go6IcHyY6aEUK0KIcVnGmUrnVUKMQzO/kn84KXJ5VoRfU1z5xzYHBPM+J51io0O2+c1VHQfgdLSXC98SBnECaCrzgD5G6640FGy2Fds//cnW7TGvkt4UFuVgRT3vEk7a2/cl5mSiis1Yg0mv0vzQ2HVNG9uAFJl3OLIOs51aogKa3zdZ062zkC3H/rcHVXnaY3SUq5ERlLS9tR8oKo5ltHHQA6FXyCVlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FdvsvzQ4LJ1T4dBCb9QB2RaJsVu/JdDl0LMScqzE+90=;
 b=ctHQJHT/rWRjdgSXsBkRneBomvtGa/0htOqZpYktkn+7nBvfsSFJRnYhZU5o8wYrWux+fz7cdSl+CfjpTHATCxF0YAqQgFACOmu6pir0r9HGY3y5WW63kiMcKP0RXWo6XA2DINl4JGPPTNJeCE4fIwF3kwrU+o8wYmK2Xdyda2LPwUaFTmIQIXFHBRiPy4K6uahAgQMIyFlUCv4iudmiagIaxCRflA5Sr3VGSnwK652zYppM+AKsVE69d5tXVRVfd6Sa/SjMd9K8/lqGXqv+gf57OMqYPd8tt+bR91R3YOiQkEdiEmSPdwDYOOnFbEj894A6wK8OWRgZ5E1GuDe99Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FdvsvzQ4LJ1T4dBCb9QB2RaJsVu/JdDl0LMScqzE+90=;
 b=GgNZN7CitQas7w29J+/1Jht6HQ+5ciwSTJ8jOX5sabOELWW6Ny79ZAJnjFQJgGXxuGy+iRk5EBaKF+u4jrr2Y+ySLLUExSYdXTV1ML3X4jkA7ZBCxs51+Fg2BslMCVQ7CTCnEKgooPhe2GHebvQB8hJzLExwX/xyNpDubAZf2h9sOnSD9tCZ/vrpQI29942EgVWoShl2lOKTS7jAdOPBA9pGwHWngU3jdY6CaEMJkUI7S/NpRFfXVI+6ZDTr4peYVdoZT7MNFIOHzMYiK7teY+HbBcFYluy+XSj+/AviUhyGOdPzvbpvaJVFG0iTU+py9+2Ngf6CibthSgS8FUD/jw==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by CYYPR02MB9685.namprd02.prod.outlook.com (2603:10b6:930:c5::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 18:14:12 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 18:14:12 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Hardik Garg <hargar@linux.microsoft.com>, Haiyang Zhang
	<haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, Dexuan Cui
	<decui@microsoft.com>
CC: Naman Jain <namjain@linux.microsoft.com>, Saurabh Sengar
	<ssengar@linux.microsoft.com>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] mshv_vtl: Manage per-CPU register page with its own
 hotplug state
Thread-Topic: [PATCH] mshv_vtl: Manage per-CPU register page with its own
 hotplug state
Thread-Index: AQHdjBLgXi47JRUCS0SmzJAmKWlDXLdhjKog
Date: Thu, 17 Dec 2026 18:14:11 +0000
Message-ID:
 <MN2PR02MB6863DC84E6E93D69EBE25E3AD45D2@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261214213358.547122-1-hargar@linux.microsoft.com>
In-Reply-To: <20261214213358.547122-1-hargar@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|CYYPR02MB9685:EE_
x-ms-office365-filtering-correlation-id: 12431856-4a4f-4e2d-b85a-08df5c698d2d
x-microsoft-antispam:
 BCL:0;ARA:14566002|19110799012|8060799015|37011999003|8062599012|13091999003|12121999013|31061999003|15080799012|41001999006|25010399006|51005399006|24021099003|56899033|19061999003|10035399007|4302099013|3412199025|440099028|102099032|1602099012|12091999003|40105399003;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?FSl8e5uYaitanM4E03nO7gMJunU0m2bMYzHwDwXVBaSyI9iSdKdsYOB5rxWf?=
 =?us-ascii?Q?RQnVjzEmWLbEhabPdph9AbV/zpv3ykNHkMUhoa4W6YSBMjo62YDUk2tgtmVo?=
 =?us-ascii?Q?ot+eMGj3TQbNTB2/yfRz8b7JzL6d9ejbjdDGZbZ2GFwJ3/GqwFhxEkn+nrIo?=
 =?us-ascii?Q?ZsdzO+ZAiK6Wg10f89xLb2vlT7IB63oFZ4W5XXECxlIiRC3UgZDHfMsDo/bb?=
 =?us-ascii?Q?rTbFOkwkTGz1s8MpUvjWQ4B3EUnQgXvQNW1C9RI6tb8YJOneBQGzYGTGiKPk?=
 =?us-ascii?Q?ji7Z932cc9wnVxUd2C6TtkYLMWY2Up+5gWn5VxLP7iJU4QVrohouUsU4y6aQ?=
 =?us-ascii?Q?0R1FSa6Xq5Ih6H1+dM6hm+/Kzja9fs7sXVQ0UDr3qn2ocd6drYcDKRZu6K3J?=
 =?us-ascii?Q?JnO7dSm1Ye1J93/nNEkfJMFZIGZPy4Evs7DwYsjlks1LCRUS7C4ayPqQ7Bvu?=
 =?us-ascii?Q?sqa6ZfIYy98+lqv61kKongx5PeWqSDZ/p98bgWVOXarWrUU0HabY5S/uXt0C?=
 =?us-ascii?Q?IcJE+Xrgkus1w43XqfggAiPOucETPRtj4jcwCUf46NbfIVgqyf1Bcxg5S5QP?=
 =?us-ascii?Q?e/4QT52sitP3lQbbSF2QoBUhOTd93K23v3Qs7zWL9chdVNFQtwhAGm29u0UG?=
 =?us-ascii?Q?5450hRPW7gazs5MBudOK1AKhCPF7mfXHheLBfFfXZGpoNWbpvOhWnFAJr6nL?=
 =?us-ascii?Q?LQ/PWwzmUwJMEIy07x4YKvRjnO1bOz4CZdLyRZYm2pHLoGz4P+Mi3zcfgzlm?=
 =?us-ascii?Q?2GKMfkx5XSNPqYv0oTGV4M8X9NUqjNZibaQRGs0f4h33lqpSPDXchbNO4eFk?=
 =?us-ascii?Q?fua6o3M1GgHwsRCWnGWW2IZEQRtmQiC7RhImHE94CtuewhIOxWRGAk2xvIjJ?=
 =?us-ascii?Q?8OqEW+IImLP5NCsjRmm7pW0s1+8lTlMZ8TXPHM+OC7oO/HTMKZgPFzk3+hAM?=
 =?us-ascii?Q?e/jyctZNvrYYJnEX8KyA2HTvM/YDOLXEfp3ZujtrWVMuS9PtunR0Ts7Ddxxx?=
 =?us-ascii?Q?jL1OC9i+NaHkMQuHnclECiMKVVk3UeLVGFjwATHzCBu6NdwsIUvG4bYHL4xs?=
 =?us-ascii?Q?x0TZdBEyMwZCmHjH3G1zgLxANsQRialzUtvZDDj1J2Pr34MG4/XDunW3XVq+?=
 =?us-ascii?Q?ZJO/VJ+7as7+VcvWYk7GaiD0VMkkAD5hSCnJamPsk6fTtB2uEA20JKE=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Ra85m4XW50gGS3KZGRzn9EZ4HF6XNQaWiw6Yy2BWracXQ0xYgRmrYn7v5T7q?=
 =?us-ascii?Q?BXJytteDdzBsY0/LiPrt9Oqyu/vghCiEcDMJ8BsYvw7g3XI5xTRAPpYGflwl?=
 =?us-ascii?Q?cx9Zj6+8i7WTlpqolwiMCN4aQ97DNxykFaVXlb3yEnikfm0XJtfxFw2N1Gly?=
 =?us-ascii?Q?Sjzcg47YApxgZgGvLGP1QLjVOySp88cPHThzkgFQrYJmtTjxDTI91pbJGYIe?=
 =?us-ascii?Q?iZMq+r1AKiVPfjdWUvcZqNzNHc86pUGo++XJQmEWES3m/9PTQ2KI3Had33fO?=
 =?us-ascii?Q?mJu2pVhA88n830Ep6DoOVqLJLq1KSg/ZDttCd9xgpgeMKYBSQs2wRt0i2bHn?=
 =?us-ascii?Q?vqzm8QWXJB2vjcvoVzjY7jvyH8NXDNkgowiu/i+OUK1PEjvX3c8pU5LxHKxR?=
 =?us-ascii?Q?P6TLw/qthvTv0Ig7dXGO7NsSoTyPMGKoAnLeR0ygnHg70uVp6h4/QMYRv8X1?=
 =?us-ascii?Q?WoNZogItaX6qq8JS7p1VTVWfbhcM7r7jFGB0upe0ZCpnW9aiJ/XuYzK78RRq?=
 =?us-ascii?Q?AfqQ6/cKO7Ouv/88/eYKryr4E30FgEEueMFN6nwXS1D8Jk559XcKEwYFSOEy?=
 =?us-ascii?Q?H0UFGqGr4W1wzIGbLB5xYRBcJ58y4HXpksiBh02FcEP3efAEWpFVo65bB29m?=
 =?us-ascii?Q?bfMh7W5MA06FXP7MLIkW/YY+tAFh/idwgZGfMpF3TX8Eea4P8eyG0WuP71qR?=
 =?us-ascii?Q?6pFNcEnmmogaIdicgweSIerREPQxrDptQdOzMLp5igamSQuTbQ9wNpg2BrRg?=
 =?us-ascii?Q?W5JbNM7Rp9N2h/yB2X0gAt/p2MyWGVBAe0fD6+wTlfS1RuZWNdHU1cENElIe?=
 =?us-ascii?Q?2xL7q0GNzBuDuEXrBanOMVyL4bkEbUWZ+Ej3pz1Y/acrM/mVQbw+2E+RNW3r?=
 =?us-ascii?Q?QDozrx72nXr97mj0JJtJS9CAvmxlpN3WRh8XfTn1h4pQ29oGCV4iyUfEimNm?=
 =?us-ascii?Q?TNrGMEobN0cbqoe8BPZ2otrXV36rC+ighfyAotNgOzETIuA5B68GALhGjDrp?=
 =?us-ascii?Q?v1dSc86eQ94NhSzEpnvLuFXtiwNGArMXHcLwf/0nOK/5qePxN7anlOKn2R82?=
 =?us-ascii?Q?MjhqHqAy4FRBuZdZE6cm/VWtli9SFtXa1k0qwOSrAmDPk36jCMEA4CZ4AoJw?=
 =?us-ascii?Q?COX0WGpWx1BLnM9cL5j5+tcnwlkVgkz/aoH+j9Guu/Rj020VfI9BnhGCx/1S?=
 =?us-ascii?Q?NQEg0NYeql0o7v8u3FdC9gvSK1hTwVIf9zoPK3nsKALD3MwebEwtnVtPEyVC?=
 =?us-ascii?Q?PPoi4ekrIt6WWwq47xIsyp0DVD83JEF+mGY34Xx1egtG8LURkVKn2oP1hdYk?=
 =?us-ascii?Q?bz84pgRWzjMjb6FNq7vKhPI6bEtGYqmzOyPPb4AfHc1wfCox3v0E3rmyy4aw?=
 =?us-ascii?Q?zwdxAEM=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 12431856-4a4f-4e2d-b85a-08df5c698d2d
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 18:14:11.9327
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR02MB9685

From: Hardik Garg <hargar@linux.microsoft.com> Sent: Monday, December 14, 2=
026 1:34 PM
>=20
> When the hypervisor provides an intercept page, mshv_vtl_alloc_context()
> sets up a register page on each CPU as it comes online. If allocating or
> enabling the page fails, it only warns, and the CPU comes online without
> a register page. The global mshv_has_reg_page is set as soon as setup
> succeeds on any CPU, and MSHV_CAP_REGISTER_PAGE returns it to user
> space. One flag cannot describe an operation that can succeed on some
> CPUs and fail on others. User space checks the capability once and then
> maps the register page of every CPU, so it gets SIGBUS on a CPU without
> one. Commit 874194a8de75 ("mshv_vtl: Check per-CPU register page before
> mmap") turned the NULL pointer dereference on that path into SIGBUS, but
> the capability still reports a register page that a CPU does not have.
>=20
> Move register-page setup to its own CPUHP_AP_ONLINE_DYN hotplug state
> with startup and teardown callbacks, and track each CPU's overlay state
> (disabled, enabled, or pinned):
>=20
> - While the driver loads, a hypervisor that provides the intercept page
>   may still reject HV_X64_REGISTER_REG_PAGE, and user space can fall
>   back to hypercalls. If setup fails on any online CPU, the hotplug core
>   rolls back earlier CPUs via teardown, which disables their overlays.
>   Pages whose overlays were disabled are freed while any page whose
>   disable hypercall failed stays pinned, the state is removed, and
>   mshv_has_reg_page stays false. Drop the WARN() calls on setup failure
>   so unsupported hypervisors do not trigger panic_on_warn, and log a
>   single message on fallback.
> - Only when every online CPU succeeds is mshv_has_reg_page published.
>   After that, the state stays installed, so a CPU brought online later
>   fails to come online if its register page cannot be set up. Reuse
>   per_cpu->run in mshv_vtl_alloc_context() so retrying a failed online
>   does not leak the previously allocated run page.
> - On CPU offline after enablement, teardown marks the page no longer
>   ready for new faults before disabling the overlay, and retains
>   per_cpu->reg_page so existing user mappings keep their backing page
>   and a CPU coming back online can reuse the same page. When the driver
>   is removed or fails later in init (hv_vtl_remove_synic()), wait for
>   in-flight faults via synchronize_rcu() before freeing disabled pages
>   across all possible CPUs.
>=20
> In mshv_vtl_fault(), check both mshv_has_reg_page and the per-CPU
> enabled state (using acquire/release ordering) under an RCU read lock
> before taking the page reference, and keep the NULL check for the
> hotplug window.

This ended up being rather complex, so my comments are mostly some
thoughts about possible ways to simplify. I'm not super familiar with the
unspoken assumptions about the VTL2 environment and how they may
differ from VTL0, so my comments might be off-base.

My first question is about one of those assumptions.  mshv_vtl_fault()
currently has a comment about hotplug not being supported. This
patch removes the comment. Does removing the comment reflect a
change in this core assumption?  Such a change seems non-trivial, and
there are probably other places in the VTL code that would be affected.
If the intent is to change that assumption, that should be called out
clearly and the broader impact considered.  Or maybe that assumption
isn't changing now, but you expect it to change in the near future, so
you are writing this code to work in such an environment. If so, call that
out.

Second, if wonder if the reg page memory allocation could be simplified.
Instead of each vCPU allocating a page of memory in
mshv_vtl_reg_page_online(), what about allocating the memory for all
vCPUs up-front in hv_vtl_setup_synic()? [assuming intercept_page_available
is true]  Do a vmalloc() as the pages don't need to be contiguous. Treat
the vmalloc'ed memory as an array that each vCPU can index into to find
its reg page. vmalloc_to_page() can get the PFN needed to pass to the=20
hypercall.  The vmalloc() size would be nr_cpu_ids * HV_HYPERV_PAGE_SIZE.
With an upfront allocation, you don't have to deal with memory allocation
failures on a per-CPU basis, or the complexities in the cleanup paths.

[One might wonder why other per-CPU pages needed by Hyper-V guests
are not similarly allocated up front.  The reason is that historically, Hyp=
er-V
reported many more possible CPUs than could actually appear in the guest,
resulting in nr_cpu_ids being overly large. This problem was fixed
in newer version of Hyper-V, and certainly any versions where VTL2
support is desired. As an unrelated work item, it would be interesting
to go back and simplify the allocation of other such per-CPU pages.]

Third, I'm unclear why mshv_vtl_fault() needs to synchronize on
whether mshv_has_reg_page is true. I'm guessing it is because your
approach delays publishing mshv_has_reg_page until all boot-time
online CPUs have completed reg page setup. But taking a more aggressive
approach to errors could really simplify things. If the memory allocation
happens up front, then the only setup failure could be the
set_vp_registers hypercall. What about just taking
intercept_page_available as the absolute truth? If the
set_vp_registers hypercall fails, prevent that CPU from coming
up, just like you describe for CPUs that are brought online later. You
mention that a hypervisor "may still reject HV_X64_REGISTER_REG_PAGE"
but is that just a theoretical possibility, or something that actually
happens?  If it's just theoretical, I'd take the more aggressive
approach and simplify the code.

Anyway, that's my top-level thoughts. To summarize, look for ways
to simplify this. Adding considerable complexity to recover from
theoretical error cases that never happen seems like an undesirable
tradeoff. In my view, treating such error cases more harshly would
be perfectly OK. And again, I may be missing important factors,
so feel free to tell me I've got it wrong. :-)

Michael

>=20
> Fixes: 7bfe3b8ea6e3 ("Drivers: hv: Introduce mshv_vtl driver")
> Reported-by: Michael Kelley <mhklinux@outlook.com>
> Closes: https://lore.kernel.org/all/SN6PR02MB4157E82658A24F00691EEC8BD483=
2@SN6PR02MB4157.namprd02.prod.outlook.com/
> Link: https://lore.kernel.org/linux-hyperv/SN6PR02MB4157CF364DA2C0CC657A6=
DCBD450A@SN6PR02MB4157.namprd02.prod.outlook.com/
> Signed-off-by: Hardik Garg <hargar@linux.microsoft.com>
> ---
>  drivers/hv/mshv_vtl_main.c | 150 +++++++++++++++++++++++++++++++------
>  1 file changed, 127 insertions(+), 23 deletions(-)
>=20
> diff --git a/drivers/hv/mshv_vtl_main.c b/drivers/hv/mshv_vtl_main.c
> index 6c1ae645b402..79c8313567a6 100644
> --- a/drivers/hv/mshv_vtl_main.c
> +++ b/drivers/hv/mshv_vtl_main.c
> @@ -84,9 +84,16 @@ struct mshv_vtl {
>  	u64 id;
>  };
>=20
> +enum mshv_vtl_reg_page_state {
> +	MSHV_VTL_REG_PAGE_DISABLED =3D 0,
> +	MSHV_VTL_REG_PAGE_ENABLED,
> +	MSHV_VTL_REG_PAGE_PINNED,
> +};
> +
>  struct mshv_vtl_per_cpu {
>  	struct mshv_vtl_run *run;
>  	struct page *reg_page;
> +	enum mshv_vtl_reg_page_state reg_page_state;
>  };
>=20
>  /* SYNIC_OVERLAY_PAGE_MSR - internal, identical to hv_synic_simp */
> @@ -164,7 +171,7 @@ mshv_ioctl_check_extension(void __user *user_arg)
>  	case MSHV_CAP_CORE_API_STABLE:
>  		return 0;
>  	case MSHV_CAP_REGISTER_PAGE:
> -		return mshv_has_reg_page;
> +		return READ_ONCE(mshv_has_reg_page);
>  	case MSHV_CAP_VTL_RETURN_ACTION:
>  		return mshv_vsm_capabilities.return_action_available;
>  	case MSHV_CAP_DR6_SHARED:
> @@ -214,21 +221,38 @@ static struct mshv_vtl_run *mshv_vtl_cpu_run(int cp=
u)
>  	return *per_cpu_ptr(&mshv_vtl_per_cpu.run, cpu);
>  }
>=20
> +/*
> + * Return the register page only while its hypervisor overlay is enabled=
.
> + * Existing mappings keep their backing page across CPU offline/re-onlin=
e,
> + * though user space must not rely on register contents while a CPU is
> + * offline.
> + */
>  static struct page *mshv_vtl_cpu_reg_page(int cpu)
>  {
> -	return *per_cpu_ptr(&mshv_vtl_per_cpu.reg_page, cpu);
> +	struct mshv_vtl_per_cpu *per_cpu =3D per_cpu_ptr(&mshv_vtl_per_cpu, cpu=
);
> +
> +	/* Pairs with smp_store_release() in mshv_vtl_reg_page_online(). */
> +	if (smp_load_acquire(&per_cpu->reg_page_state) !=3D
> +	    MSHV_VTL_REG_PAGE_ENABLED)
> +		return NULL;
> +
> +	return READ_ONCE(per_cpu->reg_page);
>  }
>=20
> -static void mshv_vtl_configure_reg_page(struct mshv_vtl_per_cpu *per_cpu=
)
> +static int mshv_vtl_reg_page_online(unsigned int cpu)
>  {
> +	struct mshv_vtl_per_cpu *per_cpu =3D this_cpu_ptr(&mshv_vtl_per_cpu);
>  	struct hv_register_assoc reg_assoc =3D {};
>  	union hv_synic_overlay_page_msr overlay =3D {};
> -	struct page *reg_page;
> +	struct page *reg_page =3D per_cpu->reg_page;
> +	int ret;
>=20
> -	reg_page =3D alloc_page(GFP_KERNEL | __GFP_ZERO | __GFP_RETRY_MAYFAIL);
> +	/* Reuse the page of a CPU coming back online; user space may map it. *=
/
>  	if (!reg_page) {
> -		WARN(1, "failed to allocate register page\n");
> -		return;
> +		reg_page =3D alloc_page(GFP_KERNEL | __GFP_ZERO |
> +				      __GFP_RETRY_MAYFAIL);
> +		if (!reg_page)
> +			return -ENOMEM;
>  	}
>=20
>  	overlay.enabled =3D 1;
> @@ -236,15 +260,67 @@ static void mshv_vtl_configure_reg_page(struct
> mshv_vtl_per_cpu *per_cpu)
>  	reg_assoc.name =3D HV_X64_REGISTER_REG_PAGE;
>  	reg_assoc.value.reg64 =3D overlay.as_uint64;
>=20
> -	if (hv_call_set_vp_registers(HV_VP_INDEX_SELF, HV_PARTITION_ID_SELF,
> -				     1, input_vtl_zero, &reg_assoc)) {
> -		WARN(1, "failed to setup register page\n");
> -		__free_page(reg_page);
> -		return;
> +	ret =3D hv_call_set_vp_registers(HV_VP_INDEX_SELF, HV_PARTITION_ID_SELF=
,
> +				       1, input_vtl_zero, &reg_assoc);
> +	if (ret) {
> +		if (!per_cpu->reg_page)
> +			__free_page(reg_page);
> +		if (READ_ONCE(mshv_has_reg_page))
> +			pr_warn("%s: CPU %u: failed to setup register page: %d\n",
> +				__func__, cpu, ret);
> +		return ret;
>  	}
>=20
> -	per_cpu->reg_page =3D reg_page;
> -	mshv_has_reg_page =3D true;
> +	if (!per_cpu->reg_page)
> +		WRITE_ONCE(per_cpu->reg_page, reg_page);
> +	/* Publish after the page is zeroed and registered with the hypervisor.=
 */
> +	smp_store_release(&per_cpu->reg_page_state,
> MSHV_VTL_REG_PAGE_ENABLED);
> +
> +	return 0;
> +}
> +
> +static int mshv_vtl_reg_page_offline(unsigned int cpu)
> +{
> +	struct mshv_vtl_per_cpu *per_cpu =3D this_cpu_ptr(&mshv_vtl_per_cpu);
> +	struct hv_register_assoc reg_assoc =3D {
> +		.name =3D HV_X64_REGISTER_REG_PAGE,
> +	};
> +	int ret;
> +
> +	if (!per_cpu->reg_page ||
> +	    per_cpu->reg_page_state =3D=3D MSHV_VTL_REG_PAGE_DISABLED)
> +		return 0;
> +
> +	/* Withdraw fault readiness before disabling the hypervisor overlay. */
> +	WRITE_ONCE(per_cpu->reg_page_state, MSHV_VTL_REG_PAGE_PINNED);
> +
> +	ret =3D hv_call_set_vp_registers(HV_VP_INDEX_SELF, HV_PARTITION_ID_SELF=
,
> +				       1, input_vtl_zero, &reg_assoc);
> +	if (ret) {
> +		pr_warn("%s: CPU %u: failed to disable the register page: %d\n",
> +			__func__, cpu, ret);
> +		return 0;
> +	}
> +
> +	WRITE_ONCE(per_cpu->reg_page_state, MSHV_VTL_REG_PAGE_DISABLED);
> +
> +	return 0;
> +}
> +
> +static void mshv_vtl_free_disabled_reg_pages(void)
> +{
> +	unsigned int cpu;
> +
> +	for_each_possible_cpu(cpu) {
> +		struct mshv_vtl_per_cpu *per_cpu =3D
> +			per_cpu_ptr(&mshv_vtl_per_cpu, cpu);
> +
> +		if (per_cpu->reg_page &&
> +		    per_cpu->reg_page_state =3D=3D MSHV_VTL_REG_PAGE_DISABLED) {
> +			__free_page(per_cpu->reg_page);
> +			per_cpu->reg_page =3D NULL;
> +		}
> +	}
>  }
>=20
>  static void mshv_vtl_synic_enable_regs(unsigned int cpu)
> @@ -343,19 +419,18 @@ static int mshv_vtl_alloc_context(unsigned int cpu)
>  {
>  	struct mshv_vtl_per_cpu *per_cpu =3D this_cpu_ptr(&mshv_vtl_per_cpu);
>=20
> -	per_cpu->run =3D (struct mshv_vtl_run *)__get_free_page(GFP_KERNEL |
> __GFP_ZERO);
> +	if (!per_cpu->run)
> +		per_cpu->run =3D (struct mshv_vtl_run *)__get_free_page(GFP_KERNEL |
> __GFP_ZERO);
>  	if (!per_cpu->run)
>  		return -ENOMEM;
>=20
> -	if (mshv_vsm_capabilities.intercept_page_available)
> -		mshv_vtl_configure_reg_page(per_cpu);
> -
>  	mshv_vtl_synic_enable_regs(cpu);
>=20
>  	return 0;
>  }
>=20
>  static int mshv_vtl_cpuhp_online;
> +static int mshv_vtl_cpuhp_reg_page;
>=20
>  static int hv_vtl_setup_synic(void)
>  {
> @@ -373,11 +448,42 @@ static int hv_vtl_setup_synic(void)
>=20
>  	mshv_vtl_cpuhp_online =3D ret;
>=20
> +	if (!mshv_vsm_capabilities.intercept_page_available)
> +		return 0;
> +
> +	/*
> +	 * The hypervisor may not support the register page even though it
> +	 * provides the intercept page. User space can do without it, so fall
> +	 * back to hypercalls if setup fails on any online CPU.
> +	 */
> +	ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> +				"hyperv/vtl/reg_page:online",
> +				mshv_vtl_reg_page_online,
> +				mshv_vtl_reg_page_offline);
> +	if (ret < 0) {
> +		/* Safe: mshv_has_reg_page was never true, so no mappings exist. */
> +		mshv_vtl_free_disabled_reg_pages();
> +		pr_info("%s: register page not available: %d\n", __func__, ret);
> +		return 0;
> +	}
> +
> +	mshv_vtl_cpuhp_reg_page =3D ret;
> +	/* Publish after all online CPUs have set up per_cpu->reg_page. */
> +	smp_store_release(&mshv_has_reg_page, true);
> +
>  	return 0;
>  }
>=20
>  static void hv_vtl_remove_synic(void)
>  {
> +	if (mshv_vtl_cpuhp_reg_page) {
> +		WRITE_ONCE(mshv_has_reg_page, false);
> +		cpuhp_remove_state(mshv_vtl_cpuhp_reg_page);
> +		mshv_vtl_cpuhp_reg_page =3D 0;
> +		/* Wait for in-flight mshv_vtl_fault() calls to finish get_page(). */
> +		synchronize_rcu();
> +		mshv_vtl_free_disabled_reg_pages();
> +	}
>  	cpuhp_remove_state(mshv_vtl_cpuhp_online);
>  	hv_setup_vmbus_handler(vmbus_isr);
>  }
> @@ -918,15 +1024,13 @@ static vm_fault_t mshv_vtl_fault(struct vm_fault *=
vmf)
>=20
>  	if (cpu >=3D nr_cpu_ids || !cpu_online(cpu))
>  		return VM_FAULT_SIGBUS;
> -	/*
> -	 * CPU Hotplug is not supported in VTL2 in OpenHCL, where this kernel d=
river
> exists.
> -	 * CPU is expected to remain online after above cpu_online() check.
> -	 */
>=20
> +	guard(rcu)();
>  	if (real_off =3D=3D MSHV_RUN_PAGE_OFFSET) {
>  		page =3D virt_to_page(mshv_vtl_cpu_run(cpu));
>  	} else if (real_off =3D=3D MSHV_REG_PAGE_OFFSET) {
> -		if (!mshv_has_reg_page)
> +		/* Pairs with smp_store_release() in hv_vtl_setup_synic(). */
> +		if (!smp_load_acquire(&mshv_has_reg_page))
>  			return VM_FAULT_SIGBUS;
>  		page =3D mshv_vtl_cpu_reg_page(cpu);
>  	} else {
>=20
> base-commit: 5195e9cbd13d14fc0ae29b4ae57399b690caa7fa
> --
> 2.34.1
>=20

