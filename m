Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463713;
	b=WXW7++XtoNi684TqdkjQbkkJcxdjQ9asr6jPWJuIcO9wJrCyqVAuS3dShzF/zBNC8rEg
	 LJB60t2Td9je9gf/6pRH+4d70tDjyL11I2dtrWMg0ohpGKrv7A8WMohALfVZqZqLctj4y
	 5ywZymt+GbVM12lT/mNHJxxM1hs4NpwALDOGmkiEPxOIt0T/Suxaf6cE7nm1o/T6iAN9J
	 K+jUWf+WMSzYAv3HuU+J+pATgJhR7BcOIpdHwtOmRaVmdPUBK7CTke2Povh31AA5vQUJK
	 y5BuspNiuuYGenHs2O+12OuK0xWdfFt3oB1vOsvu/Ajz1G376L9b5IN8v2d+hB4JGaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463713;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=OagJKVRDJbKgvspitj/Qj7IVBWJzL9Odh6Hi35hrk3A=;
	b=okt9w7uSN01TLoNA0DA/98RErXQQYde5dzYDMJ/DY5iFUG3sUkunYrcuZzKs520T4j0+
	 ab0wb86yC8u8EP/z/3s2xJUZo21v2f8jwN2LmAi4XyqHMiwXikvxkT4Vkp+3y5LkQG+UO
	 1RMNtt0xZQsG1tG+TAifb4cH6uIcqPHVFDFMnLyW1okM6buUzNVMYYBQzSMTOC+5AbRyk
	 lN2PqXzMjZwPtyd356g6FD2Yoss5QL81ecf6Ff7Uml0XgU7JCmDmsA1l2/vKehNQEgFIy
	 aaHRGaIhSvJb81qRa9rj+8PWZ+5IrSgILdz4Fen2GywH6SKM4Sbn17hrnY41hO06dwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=WFgA2c7f;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F3E6606A31D;
	Wed, 16 Dec 2026 23:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=WFgA2c7f
Received: from [10.4.158.9] (unknown [4.194.122.170])
	by linux.microsoft.com (Postfix) with ESMTPSA id 1FE5B20B7169;
	Wed, 16 Dec 2026 15:28:28 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 1FE5B20B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797463712;
	bh=OagJKVRDJbKgvspitj/Qj7IVBWJzL9Odh6Hi35hrk3A=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:From;
	b=WFgA2c7fp+vW41krjFBNMTeuC1he0U4qY46Q73342S+UcveBbERcdNSMDhw7oVWLY
	 teD7yHj8mILzMZ0nVE/u7BIhdDHQRnIPk7ZT5Yz3DSsLeGj5dJB/BAlGM/22wWxhty
	 96Px4WvPcjemxKevvIMUbf5dRm329RYgAyxkplqM=
Message-ID: <a700976e-22db-4b98-a4d6-0cd62cd50d61@linux.microsoft.com>
Date: Wed, 16 Dec 2026 15:28:22 -0800
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Kameron Carr <kameroncarr@linux.microsoft.com>
Subject: Re: [PATCH] Drivers: hv: Remove loop from hv_do_rep_hypercall_ex()
To: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org,
 Mukesh R <mrathor@linux.microsoft.com>, haiyangz@microsoft.com,
 wei.liu@kernel.org, decui@microsoft.com, mhkelley58@gmail.com
References: <20261216224047.1992027-1-mrathor@linux.microsoft.com>
 <4c01de33-5088-47bb-967d-5bbf66254a9c@linux.microsoft.com>
Content-Language: en-US
In-Reply-To: <4c01de33-5088-47bb-967d-5bbf66254a9c@linux.microsoft.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------ejdU1aAhT8yR0VAQL1JqjZfC"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------ejdU1aAhT8yR0VAQL1JqjZfC
Content-Type: multipart/mixed; boundary="------------U6Ew7v0j27Yj00SXUGOtHD4F";
 protected-headers="v1"; hp="clear"
Message-ID: <a700976e-22db-4b98-a4d6-0cd62cd50d61@linux.microsoft.com>
Date: Wed, 16 Dec 2026 15:28:22 -0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Kameron Carr <kameroncarr@linux.microsoft.com>
Subject: Re: [PATCH] Drivers: hv: Remove loop from hv_do_rep_hypercall_ex()
To: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org,
 Mukesh R <mrathor@linux.microsoft.com>, haiyangz@microsoft.com,
 wei.liu@kernel.org, decui@microsoft.com, mhkelley58@gmail.com
References: <20261216224047.1992027-1-mrathor@linux.microsoft.com>
 <4c01de33-5088-47bb-967d-5bbf66254a9c@linux.microsoft.com>
Content-Language: en-US
In-Reply-To: <4c01de33-5088-47bb-967d-5bbf66254a9c@linux.microsoft.com>

--------------U6Ew7v0j27Yj00SXUGOtHD4F
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/16/2026 2:53 PM, Easwar Hariharan wrote:
> On 12/16/2026 14:40, Mukesh R wrote:
>> While a rep hypercall on HW confidential VMs (aka CVMs) returns back w=
hen
>> timeouts occur, on regular VMs it returns only on success or failure. =
Upon
>> success, the rep comp is guaranteed to be same as the rep count.
>> So remove the unnecessary loop. Since, historically a loop has always
>> existed for the repeat hypercalls, add a WARN() to catch any issues.
>>
>> Also, nmi intervals are rather large, in seconds. Any hypercall that
>> is stuck for that long is unacceptable. Remove touch_nmi_watchdog()
>> to catch such bugs.
>=20
> What bugs are we trying to catch here? That exist in the hypervisor? If=
 so,
> I'm not sure we should upstream that change and worsen the guest experi=
ence
> with WARNs to help improve the hypervisor. That part of the change, at =
least,
> should remain in a testing patch out-of-tree in some sort of CI branch =
to catch
> hypervisor perf regressions, IMHO.=20
>=20

I believe this patch is a result of conversations with Michael
Kelley[1].

The primary motivation is to remove the duplicated loop logic from the
handling of hypercall timeouts on CVMs[2], not to catch bugs.

We are essentially moving the loop logic, so this code is already being
touched. I think Mukesh provides a good reason why
`touch_nmi_watchdog()` is not worth keeping.

As for the WARN(), your question of what bugs we are trying to catch is
worth considering.


[1] https://lore.kernel.org/linux-hyperv/MN2PR02MB6863FF662BD4BD71FFE9A25=
BD4542@MN2PR02MB6863.namprd02.prod.outlook.com/
[2] https://lore.kernel.org/linux-hyperv/20261216221443.1983133-4-mrathor=
@linux.microsoft.com/

--=20
Regards,
Kameron


--------------U6Ew7v0j27Yj00SXUGOtHD4F--

--------------ejdU1aAhT8yR0VAQL1JqjZfC
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

iJEEARMIADkWIQQ6ZJyn7oYuVMHm0np8OnL/BGG3DAUCayMelhsUgAAAAAAEAA5t
YW51MiwyLjUrMS4xMiwyLDEACgkQfDpy/wRhtwzRvwD+IbxKicbWlAheC2GnHBbu
IMUrYJgFBoc1hmcze29796UA/joL5ohNousV+bvgB3ExNnLnTfH0e4VThK7l9TqA
jqC4
=DXQ7
-----END PGP SIGNATURE-----

--------------ejdU1aAhT8yR0VAQL1JqjZfC--
