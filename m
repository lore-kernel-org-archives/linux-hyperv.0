Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577089;
	b=SDG7D9lClcWJ6wm7skSvMF0L3yBiIVl/i9KZ+yr/zypj/9HFWavHxU1fSqLpMk8IjsNo
	 Bv7z4XOyEvG/NemWHrAtI9GCx4t6MZrsCnFanLXYjt/R4To/fTk+7ql4JsmJmZ9qmWJtF
	 BVD/LGdKDSq6Bt90kkGoKh2+mkiAp1maCatIKbWqFaJnyABSpYwBxG32VeJFyKx3KFf3U
	 WizOBIR3BFeYKQP9Ns/6Fj8TYnusDzrq+oaq8w0D+dGXaw92a7UwwvhoJUMeWFjh/qDsY
	 7GxOUALtvv3lwlMswNrtmRtovhIM/KRfldndv9xb5pqP47K23n5iljqHn5+8K24PLmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577089;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=AOxElS9zfHzsYuih25BHKLnJWV/93SdeQUkutXiXT7c=;
	b=CKylOigk+r63Ozey9SgdMIkfJTVo//k2kEtxmgGMQOiBFtzZsh/ivdh5ob1e2L5687Dm
	 IgqlN8rNlMpMb1dSR27g78k1EI9UxfQP4TaCCUgTGE6iV06ZDV3iX05Ung+i8zOU2aVZI
	 oI5UYcntaMWXPdiFrtxtnK1hzRZKd2G5bu59l1i5M4WBnR6YuPJByFOdhstMmL8V3rnRJ
	 BKzbG45ItPu0clYKL9CkomulPXjRV8MSq5vLvQmTr4nF5Gwk91pS3bRC7F3NIILUTjhMM
	 byL6bf2TDEDtsd4ph78bDOeiPKf+5gJlRwRBJ+mZX3DuIm9GKFRmQsBidzvX0BjHAOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=OPzORg3g;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8070606A33F;
	Fri, 18 Dec 2026 06:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8070606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=OPzORg3g
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 4CE5320B716E; Thu, 17 Dec 2026 22:58:07 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 4CE5320B716E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797577087;
	bh=AOxElS9zfHzsYuih25BHKLnJWV/93SdeQUkutXiXT7c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=OPzORg3g/r9tRaxFeYGe758cUWo56L/p3tno+70HVpZjLkXPZuLCiQ7dtfk2TUysG
	 WXCLvKu5W3FtsKFwYeg7bMWQOasjq3vSbyOOBmmPkGlx4RzqR3FDh1hDz204c0ES/h
	 bElAR6iLLzhO51IAHIxCtyZQ0r1d6F697x6avD84=
Date: Thu, 17 Dec 2026 22:58:07 -0800
From: Saurabh Singh Sengar <ssengar@linux.microsoft.com>
To: wei.liu@kernel.org
Cc: Linux on Hyper-V List <linux-hyperv@vger.kernel.org>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] MAINTAINERS: Add more Hyper-V maintainers
Message-ID: <ayTZf/3PJcfEqk4H@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261217010404.12683-1-wei.liu@kernel.org>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="L/Qqf8WTWH03usDw"
Content-Disposition: inline
In-Reply-To: <20261217010404.12683-1-wei.liu@kernel.org>


--L/Qqf8WTWH03usDw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 05:04:03PM -0800, wei.liu@kernel.org wrote:
> From: Wei Liu <wei.liu@kernel.org>
>=20
> Sort the list alphabetically while at it.
>=20
> Signed-off-by: Wei Liu <wei.liu@kernel.org>
> ---
> Cc: Allen Pais <apais@linux.microsoft.com>
> Cc: Hamza Mahfooz <hamza@kernel.org>
> Cc: Naman Jain <namjain@linux.microsoft.com>
> Cc: Saurabh Sengar <ssengar@linux.microsoft.com>
> ---
>  MAINTAINERS | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 38fdab4554c6..d0b3680c676c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12440,9 +12440,13 @@ S:	Maintained
>  F:	drivers/media/i2c/hi847.c
> =20
>  Hyper-V/Azure CORE AND DRIVERS
> -M:	Haiyang Zhang <haiyangz@microsoft.com>
> -M:	Wei Liu <wei.liu@kernel.org>
> +M:	Allen Pais <apais@linux.microsoft.com>
>  M:	Dexuan Cui <decui@microsoft.com>
> +M:	Haiyang Zhang <haiyangz@microsoft.com>
> +M:	Hamza Mahfooz <hamza@kernel.org>
> +M:	Naman Jain <namjain@linux.microsoft.com>
> +M:	Saurabh Sengar <ssengar@linux.microsoft.com>
> +M:	Wei Liu <wei.liu@kernel.org>
>  L:	linux-hyperv@vger.kernel.org
>  S:	Supported
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/hyperv/linux.git
> --=20
> 2.53.0

Acked-by: Saurabh Sengar <ssengar@linux.microsoft.com>

--L/Qqf8WTWH03usDw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQSOqWrMiH3/c1LKmklbHLbp+maJpgUCayTZegAKCRBbHLbp+maJ
piMPAQCSRItYK24XUmXngyDak7kyIKf/fHxYf8Hx+N58NwGpIwD9FECqO9EY/KKy
ecsFZh6wWl7o4mU8hWIB7IjPpCQKPAU=
=pIbp
-----END PGP SIGNATURE-----

--L/Qqf8WTWH03usDw--
