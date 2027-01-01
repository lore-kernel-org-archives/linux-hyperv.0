Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815137;
	b=Ynofmt3TJkw3ttILBf4seG+ohU4fKys2BtggV/iMbicyUXSfQqGS35GkqB1AJQW96BZo
	 h2BUPkxEl/QYDHJ4tN+A5Rq5w87AQIiIjv+pYkm2KvU3iuBXDnCXSznGLGRu6UT+5mTBH
	 M0+h3FKDUR063GuqVbBTQYiSTKdSx13iX1z3Ttg4Amjujo8O3AWvOfphgLKaAM/N8PYPX
	 CqAd8a4Pu6hRDCAC2rTVFh7l4LhzPCpEx2YJqBPK59GJbQGxt9eAiS04xX0J3hfUgYwpT
	 +JwRSuWvCijmROp2UAZ38Gpyb8GG9Pp4jOXzdE3f8VILL2se9VKTDYSyd4WrvCmSuUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815137;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ko7jajmdEADp8S0pCG3GvqGzfMiwzXO/uJmsJZied60=;
	b=1Vi1GCucqwyD8tX5QNJ9GA1gJC2tFui+aTHSd7OJEz9ASCVaVlJl+SUDY+PP/NuT67rE
	 c1a/ciAvm5zRWhcdhoIQs/8bjK5kzNiCa8oUQ101lr/Kijs3Ho25BgNDkpPQ02nXq3LQF
	 U7KaeV1lGbiqNpc5BCMd3IhRJFgJmqQwmT9+bFB8K2FEXwx+vsqs8XAOhY5o5/YM7QjHq
	 Udu1gizxQsuKTOqReyw3M//Wf/npJpbpWJvadJLZve4Zfkc1zVvYuHo4vie4GgXDrvECp
	 wNq3mFfm67e2LBj8r1/2U/OlDclk/j59gIeqCC7/WCYS0TV8kB9/368lHbw0RPa85Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZGYlsC5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD45606A31F
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 14:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZGYlsC5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69B4D1F000C4;
	Fri,  1 Jan 2027 14:52:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798815136;
	bh=ko7jajmdEADp8S0pCG3GvqGzfMiwzXO/uJmsJZied60=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lZGYlsC5dFmPjSiOkol6ezhrEiCbdXyg9N5c1osku91n4Ar3NdUaXGSrgzGxMkYl7
	 n6py8MtZmTftnAXulghkptXzLAHh9Vl03w9k4lqAtWNtNVfbFU5noqge0EekmNcSlw
	 kXU4xf0BRzgnBKH2bbV0xI1Jwc8RiQ8Lwf/boPEbmsqM1Uc5OUQchXfI7CxfPgCSfQ
	 em/s6PeTFy+Ln6p8NzG/UtS4N3fq2iupYEwIss3QEvWBn210tDi1xswzaYWe2IlQqU
	 DIj+0bIDPk6I7mhkm8i6VlwuPdbBZEAYVezBUXMQggRtiLH+q9ACJdlcnteXpYKW6s
	 KjFzXqxtMtMyA==
Message-ID: <sashiko-outbox-294800@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] Drivers: hv: hv_balloon: validate the length of
 unballoon requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Madani" <tristmd@gmail.com>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20270101144222.2342427-2-tristmd@gmail.com>
References: <20270101144222.2342427-1-tristmd@gmail.com>
 <20270101144222.2342427-2-tristmd@gmail.com>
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
Date: Fri, 01 Jan 2027 14:52:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hv_balloon: balloon_down() latches unballoon_failed across
  transactions
--

commit 0abaa68500680adf1d0207f6856979b87ce958aa
Author: Tristan Madani <tristan@talencesecurity.com>

Drivers: hv: hv_balloon: validate the length of unballoon requests

This commit validates the received length and range_count in
balloon_down(), and tracks rejected unballoon requests with
dm->unballoon_failed so multi-message transactions are not confirmed
after a failure.

> diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
> index 39c1b793a8934..4caf456f45c42 100644
> --- a/drivers/hv/hv_balloon.c
> +++ b/drivers/hv/hv_balloon.c

[ ... ]

> @@ -1340,14 +1346,32 @@ static void balloon_up(struct work_struct *dummy)
>  }
> =20
>  static void balloon_down(struct hv_dynmem_device *dm,
> -			 struct dm_unballoon_request *req)
> +			 struct dm_unballoon_request *req, u32 recvlen)
>  {
>  	union dm_mem_page_range *range_array =3D req->range_array;
> -	int range_count =3D req->range_count;
>  	struct dm_unballoon_response resp;
> -	int i;
> +	u32 range_count;
> +	u32 i;
>  	unsigned int prev_pages_ballooned =3D dm->num_pages_ballooned;
> =20
> +	if (recvlen < sizeof(*req)) {
> +		pr_warn_ratelimited("Unballoon request too short: %u bytes\n",
> +				    recvlen);
> +		dm->unballoon_failed =3D true;
> +		return;
> +	}

[Severity: Medium]
Can setting dm->unballoon_failed here suppress the response for a later,
valid unballoon transaction?

If a truncated DM_UNBALLOON_REQUEST is a standalone request or the last
message of a transaction, dm->unballoon_failed stays true.  The next
valid transaction then frees its pages in free_balloon_pages() but skips
sending DM_UNBALLOON_RESPONSE, desynchronizing host and guest state.

If an earlier chunk already set dm->state to DM_BALLOON_DOWN, this early
return also leaves dm->state stuck there until a later message runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101144222.2342=
427-1-tristmd@gmail.com?part=3D1
