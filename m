Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709938;
	b=G/9wU49SVE8JpuGRhGmnMjqXRCsrCId4p0o2/DjrBkUnwGlJzN61G0toXvKIv4xlJPhc
	 gxPVJwdON3KLWkhyuDBvPS3H2AKqdezO/1nGtqGh9afviX/+lgGnWjFCOJmRSCvjloT3a
	 LinrcoMJ2l2iKJ2zfnVems0G2Hc4M3VpLtwBwgGDBz9LqjHG3+Yveg0fJS+N+vqQrQtTS
	 corsxGuLQ1l+riFiAgpV/IAbR8u9t3wGTY/1wVnUFo5Sn/xt8FM5x0nnVgp6tKNWahb78
	 0TSayvt/JngkWcRnYngZxI0ZcUpRIGFfkhJ7LGALpXJ7+GisSjTcAyRJ6DCW4qJYMKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709938;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8iZ3l1N4StpCqxOKNQTpTTWUdwqN/+mRKrWObz4nR/g=;
	b=xz9EEz6ebfBWxIA7s9PSFUSl8e9KUmFrtqrCwUJDdCHCRDvcgUZISXuZge4fRQ6vMO/6
	 1QuVr1TE8fI6jrj+wB5Rzv4gANaUaazvazy0GuAEHWDfQ531gsa2s73asqCOCuUSmj/OZ
	 hrb06ozyiyiODMjjBy7e+vwbfqghMM+Zvgk4DSEoHt+Lgd0nYD8r3Oyi9huxPnSnaRere
	 kStXhN3aP8RCukHjIDT2iITJZHir1LmtV5L0Grt72MTPcKXfuPvksPZ0+Fsyi71Qw9EG0
	 lR2fMShLAP/k8ROME+ntkrmR+yYtF2AfIwY+B5VdpMNccsbDZ4KM75jEVk/FyxghYNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5iXkrKm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA57D606A31D
	for <linux-hyperv@vger.kernel.org>; Tue,  8 Dec 2026 06:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5iXkrKm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 627271F00936;
	Tue,  8 Dec 2026 06:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709938;
	bh=8iZ3l1N4StpCqxOKNQTpTTWUdwqN/+mRKrWObz4nR/g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=W5iXkrKmEoN3e3DyuEHPQE2e91o1lnO7izd0wE5i7O1Jn3YgcTEsujfEzdkQL7Tqz
	 PWTGs7Ma2zcd6OyfUa8eHpl63En41GB1rK2Z6Iwzqg17eprA5F1GcDmeqlsNpsEIsN
	 Tq5PlVlygf+CafDSmlE6PuTWgEgKiSrTuQVlHRqhOT74FXYKAwi7CkVng2EfDufrEQ
	 UkKH3Ktfx93uOAGgWyCK/BqlFdmxjumb0LghmUGsKyWSoA+CWExkf05h+ncHJN+fHq
	 RK6pP/ilYPAsDInl3BZGEEYjOsxvkseE0DNiDhvqPD0+oxbgn20itup8SGaPIiinhP
	 RyVa74VqI8eew==
Message-ID: <sashiko-outbox-255853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/9] net: hv_netvsc: do not touch queue/NAPI association
 outside sub channel setup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erni Sri Satya Vennela" <ernis@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261207060510.511998-8-ernis@linux.microsoft.com>
References: <20261207060510.511998-1-ernis@linux.microsoft.com>
 <20261207060510.511998-8-ernis@linux.microsoft.com>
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
Date: Tue, 08 Dec 2026 06:05:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net: hv_netvsc: unserialized NAPI enable/disable/delete races
  on rescind
--

commit 970618bb8b48174b78ba4ae7e7fcaee1b4b74a02
Author: Erni Sri Satya Vennela <ernis@linux.microsoft.com>

net: hv_netvsc: do not touch queue/NAPI association outside sub channel set=
up

This commit moves subchannel queue-to-NAPI association out of
netvsc_sc_open() into rndis_set_subchannel() under RTNL, and updates
netvsc_device_remove() to clear queue-to-NAPI links for all registered
NAPIs unconditionally.

> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis=
_filter.c
> index 615c0e4402eeb..d4e0bc5b94fec 100644
> --- a/drivers/net/hyperv/rndis_filter.c
> +++ b/drivers/net/hyperv/rndis_filter.c
> @@ -1258,20 +1258,12 @@ static void netvsc_sc_open(struct vmbus_channel *=
new_sc)
>  	 */
>  	napi_enable(&nvchan->napi);
>  	atomic_set(&nvchan->napi_enabled, 1);
> -	netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_RX,
> -			     &nvchan->napi);
> -	netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_TX,
> -			     &nvchan->napi);
> =20
>  	ret =3D vmbus_open(new_sc, netvsc_ring_bytes,
>  			 netvsc_ring_bytes, NULL, 0,
>  			 netvsc_channel_cb, nvchan);
>  	if (ret !=3D 0) {
>  		netdev_notice(ndev, "sub channel open failed: %d\n", ret);
> -		netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_TX,
> -				     NULL);
> -		netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_RX,
> -				     NULL);
>  		netvsc_napi_disable(nvchan);
>  	} else {
>  		atomic_inc(&nvscdev->open_chn_ok);

[Severity: High]
Can an outliving netvsc_sc_open() callback still race on nvchan->napi
lifecycle against netvsc_device_remove() or the netvsc_subchan_work()
fallback when setup returns early on rescind?

netvsc_sc_open() enables NAPI before setting napi_enabled to 1, so a
concurrent teardown can observe 0 in netvsc_napi_disable() and skip
napi_disable():

CPU0 (netvsc_sc_open)             CPU1 (netvsc_device_remove)
napi_enable(&nvchan->napi)
  napi_hash_add(&nvchan->napi)
                                  netvsc_napi_disable(nvchan)
                                    atomic_cmpxchg(..., 1, 0)  <-- sees 0
                                  netif_napi_del(&nvchan->napi)
                                    WARN_ON(...)  <-- stays in napi_hash
                                  free_netvsc_device_rcu(nvdev)
atomic_set(&nvchan->napi_enabled, 1)

Because napi_hash_del() only runs in napi_disable_locked(), deleting an
enabled NAPI triggers WARN_ON(!test_bit(NAPI_STATE_SCHED, &napi->state))
in __netif_napi_del_locked() and leaves nvchan->napi linked in napi_hash
after nvdev is freed, causing a use-after-free in napi_by_id().

Two related races exist with the same atomic_t napi_enabled flag.  If
vmbus_open() fails and netvsc_sc_open() wins the cmpxchg in
netvsc_napi_disable(), teardown sees 0, skips waiting for napi_disable()
to finish, and calls netif_napi_del() while napi_disable() is running.

Also, teardown does not drain in-flight netvsc_sc_open() callbacks before
netif_napi_del() (vmbus_close() runs afterwards), so a callback that
already read nvscdev can call napi_enable() after deletion and re-insert
nvchan->napi into napi_hash before nvdev is freed.

Replacing the napi_enabled atomic flag with a real lock or draining
in-flight netvsc_sc_open() callbacks before deleting NAPIs would prevent
these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207060510.5119=
98-1-ernis@linux.microsoft.com?part=3D7
