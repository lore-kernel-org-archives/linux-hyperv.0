Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829133;
	b=OlatBfHaHNKfLTOrNSPzqJADixCwzRIJc+jef+jR5ifjK9ACdQxSoy6OCpU82aDQOXJL
	 CDeQKm324amjYvrJPubcAiAKic+UKD5ABbKFWEXdyc3EKaXjHrUOXUU0fswYXPm8KrNzT
	 2GaYFeIYpJ0XaC1S69qeOvw37ml9T9KahSqHwiqCXjdtOywqseQXE498DEsDCGGb1dkqO
	 sJw1YMQ+n06Ax8wGUKBte+bbl192x8KUYKs9zE5fe28YhMbrOHmhbib5WxQnXzj5CMz4Y
	 fTZS1aF0Eyy6iAgx52mOfmZIhRhtOZ7exbVCKbrJapCv8wiBZYvO7omtY3mI+YtzC2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829133;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UB6lNEzidR/dFcuavSUitsnodWPPOHmar0X+1Sk6PLQ=;
	b=C0xKv6wM2PEDci66jXjTioTkL0S/iOML39tdi5fswS8M5oQj/3jGl+WiHbT3ODvYoyxg
	 6+/5VGS8DF4uCzCAducbi18QVmV0KaXNXs5uKunoTX/lmYciNde6Fyg2Lfc3LyIA4xPxk
	 XhaPVIengWq/4OnBVUZg2wC9sJjuPwDPSA3FT/IQ+tI/mL6l6/RrfP8YsjcYCWAj+nuLC
	 pNZPZi6IuC6z3ezHHLninv9YlG9KCb+3OGfrS0LwNZxeT3RSf0f1qEt/eUvYIHBIgjoeM
	 sjMEi73E8BFcXnmNjx7vGqAoPtYCcTmN7A54aSORbiA/+2YwoowhMb4JQj6j/BobNlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cA83mCFj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA7D606A31F
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 18:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cA83mCFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CFF81F000C4;
	Fri,  1 Jan 2027 18:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798829133;
	bh=UB6lNEzidR/dFcuavSUitsnodWPPOHmar0X+1Sk6PLQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cA83mCFjZgYOUeuWrnZpGYvVVko8VVsw3/3MdVbc/akJ9MxiT4fAwhxPdLSlsqbY4
	 Z45vgufKPfB3yb0xkbmZRtk+N8Qo6S94chCFBp2iB9txGrTTpbQc61yHVtObphCYZl
	 UJ/DShvcOwu1DhuEi08DviND9v79X+I8rguUevRHEnlZfphBpxPk0U3rhjmoGbW4sF
	 WSmoUBvEvAcEOH5VQvR5cJslzqr2J/hFPbegxsvzR40G67YMrk3loWnIE60wNCsI5k
	 +21Utd+5VukchAtvECjvqoQa2McVBOxGg82J55fs+xeSlEXAE7IEmWVtuMChBz+825
	 /jeVWU/DWS9yQ==
Message-ID: <sashiko-outbox-294924@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] hv_netvsc: clamp pkt_alignment_factor to prevent
 shift overflow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Madani" <tristmd@gmail.com>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261231184518.4045250-1-tristmd@gmail.com>
References: <20261231184518.4045250-1-tristmd@gmail.com>
Content-Type: text/plain; charset=utf-8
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
Date: Fri, 01 Jan 2027 18:45:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hv_netvsc: clamping pkt_alignment_factor to PAGE_SIZE breaks
  RNDIS contract
--

commit cf420d3ef14251b6ddfecf2364697a2d98debc13
Author: Tristan Madani <tristan@talencesecurity.com>

hv_netvsc: clamp pkt_alignment_factor to prevent shift overflow

This commit clamps init_complete->pkt_alignment_factor to ilog2(PAGE_SIZE)
before computing nvdev->pkt_align in rndis_filter_init_device().

> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis=
_filter.c
> index 9622513275069..7ecb721ce694d 100644
> --- a/drivers/net/hyperv/rndis_filter.c
> +++ b/drivers/net/hyperv/rndis_filter.c
> @@ -1118,7 +1118,9 @@ static int rndis_filter_init_device(struct rndis_de=
vice *dev,
>  	if (status =3D=3D RNDIS_STATUS_SUCCESS) {
>  		dev->state =3D RNDIS_DEV_INITIALIZED;
>  		nvdev->max_pkt =3D init_complete->max_pkt_per_msg;
> -		nvdev->pkt_align =3D 1 << init_complete->pkt_alignment_factor;
> +		nvdev->pkt_align =3D 1 << min_t(u32,
> +					      init_complete->pkt_alignment_factor,
> +					      ilog2(PAGE_SIZE));
>  		ret =3D 0;
>  	} else {
>  		dev->state =3D RNDIS_DEV_UNINITIALIZED;

[Severity: Low]
Should rndis_filter_init_device() reject an out-of-range
pkt_alignment_factor instead of silently clamping it to ilog2(PAGE_SIZE)?

Per MS-RNDIS (struct rndis_init_c in include/linux/usb/rndis_host.h),
pkt_alignment_factor is at most 7 (128 bytes) and sets the alignment for
batched messages.  Clamping it with nvdev->max_pkt enabled accepts invalid
responses instead of returning -EINVAL like netvsc_init_buf() does.

On a 4 KiB guest with the default 6144-byte send_section_size, clamping a
large factor to 4096 still lets netvsc_send() and netvsc_copy_to_send_buf()
pad frames by up to 4095 zero bytes and batch a second RNDIS message at
offset 4096 via cp_partial.

Using guest PAGE_SIZE also makes wire-protocol behavior diverge by guest
page size rather than fixed HV_HYP_PAGE_SIZE: on 64 KiB guests, clamping to
65536 exceeds NETVSC_SEND_SECTION_SIZE and bypasses send-buffer copying
entirely.

Validating pkt_alignment_factor against a fixed protocol limit (such as 7)
and returning -EINVAL, or disabling batching with nvdev->max_pkt =3D 1, wou=
ld
avoid fabricating an alignment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231184518.4045=
250-1-tristmd@gmail.com?part=3D1
