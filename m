Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798838126;
	b=QHqc0Ouig6LQFg5Y0kYN6P/J0EcYq4DPE3FJpQgK71Of5pN7KTql6pHhFY35GDEgST7h
	 j5jkKyNSH4bZuwRmdUtwjuaWKKR+VMPyAGDC1kL6bvv5QMYmV6s5SaASG8dALRClGJd5W
	 9G0fnRFGRBc0vnvm3/YFJSHb2TZS83NrxT+4zuXXZBcUo11p9LBUDYzUuONoCrUBD4g9b
	 Mai4rHfY58FaDhZsfxCNfo4cQEEIY31XxMm0vYOYET2+Hd/3HCapPi5CPe7DLiqfO8d5r
	 YVkn5JPVvCV03dWVU+YUVUFa1yp7k8kxtwX3KmilXjzk77Wf4E0plyeG0t32FmKv6qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798838126;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nKeBcdtGnRAs7gbnlvE7BuaHTBA7VAwiD2E1DgrpcjI=;
	b=TsWugff6V96IPOZixzJAdm/nCSPJC+0n8NZ+QlafQUgVi6obuVG2JmD1FhfzqpjJLfnF
	 OCv3U44rnnOPSO7NJeLj/88I1+tigogubhFMv45Rs0V2cr1CbMeSxXsvK2fU70GgyM3yD
	 miV52dQoo+DmJzYa3ykM1Bicgx3agLLNgycYhKohlYEUZpXkOXe87O8D4KE/mNkc3wSbc
	 WlGMZKyVqunLmxh4Yptc4RLiJuGnNXwpdXECDpDL4qfhCSSUp7HrPV3r3j5jsJoIBh0Dq
	 e+Rj5TIwlFB3spxvRQWAYqb2eaQ6DFvNIvCJnT3huuxQSpD8eDQ5iKQtxkqUmxaBfuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWzyXuol;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE55606A31F
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 21:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWzyXuol
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86C1A1F000CA;
	Fri,  1 Jan 2027 21:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798838125;
	bh=nKeBcdtGnRAs7gbnlvE7BuaHTBA7VAwiD2E1DgrpcjI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IWzyXuolHBk8UUtEHOKa6MNICYS+dpkfFKuo0cWkSC+oJU7L8GRQSM+Y8bSeT/AFf
	 h6BRdIvGyIasDrHWtF5cCifUX0emnZM3wdAqDFp2G3aOX7qH7zOCHF2j1qCvdU6LiJ
	 8+vsg+rzskwLmmqbGSFBbqlwFAXS4oWq+KTedrPpJl2/fXsPAHWYDCCAjOF9d3E1g8
	 eo1HMFmdYGYKtJNVwDghVLgIyzrIivi2cdPV12LZTqHPrPiYI32u9EU6LzHllekDEN
	 GHEctgUkhR1O01xGzIcgNoxIIErIlfCgROOOOCEGjJjT6zmhMHgzZ72xKGtZ5e96t7
	 puw1+//oKNGfw==
Message-ID: <sashiko-outbox-295033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] Drivers: hv: hv_balloon: only free ballooned
 pages on unballoon
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Madani" <tristmd@gmail.com>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20270101210451.2817335-3-tristmd@gmail.com>
References: <20270101210451.2817335-1-tristmd@gmail.com>
 <20270101210451.2817335-3-tristmd@gmail.com>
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
Date: Fri, 01 Jan 2027 21:15:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hv_balloon: send_balloon_response() holds BH spinlock across
  VMBus send
--

commit 87282ad8caf359e2cca68dd5063fdb15ba819ba5
Author: Tristan Madani <tristan@talencesecurity.com>

Drivers: hv: hv_balloon: only free ballooned pages on unballoon

This commit tracks ballooned pages in per-2M-block bitmaps stored in an
XArray so free_balloon_pages() only frees PFNs that were actually
ballooned and reported to the host.

> diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
> index 5856def2d6b7d..a67dd3f418521 100644
> --- a/drivers/hv/hv_balloon.c
> +++ b/drivers/hv/hv_balloon.c

[ ... ]

> +/*
> + * Send a balloon response and, if that worked, mark its pages as balloo=
ned.
> + * This is done under the lock so that the host can return a page as soo=
n as
> + * it was told about it, but not earlier.
> + */
> +static int send_balloon_response(struct hv_dynmem_device *dm,
> +				 struct dm_balloon_response *bl_resp)
> +{
> +	union dm_mem_page_range *range;
> +	struct balloon_block *block;
> +	unsigned long pfn;
> +	int ret;
> +	int i;
> +
> +	guard(spinlock_bh)(&balloon_blocks.xa_lock);
> +
> +	ret =3D vmbus_sendpacket(dm->dev->channel, bl_resp, bl_resp->hdr.size,
> +			       (unsigned long)NULL, VM_PKT_DATA_INBAND, 0);
> +	if (ret)
> +		return ret;
> +
> +	for (i =3D 0; i < bl_resp->range_count; i++) {
> +		range =3D &bl_resp->range_array[i];
> +		pfn =3D range->finfo.start_page;
> +		block =3D xa_load(&balloon_blocks, pfn / PAGES_IN_2M);
> +		bitmap_set(block->ballooned, pfn % PAGES_IN_2M,
> +			   range->finfo.page_cnt);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can holding balloon_blocks.xa_lock with bottom halves disabled across
vmbus_sendpacket() and the range_count loop cause softirq latency and
lock contention during ballooning?

hv_ringbuffer_write() drops outring_info->ring_lock before calling
hv_signal_on_write(), because vmbus_setevent() -> vmbus_set_event()
issues a synchronous HVCALL_SIGNAL_EVENT hypercall when monitor pages
are not used or the channel is low-latency.

Under guard(spinlock_bh), that hypercall and up to 510 xa_load()
lookups in the 4 KiB fallback path run with softirqs disabled on every
DM_BALLOON_RESPONSE packet.

Notifying the host while still holding balloon_blocks.xa_lock also
means an immediate unballoon response sends the balloon_down() ->
free_balloon_pages() tasklet straight into spinning on the lock in
softirq context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101210451.2817=
335-1-tristmd@gmail.com?part=3D2
