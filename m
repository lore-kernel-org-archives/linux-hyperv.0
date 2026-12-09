Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821823;
	b=0MqMLIVMvFd0A9P0VsYbZ+egsSGxVh2HYuVbSIHz/LMJ23r5cD1iCifG3wiolyXBGLB6
	 Ya7Xb/mpPj2pq0sCHClMIMBUb0j9zbraILqhVNAjdj/vlx5RPJE+6+iyuku08DO39AX8E
	 xy1hD8EstyV+A+x5j2vz7DmLAjfHBAvNA3I01hj4nDrzAKcoh/LpRIS5bWOrpjb/Z7tF1
	 5+/pH8MZT+AE/aANTjIL7xqN5RStaO8FjSteoYAHYdXikd8m9RzTCQhN+1SLIA6e0CckJ
	 IisgNRo8D2Uq8PdyDnKFnOy6hCnj7JhZ5cinmHod2mND2D3q4Hn+2iRM4pkUV26chUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821823;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nwwLUtqmgOo+/373PHtzmWju6k4ZhcNDe04VGxTHA9s=;
	b=QBqtd2OA5cFN5AE6BaQSvmETuCDmTwqJVJVpdJn6IPIhERMouFg+9zDTY7QIFOdYF69c
	 xFE7e+55eVEGK1laiG+xLkp5x6K74d1rq9gerhlolV+NxlUOVt3ni/wmJ2JTdmFirjrvD
	 WTBaSHqCnhZTcB1JeU6+qm6kBpNrLxrC9JgTC6gQZqHwK1YrEe+TkoYhKI8ACnqVbjfs8
	 1W2yM2G4Z19NUJLV4C1U1sE05js/trMdi2sx6QgVyZC21UNnNUrBCOz8LdZD2gbwGo5Bn
	 y56ImPMzUyM+PsepQ6HfVStgm6FJPXjRRUnEMddYyqdrCDNz7fraNkhe+XDjSIxZjcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8874wXi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A484606A32D
	for <linux-hyperv@vger.kernel.org>; Wed,  9 Dec 2026 13:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8874wXi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5796C1F0092B;
	Wed,  9 Dec 2026 13:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821823;
	bh=nwwLUtqmgOo+/373PHtzmWju6k4ZhcNDe04VGxTHA9s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O8874wXiOUs15pHrL4PdLICg+oSkKIpz+9E91xSI/W5qrH6qO+ck0XQAgWOt2DAht
	 mDqzgPh6gEiqAJ5SMGL8ySu7ItRipyKocrcBmbGmNsPuZ/Khxo750O45kTHG9tPGFr
	 4Rr9YQLZ8HiCsctLgNqkWpefUOsNNbGjyGV2WfXI0Hq3V7UWnL+msIUQSD3B8+aho6
	 ZfDks1/71q+tgNxqrdJc4OowIfzBt7Nc59P6M0GRYJARtISv/G+5wHYUL8UvxKeS+P
	 dhNeCSuMaP7utErooiEIDQ8DipXjveJN6mvFKk49Wo0zqeDI7bqfy6DHkr1Kpm8u+A
	 NAU3HBhQb/7Dg==
Message-ID: <sashiko-outbox-258775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] hv_netvsc: fix dma_range use-after-free and SWIOTLB
 leak
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zizhen Liu" <pointerliu@126.com>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261208130836.3872274-1-pointerliu@126.com>
References: <20261208130836.3872274-1-pointerliu@126.com>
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
Date: Wed, 09 Dec 2026 13:10:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] hv_netvsc: netvsc_dma_map() publishes dma_range without
  release ordering
- [Medium] hv_netvsc: unconditional xchg() in netvsc_dma_unmap() slows
  TX completions
--

commit 8247cef162592d1e681c779f1146f07a1b67a92c
Author: Zizhen Liu <pointerliu@126.com>

hv_netvsc: fix dma_range use-after-free and SWIOTLB leak

This commit unwinds partial DMA mappings on failure in netvsc_dma_map(),
assigns packet->dma_range only after all pages are mapped, and uses xchg()
in netvsc_dma_unmap() to clear packet->dma_range before freeing it.

> diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
> index fc6548b16c91e..f90845472cd0d 100644
> --- a/drivers/net/hyperv/netvsc.c
> +++ b/drivers/net/hyperv/netvsc.c
> @@ -1007,20 +1007,22 @@ static void netvsc_copy_to_send_buf(struct netvsc=
_device *net_device,
>  void netvsc_dma_unmap(struct hv_device *hv_dev,
>  		      struct hv_netvsc_packet *packet)
>  {
> +	struct hv_dma_range *dma_range;
>  	int i;
> =20
>  	if (!hv_is_isolation_supported())
>  		return;
> =20
> -	if (!packet->dma_range)
> +	dma_range =3D xchg(&packet->dma_range, NULL);
> +	if (!dma_range)
>  		return;

[Severity: Medium]
Does this unconditional xchg() regress TX completion performance in
Isolation VMs?

netvsc_dma_unmap() runs on every completed SKB in netvsc_send_tx_complete().
Small and medium packets copied into the send buffer have page_buf_cnt =3D=
=3D 0
and packet->dma_range =3D=3D NULL, so this adds a serializing atomic RMW and
dirties the skb->cb cacheline even when no DMA mapping exists.

On the TX completion path, vmbus_request_addr() already guarantees unique
SKB ownership, so the concurrent unmap race is limited to RNDIS control
requests.  Checking `if (!READ_ONCE(packet->dma_range)) return;` before
xchg() would avoid the atomic RMW on the fast path.

[ ... ]

>  		/* pb[].offset and pb[].len are not changed during dma mapping
>  		 * and so not reassign.
>  		 */
> -		packet->dma_range[i].dma =3D dma;
> -		packet->dma_range[i].mapping_size =3D len;
> +		dma_range[i].dma =3D dma;
> +		dma_range[i].mapping_size =3D len;
>  		pb[i].pfn =3D dma >> HV_HYP_PAGE_SHIFT;
>  	}
> =20
> +	packet->dma_range =3D dma_range;

[Severity: Medium]
Can this plain store publish packet->dma_range before the dma_range[]
entries are written?

For RNDIS control requests, get_rndis_request() links the request onto
dev->req_list before netvsc_send_pkt() and netvsc_dma_map() run.  Without
release ordering, the compiler or a weakly ordered CPU can reorder the
publication ahead of the dma_range[i] stores:

CPU0                              CPU1
get_rndis_request()
  list_add_tail(&dev->req_list)
netvsc_dma_map()
  packet->dma_range =3D dma_range   (reordered ahead of dma_range[i] writes)
                                  rndis_filter_receive_response()
                                    netvsc_dma_unmap()
                                      xchg(&packet->dma_range, NULL)
                                      dma_unmap_single(..., 0, 0, ...)
                                      kfree(dma_range)
  dma_range[i].dma =3D dma          <-- use-after-free

This leaks the SWIOTLB mapping and allows a slab use-after-free write when
an early host completion arrives concurrently.  The unmarked plain store
packet->dma_range =3D NULL in netvsc_send_pkt() also races with xchg() under
KCSAN.

Publishing with smp_store_release(&packet->dma_range, dma_range) here and
initializing with WRITE_ONCE(packet->dma_range, NULL) in netvsc_send_pkt()
would pair safely with xchg().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208130836.3872=
274-1-pointerliu@126.com?part=3D1
