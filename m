Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797703295;
	b=sPkW0GLNrelIdG5kHUsMpbJXLgma8ixmUisdRGsLembr37oASXWfbAiqCc29PWfY2Mp+
	 tA8/3SxJLKLYKb3uc2RZhYmui2lu3rrpcUFX7irItnE/Ai79GO3EYlNaNkpLLuWl+qqnz
	 a931FzH4CLMsuwx42lXXeVop+eCi0cZNeJn2L7p9Qw1/l5zx9hRf5sk/fcEtQgiOBirJH
	 ztTlo8dnKLy98GKDL+iGFn1KBV4tu4d0863gj/afRO1eIK1Op8qrBvSYIzK+Lfp32hY9t
	 qeoQ774JQ90OQuFSZ3Z6sa2d6gTe1ahYNELM7UllhMpvqtgRlzhVnQ0elfrIC/BVUfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703295;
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
	bh=g6lA1h8XtfTbp4yI2NRuCWC3fjdXEGN+v+YMZL7z5Mw=;
	b=G/tly+Xw2k+2o7aSj4hvKQko18BBhV66X9rZJvNXEzMT74nE6fAh/ZLs/hH5sjhQsUNY
	 h3POkq4IIGfm8ix2ytCfc7WKn88Xeoc9cp2AwGRCSTRmwFXJuaSw53A+YKlymFQNNhd+5
	 mdhYl4xH+iAJtkjmSMxB+CSmrWZ/8w+i0BUbXHlV0kDey4vQNKUE0Z+LAFbqPFOM+mTEc
	 5ehdWB6xU3goUs9NOQWhNHxOpFulmPmI6GIDA25bNrF0ZqyzDSgpkwsjfG/MO29pbiD1d
	 TBgqf22FzgLiiAtBLy/5VJrJ8xPIVNF8hHh8mVKonbfXJ0D6bXXVq+jslzHDDXsaEMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=cvSqQUe0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.37
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010037.outbound.protection.outlook.com [52.103.10.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DF8606A32F;
	Sat, 19 Dec 2026 18:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0DF8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=cvSqQUe0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o5fs0jJtO2ww38ar5F5IFVARuj+kMSNfdqOML0guyIIXiETs/GkIDA6ihns60dLX04RePBCb1O5wlw7Ntej5r5CYbzleU3I8yNiudnVHvQPFzhYlcARSV8+SQhQL/ZuX261ozKwDH8RLptgaHObb7vfz4NXHbPqDDUMyAAZ9iKe+FOPHwTvj1OLkLtpziXy/AjY+VhchLGuhfLdpXOeyAix6FOTcPaPSuJgQrsqspDmDE6Yxb1S4dZcC5YBvQhCQinq9o8ei3Q8BfIFYbOKfpvripPpPS8AbR//Fwb3/rNWE0grB7+LBVAknCqbPzEX2DV/q/SeydJSyUlCIkphrWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g6lA1h8XtfTbp4yI2NRuCWC3fjdXEGN+v+YMZL7z5Mw=;
 b=B4Euc82hhzDZXtD2alh0PtB28LWy1stMCR160IW0C/MIvnrEWxQXR/aUYrB0CnfVfqNFw/RnTRkX7KGwICahAf84CqpveaPodW7oIlPwAgQQM2HdE4KYVgijDHcffh3zRy6UGhuenarjfUrNNML2rwXc/xigRD8J+fAiOt7sLuIApx/xBDyaw9m9FL7FC4lsKAfkOdPqYn2v7Z0Ql9fEXNdZ3Rx+UZkXu/r7+TTuA/7ZPX/Pk+o6buhLAvZ7cdRXC9SJqIJaFMpZSe6wSYQenk785or0fJdY3/NoYZnGXWVC2Ve+svI/oQcShDDLlcDkyi3DAXqbnDTnIJVlXEa63Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g6lA1h8XtfTbp4yI2NRuCWC3fjdXEGN+v+YMZL7z5Mw=;
 b=cvSqQUe0WJHSgHrHPWNyi7+NIYHft1CY8uNgqblYT7TKgb5RIyPp9S29SKRwrNI7b/FTIKUJ/0NBn0fLqIa5N1ek0P/OS/dybB8XNtWQElIlsr8vzRJhH0cgMHpUxr7N92O6sNLt2413G49a88ZYlETl59GUCvk77z4Ny4UPUmmAKzslBm5O/3GwskC6ydYGnpJDUfZ+0bcn2ZW+qaHQVdN0xO+2Z/QOqtE3Y01Qb33nYYzdKxpjX9CMMwD1mrO1c+niWHKB8a6XM7Ggb7HjJ/JL1NIMzPO6S73bvZYNvCHRmwMaTEpeYRe0349QnHRAwAjHz2Br0yS2fjIOiOzQVg==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by SA3PR02MB9327.namprd02.prod.outlook.com (2603:10b6:806:31d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sat, 19 Dec
 2026 18:01:32 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0709.015; Sat, 19 Dec 2026
 18:01:32 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Kameron Carr <kameroncarr@linux.microsoft.com>, Easwar Hariharan
	<easwar.hariharan@linux.microsoft.com>
CC: "linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Mukesh R
	<mrathor@linux.microsoft.com>, "haiyangz@microsoft.com"
	<haiyangz@microsoft.com>, "wei.liu@kernel.org" <wei.liu@kernel.org>,
	"decui@microsoft.com" <decui@microsoft.com>
Subject: RE: [PATCH] Drivers: hv: Remove loop from hv_do_rep_hypercall_ex()
Thread-Topic: [PATCH] Drivers: hv: Remove loop from hv_do_rep_hypercall_ex()
Thread-Index: AQHdja6NrfG8+UkaSECkMfkt3FEPw7dgRTSAgAAJtgCAAzdwEA==
Date: Sat, 19 Dec 2026 18:01:32 +0000
Message-ID:
 <MN2PR02MB6863F52D2EA4CACA4B5951C9D45B2@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261216224047.1992027-1-mrathor@linux.microsoft.com>
 <4c01de33-5088-47bb-967d-5bbf66254a9c@linux.microsoft.com>
 <a700976e-22db-4b98-a4d6-0cd62cd50d61@linux.microsoft.com>
In-Reply-To: <a700976e-22db-4b98-a4d6-0cd62cd50d61@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|SA3PR02MB9327:EE_
x-ms-office365-filtering-correlation-id: c9c436ab-5e54-4cb9-729b-08df5dfa1d78
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|15080799012|8060799015|19110799012|13091999003|8062599012|31061999003|25010399006|24021099003|37011999003|41001999006|40105399003|440099028|3412199025|102099032;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?7eaIXMKgYE7HphBo/yoqKnaVc/nSV882s67Q4rYjqyWgl9xFRJ3VgkIKPGtA?=
 =?us-ascii?Q?7Ze6wvjXFt7sBrK5B1EeBzjbGKdpHOAE42UWjxZrD0eGCQAPgvQRKfw2K85h?=
 =?us-ascii?Q?khjDcdfzHSB5hei6cCZwrUT8cWEAghLpD45kAUZsTJ6a6tgMzZWkDnEJ9tet?=
 =?us-ascii?Q?6VlGttzY6QNK0iSt0d71ZquFBdJChyfZUCwKoo9uPt7DqM/gsQNmO0BVuDN7?=
 =?us-ascii?Q?4+yNVIwDXjv71GsMepfn8DHOxJt/RYSuFlfJb0BzN86WpGlCQ8umLwe0g3ZJ?=
 =?us-ascii?Q?T9Prv/etuvuQLBWW+Itihi9SPocNFS6vIdd9lOWbjhrNg1Gv4Y9zgEKcV989?=
 =?us-ascii?Q?KQjB4IX/q0dVVqig1AgVToaaC8gbbG4mHkKbhyMWQUxxV+uvxXIPxNQcF5HY?=
 =?us-ascii?Q?ff7gvgvO6InAV0EwpQQEBDy1PA+B8mJotxfhVFvzeR6KY6hAAJDFb6qzTHDW?=
 =?us-ascii?Q?62d669iB2t+PzP196BPUtsjF/SeGEx1uTHHC5OK+xKSBgfvYZyhTHM00zQKD?=
 =?us-ascii?Q?rVaJBdeeCQXk12tn9+NC0ZAX+WCj8UksU1N4PNvSt+4v38zlFizMf6k4osJc?=
 =?us-ascii?Q?irbuT/smmBIbKoC/gLBhx82w4bmFisc3KiXKMugoxFAQ5JBWafsRzadaxORQ?=
 =?us-ascii?Q?krzarsWnVUFsJaBRg67C/mRIknzncvIHcTboicOtBNM1e7sfmkTDjInWTtk5?=
 =?us-ascii?Q?aW2C7n6SdvYMU7ighrcCZqQ6kfpwiT0ivqwTR5ga5aDnQgfnByFZMnK8WUXo?=
 =?us-ascii?Q?JtpyG3XTmqyH6aeyD0wgPa6fyYxhy6Sn7V0TWehgtm603rD75543VuTZ+Hov?=
 =?us-ascii?Q?NYulxpqQotbgJxLE4bMoIfbulPKvX929nQq++uES1UNiINagmcO23kk4ah5o?=
 =?us-ascii?Q?WQk8/hlaHYkGpwRqhx93WE2pDrkIet9ae5oaIY13GW6VZ1Lv8WEz8+dqZ1/5?=
 =?us-ascii?Q?WvsIO/2WdxuAvDCQWdSkXLeiDtYaMx+f2+UZsQagcjTWY4HTl42igrDFuaX1?=
 =?us-ascii?Q?OeBivz1jbf/K/eK8zRao5Ww6RRhLtkpRLxPaxo31Oz1sQZY=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?MRA0FdnQQ+cGPiHHU+fEfiedJDvpYc2sB1HVH6Cpk7Eed3ePm2zkMtBUR8a7?=
 =?us-ascii?Q?qZDUF0GgWpkthcM+b5UcgJyqbPCDyfWXlvWWxBNZzjRVFQ/DfC+qqZIx5xoE?=
 =?us-ascii?Q?HL7gZlgzcWDcqYSQOcfqvsHQOKk7grM+PQtuKZLZ9h55+OXpcqGgj9zz8MeK?=
 =?us-ascii?Q?Z4reYHBtKeNvR/x2IEco/gAg5NBbnvdLROFXO+dMYxwx3meSkr6YNjC7hfWc?=
 =?us-ascii?Q?Y2i8fa3pry6LWqkSCUfmoh+PuwN/uMd79jLCwYTjZRVOSU/8EnwhSEeMIiGA?=
 =?us-ascii?Q?nhWHZ+PSoDA/DYIdEB8HCd22CAHsQ9+4QpdQEIoJSbqkcxKopEvQAMNGyIdq?=
 =?us-ascii?Q?gYY3C+xFpmO0e9MrRs9KPgTl1a4G7n9QH8o1LHGkewa/0B8ymVHbx4LYhIO8?=
 =?us-ascii?Q?r+EZrnSm4qHg7UxYyq3XWQ+44JJc5TA30ePsmI9sBdrumoGxM4AaqFe8gFtQ?=
 =?us-ascii?Q?rMqjXhE7fd/c0PyTOAxjj6tq+1LMMg8FIwoCDzGt3jpkYxCLhTsjRy5TegiQ?=
 =?us-ascii?Q?JLNoQUUQGWb9dHCm8LfTD97J97w+29F/AbyOxR6o9wqipkTs2bX6/NLawz34?=
 =?us-ascii?Q?XZNVTjEQ6XVTAow6O6Udf6wqiJ+2vTP5PNviAbwqOR2j2loXDfpl881fdPnE?=
 =?us-ascii?Q?pLYGWdMSEZUYcMcALTjE09jzfo/AJ2aF24+GUmy0WYbqa0GVlh6VDhz2NbE8?=
 =?us-ascii?Q?SbEkr3P5i/XZaBkvdNt4Krn9VxjdDTHCDZUaF52AhoHGPlOZLwG0XhuClKuW?=
 =?us-ascii?Q?3HRtz6tkGSCFXaRvZ9H8tJaCzY9Z68Xkl1Kna/CPxe8KTfGCVJYxMAhDdPke?=
 =?us-ascii?Q?B2wxmxpeErZlg+rc6j/Z1rwV4odlk1fd604GOOt5jr8SxQ4Y7/gjK4ni89t4?=
 =?us-ascii?Q?QY5ISJt+SL8WKl/AaGDtu5WIZ9hln5Y7V3dibEKA3ydjXlHV6OCp+0fj8mnh?=
 =?us-ascii?Q?eMLYlyMgwa3l8uiIVGEK6L2eOdECP3eNFvbhNEFz2xfYw9v0ARjdBYYXvddM?=
 =?us-ascii?Q?b5P0NQIx5bwSCPzZ3MCdU400mhAj4s2QzsOtb7WHNo5b++vSMxnXNjcNcS3X?=
 =?us-ascii?Q?mWjCUfCIKmMvckig3zsMycxtqUDC6FBKB9+APJcP3yAaKlkrhEz9EUNvg9tJ?=
 =?us-ascii?Q?Ux+CTXg+Etvnsp1vHeG9GKBBPLIWEJspQcmZU6d2rxlU6pg9/PMJpGNeRUrx?=
 =?us-ascii?Q?d7GrZhSNaWQpEdhdPuzwGt4VaBimhJ00WezmxQKARsZ3Q/jx05+uy8VsQ+8u?=
 =?us-ascii?Q?+HEyWAbCs/kdnfjIH6kr9BF16gJ9Kb9c5QzStRe6rPY35+DJTibiI9i7W860?=
 =?us-ascii?Q?0j00S9QbrL9M3qp5Ca/vKYGhtHF5phBWPYi1deiZ2oEGOLeVWdqQB7Z3mzr8?=
 =?us-ascii?Q?aWZ5qM4=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c9c436ab-5e54-4cb9-729b-08df5dfa1d78
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 18:01:32.7320
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR02MB9327

From: Kameron Carr <kameroncarr@linux.microsoft.com> Sent: Wednesday, Decem=
ber 16, 2026 3:28 PM
>=20
> On 12/16/2026 2:53 PM, Easwar Hariharan wrote:
> > On 12/16/2026 14:40, Mukesh R wrote:
> >> While a rep hypercall on HW confidential VMs (aka CVMs) returns back w=
hen
> >> timeouts occur, on regular VMs it returns only on success or failure. =
Upon
> >> success, the rep comp is guaranteed to be same as the rep count.
> >> So remove the unnecessary loop. Since, historically a loop has always
> >> existed for the repeat hypercalls, add a WARN() to catch any issues.
> >>
> >> Also, nmi intervals are rather large, in seconds. Any hypercall that
> >> is stuck for that long is unacceptable. Remove touch_nmi_watchdog()
> >> to catch such bugs.
> >
> > What bugs are we trying to catch here? That exist in the hypervisor? If=
 so,
> > I'm not sure we should upstream that change and worsen the guest experi=
ence
> > with WARNs to help improve the hypervisor. That part of the change, at =
least,
> > should remain in a testing patch out-of-tree in some sort of CI branch =
to catch
> > hypervisor perf regressions, IMHO.
> >
>=20
> I believe this patch is a result of conversations with Michael
> Kelley[1].
>=20
> The primary motivation is to remove the duplicated loop logic from the
> handling of hypercall timeouts on CVMs[2], not to catch bugs.
>=20
> We are essentially moving the loop logic, so this code is already being
> touched. I think Mukesh provides a good reason why
> `touch_nmi_watchdog()` is not worth keeping.
>=20
> As for the WARN(), your question of what bugs we are trying to catch is
> worth considering.
>=20

I'd advocate for having the WARN(). The reason is that the retry loop
being removed by this patch has been present since very early on. The
Hypercall Continuation mechanism (described in the TLFS) should ensure
that the hypercall doesn't return success unless reps completed is equal
to the originally requested rep count. But for some reason, the looping
was implemented when rep hypercalls were first supported, and we
haven't been able to determine why. Was there a bug in Hyper-V
that the looping transparently covered? The WARN provides
an alert in such a case so that the situation can be cleanly diagnosed.
Callers aren't prepared to have the rep hypercall return success when
all reps have not been completed, so an explicit warning is appropriate.

Michael
