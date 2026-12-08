Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709934;
	b=niusQJK4Un1ML/yKjxdmw9ACZsUH7QLUEX9Dco2mU91HNwUK6P2ZMo2Go0P5wwtTZMLp
	 3rxZR7PyO1d6ybNrXmhK8UB/Aqzmytr3AaoGVnw2z41ITq8UmwX1wl7Kk1JCak/ni8a62
	 sGp+bAcEv3IaAZDiFMalGpuFHpGLsH63OXnZWcpqZtJGb0zUTEJepSN72Rl48W7z5WCyW
	 kspRyDp3mM3wCJoHz16MNAe+KYA6syxnbXGLy5TAOI+Bjza4Ljasy6p1I6T1F4z+SutVw
	 AOR9/j/LSXxMvEoCm44egFFh2IEZmS+T+9+U7rlOzWuhDgN7Nt/PzkitvMA8/TY2dBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s1XA+rLqvp64IPX2wfQ6ngMP57o5sc8hO5BI4U/Xv+I=;
	b=KreaMkEBm3DMvr7Wt0kU5MBFuaogswTiGhQd/NroUCLRw4aMbC/51ejJJpwaWSOy4sn+
	 jH8IcC/G8eF9CN3yzIn5WxB7fu+LP+CG3l/iusK/22OtKPyF7KTgKgBn2MzhXowozllnH
	 YTD8+QJ7CyhV5RltTfQvVPAGkcI9cMXCbSGNdnMnu8qAVozgFhJPzIvkoZtN+AH7dbAu3
	 6X+edwe+mzRxsA6htIAIrJYFN2GrUQoSkoYvel8t/mDzJEpykaXWlOw+xWRpBMu1AYmce
	 AGeGyodWl1lvqlS+zXH6ZQE9EbgbfAdY2/ejwuY9n2oqiTk6iDv4tA3R39bpsHVJoGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EK4MgCBI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7FE606A330
	for <linux-hyperv@vger.kernel.org>; Tue,  8 Dec 2026 06:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EK4MgCBI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DDC51F00A07;
	Tue,  8 Dec 2026 06:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709934;
	bh=s1XA+rLqvp64IPX2wfQ6ngMP57o5sc8hO5BI4U/Xv+I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EK4MgCBIYYcXARWI4cPApT+asStVQMmclxp333j098dC1qUeYAk/XAdvb9t6vaBBZ
	 b/lPLlSoorfEOvFCfFzaB5w59WHnP3j2TtE6wuqX/LVr87sN2cNUSISC1sbFkBLBxH
	 WiTYzrJswop1PNkpLW4O/0LcQYNUMDtOGVppd6lsbJz8lvL1NPHlFb/hT4R8wrx8uY
	 qT3YEqBsPu+pM1kyfQ5VQOxs6snLsZ04QTWQNYBOvuHU9y59BADvZzz39HrRwgkc27
	 Hf7HaLCas2f5KEBw6mb1YTS3kuKKXW5vUMzqKnDSSo37aGtLK5wB/x/TVa+ZPHqpX8
	 6QLKfbzNvGUpA==
Message-ID: <sashiko-outbox-255851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/9] net: hv_netvsc: disable a sub channel NAPI exactly
 once
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erni Sri Satya Vennela" <ernis@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261207060510.511998-6-ernis@linux.microsoft.com>
References: <20261207060510.511998-1-ernis@linux.microsoft.com>
 <20261207060510.511998-6-ernis@linux.microsoft.com>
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
Date: Tue, 08 Dec 2026 06:05:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: hv_netvsc: unlocked napi_enabled flag races NAPI enable,
  disable and del
- [Low] net: hv_netvsc: missing Fixes trailer for ac5047671758
--

commit 9a1980a4cf1013fc203e9145b6ff940bd4be35df
Author: Erni Sri Satya Vennela <ernis@linux.microsoft.com>

> net: hv_netvsc: disable a sub channel NAPI exactly once
>
> A failed subchannel OPEN disables NAPI, but device removal may disable
> it again. A second napi_disable() without a matching enable can hang.
> Conversely, primary-only fallback can delete NAPI for successfully
> opened children without first disabling it.
>
> Track enabled state per channel and use an atomic claim to avoid
> duplicate disable calls. Use the helper in OPEN failure, fallback,
> removal and initialization cleanup, and disable child NAPI before
> deleting it during fallback.
>
> Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>

[Severity: Low]
This fixes a standalone hang in netvsc_device_remove() when a subchannel
vmbus_open() fails.  Should this include:

  Fixes: ac5047671758 ("hv_netvsc: Disable NAPI before closing the VMBus ch=
annel")

> diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_=
net.h
> index 4841367fdab2f..503f844fe04c5 100644
> --- a/drivers/net/hyperv/hyperv_net.h
> +++ b/drivers/net/hyperv/hyperv_net.h
> @@ -1136,6 +1136,7 @@ struct netvsc_channel {
>  	void *recv_buf; /* buffer to copy packets out from the receive buffer */
>  	const struct vmpacket_descriptor *desc;
>  	struct napi_struct napi;
> +	atomic_t napi_enabled;
>  	struct multi_send_data msd;
>  	struct multi_recv_comp mrc;
>  	atomic_t queue_sends;
> @@ -1149,6 +1150,23 @@ struct netvsc_channel {
>  	struct netvsc_stats_rx rx_stats;
>  };
> =20
> +/*
> + * Disable a netvsc channel NAPI exactly once.  napi_disable() leaves
> + * NAPI_STATE_SCHED set and spins for as long as it is set, so a second =
call
> + * never returns, and it spins holding the netdev instance lock, which w=
edges
> + * every other netdev_lock() user and through them RTNL.  netvsc_sc_open=
() and
> + * the sub channel setup fallback are not serialised against each other,=
 so
> + * claim the disable atomically.  Return true if this caller performed i=
t.
> + */
> +static inline bool netvsc_napi_disable(struct netvsc_channel *nvchan)
> +{
> +	if (atomic_cmpxchg(&nvchan->napi_enabled, 1, 0) !=3D 1)
> +		return false;
> +
> +	napi_disable(&nvchan->napi);
> +	return true;
> +}
> +

[Severity: High]
Can clearing nvchan->napi_enabled before napi_disable() completes allow a
concurrent teardown to delete or free nvchan->napi while it is still enable=
d?

When vmbus_open() fails in netvsc_sc_open(), netvsc_napi_disable() clears
napi_enabled before napi_disable() acquires netdev_lock() or finishes:

CPU0 (netvsc_sc_open)             CPU1 (netvsc_subchan_work)
vmbus_open() fails
netvsc_napi_disable()
  atomic_cmpxchg(1 -> 0)
                                  netvsc_napi_disable()
                                    atomic_cmpxchg(1 -> 0) !=3D 1
                                  netif_napi_del(&nvchan->napi)
                                    <-- deletes still-enabled NAPI
  napi_disable(&nvchan->napi)     <-- operates on deleted/freed NAPI

If netif_napi_del() acquires netdev_lock() first, __netif_napi_del_locked()
hits WARN_ON(!test_bit(NAPI_STATE_SCHED, &napi->state)) and leaves
&nvchan->napi in napi_by_id because napi_hash_del() only runs in
napi_disable_locked().  Once netvsc_device_remove() calls
free_netvsc_device_rcu(), the dangling napi_by_id entry and the in-flight
napi_disable() become a use-after-free.

There are two related races with the unlocked napi_enabled flag in
netvsc_sc_open(): napi_enable() runs before atomic_set(&nvchan->napi_enable=
d,
1), so a concurrent fallback can observe 0 and call netif_napi_del() on an
enabled NAPI (and reversing the order would let fallback call napi_disable()
before napi_enable() clears NAPI_STATE_SCHED and spin forever).
netvsc_sc_open() also checks chn_index >=3D nvscdev->num_chn without
serialization against fallback resetting nvdev->num_chn =3D 1, so a racing
worker can call napi_enable() after netif_napi_del() and leave the NAPI
enabled in napi_by_id when nvdev is freed.

Serializing NAPI enable, disable, and delete under a real lock (such as
netdev_lock() with napi_enable_locked(), napi_disable_locked(), and
__netif_napi_del_locked() plus a teardown state) and draining subchannel op=
en
work before teardown would close these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207060510.5119=
98-1-ernis@linux.microsoft.com?part=3D5
