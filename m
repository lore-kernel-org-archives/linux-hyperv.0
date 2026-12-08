Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709935;
	b=rLKf9AAojNHLV7PrqsCapuSCveveqboljrqVCBho6YNz2phcsKXCLQX+yXo4uQ//Sv0z
	 v6eFj85Pyf8hir/XLpOmHb9u6/sqRV8JTClLciepSUc6IzfB/oq08pENuW5WkiE6wuddh
	 FjzOFex+kOlXgJco11/Lk+RFUtCmTDxgQqRK2lW8rUWCpMc7CPvpCs8DYMoxke+WNOGAr
	 7qimEhO/UZ7g/671PNBGxHcsBdg0vaR3NqxVUcne52RFUGJGQdRu5uxhTDcKm83PnR/L8
	 NkBjoGR1e+j3N8b/oW2fLGlaMYGT3KYi2kAB0sc17HNPcffWlzBnMMoOnmCzlAbjGYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IhMl37jZy+gV3rrOHWdCeLpv8GZWOCD9c9zkNXCi9Vo=;
	b=me4F3Ri2lS6KrmJTv2shxKLwFZUKX+4qY2ubpkrIv5vWKSI5OafJBV48HD3dsp0HFwPP
	 x2YpCYbMjDbmmlqRnj7k9/ApQ79M2PZOJMI/Gcxc/EntLZib3So8AQK0DWNJH41hSh6O6
	 irMjc9IGPrn+jHHIL1Fetlwcw32P2xa2T5mz1/rl9ZFVWLdPj2Oe3wryhoTlBC5Aw6Col
	 4QLPPSoz+fjOiqTB5EPp+wTI2oIV+hwVGjO2wsW+TpfLB6Z2eUtbW1YKeUD2SF1tECXx5
	 Z78qLS6qFpmpX5c21HMI+IkR9H0zvbzKYZ6vw9n/BbVrUFtGJaOiIW5knRkWEU9DVJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GS0AHhpO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12327606A330
	for <linux-hyperv@vger.kernel.org>; Tue,  8 Dec 2026 06:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GS0AHhpO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D20351F00936;
	Tue,  8 Dec 2026 06:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709934;
	bh=IhMl37jZy+gV3rrOHWdCeLpv8GZWOCD9c9zkNXCi9Vo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=GS0AHhpOuEzRcSHKcGdwU6tTSUx5G/Xznnr93On6/tAsQivrocIfqBnU5JXCdAQBr
	 DCSIWTXSetIB/hPD1lDhvGWU5FqgVUBkc4ld9fSZTAIF5lqT99yUmPkhw+xoI18EdM
	 rifzeQ4gBwsiT/TuZOsHQ/amRU8NrsPaAz3CBT1MwFwQoEpH4gP/or1tgWLhkGbBNt
	 YaYO/QnsdDtmAdNRtXWYOcg2Kw4RrFKca0THSm/kyoutFYZ3IfhnPlOggaGKn8QwJ6
	 aDmYb8QBBlsZBkXoC2MqwwkF9rXxrqa0DiIU39NAKRGO8oisUYVDPSf9xarefLL6HY
	 TBJLqTgIYGs1A==
Message-ID: <sashiko-outbox-255852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/9] net: hv_netvsc: give up sub channel setup when no
 sub channel opened
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erni Sri Satya Vennela" <ernis@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261207060510.511998-7-ernis@linux.microsoft.com>
References: <20261207060510.511998-1-ernis@linux.microsoft.com>
 <20261207060510.511998-7-ernis@linux.microsoft.com>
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
Date: Tue, 08 Dec 2026 06:05:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] hv_netvsc: race between netvsc_sc_open() and
  netvsc_subchan_work() fallback
- [Medium] net: hv_netvsc: netvsc_attach() fallback leaves subchannel
  NAPIs registered
--

commit ae9e8776a8727d02dddbadc8f8fffca0bcaf5522
Author: Erni Sri Satya Vennela <ernis@linux.microsoft.com>

net: hv_netvsc: give up sub channel setup when no sub channel opened

This commit counts successful subchannel opens separately so
rndis_set_subchannel() returns -ENODEV when none opened, and tracks
registered NAPIs in num_napi so teardown cleans them all up on fallback.

> diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
> index 0a7040d3cacb9..4bdbbf7788c3c 100644
> --- a/drivers/net/hyperv/netvsc.c
> +++ b/drivers/net/hyperv/netvsc.c
> @@ -117,7 +117,7 @@ static void netvsc_subchan_work(struct work_struct *w)
>  			netif_device_attach(rdev->ndev);
>  		} else {
>  			/* fallback to only primary channel */
> -			for (i =3D 1; i < nvdev->num_chn; i++) {
> +			for (i =3D 1; i < nvdev->num_napi; i++) {
>  				struct netvsc_channel *nvchan =3D
>  					&nvdev->chan_table[i];
> =20
> @@ -131,6 +131,7 @@ static void netvsc_subchan_work(struct work_struct *w)
>  				netif_napi_del(&nvchan->napi);
>  			}
> =20
> +			nvdev->num_napi =3D 1;
>  			nvdev->max_chn =3D 1;
>  			nvdev->num_chn =3D 1;
>  		}

[Severity: High]
Can netvsc_subchan_work() race with an in-flight netvsc_sc_open() and
leave a subchannel NAPI enabled and hashed across free_netvsc_device_rcu()?

netvsc_sc_open() runs on handle_sub_chan_wq without RTNL, and
vmbus_reset_channel_cb() only clears sc_creation_callback without
flushing that workqueue.  If rndis_set_subchannel() returns an error
before all subchannels finish opening, netvsc_subchan_work() deletes the
subchannel NAPIs and lowers nvdev->num_napi to 1 while netvsc_sc_open()
is still running:

CPU0 (netvsc_subchan_work)          CPU1 (handle_sub_chan_wq)
                                    vmbus_add_channel_work()
                                      netvsc_sc_open()
                                        chn_index < nvscdev->num_chn
rndis_set_subchannel() fails
  netvsc_napi_disable() [no-op]
  netif_napi_del(&nvchan->napi)
  nvdev->num_napi =3D 1
                                        napi_enable(&nvchan->napi)
                                        atomic_set(&nvchan->napi_enabled, 1)
                                        vmbus_open() succeeds
netvsc_device_remove()
  loop i < num_napi (only i =3D=3D 0)
  vmbus_close()
  free_netvsc_device_rcu()          <-- use-after-free in napi_hash

Because napi_enable_locked() does not check NAPI_STATE_LISTED, it
re-adds the deleted NAPI to napi_hash.  With num_napi lowered to 1,
netvsc_device_remove() skips that channel, leaving the NAPI enabled
across vmbus_close() and linked in napi_hash after nvdev is freed.

There is a second window in netvsc_sc_open(): napi_enable() runs before
atomic_set(&nvchan->napi_enabled, 1), so netvsc_napi_disable() in
netvsc_subchan_work() can see 0 and skip napi_disable(), causing
netif_napi_del() to delete an enabled NAPI and leave it in napi_hash.

Clearing sc_creation_callback and flushing handle_sub_chan_wq before
cleaning up subchannel NAPIs would close both races.

[ ... ]

> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_=
drv.c
> index 1d43c73fd73f1..3db5703d1d850 100644
> --- a/drivers/net/hyperv/netvsc_drv.c
> +++ b/drivers/net/hyperv/netvsc_drv.c
> @@ -1036,6 +1036,12 @@ static int netvsc_attach(struct net_device *ndev,
>  		if (ret) {
>  			nvdev->max_chn =3D 1;
>  			nvdev->num_chn =3D 1;
> +			ret =3D netif_set_real_num_queues(ndev, 1, 1);
> +			if (ret) {
> +				netdev_err(ndev, "failed to set fallback queue counts: %d\n",
> +					   ret);
> +				goto err1;
> +			}
>  		}
>  	}

[Severity: Medium]
Should this fallback path also disable and delete the subchannel NAPIs
and reset nvdev->num_napi to 1, as netvsc_subchan_work() does?

When rndis_set_subchannel() returns -ENODEV because no subchannel
opened, netvsc_sc_open() has already enabled and disabled each
subchannel NAPI without clearing napi->napi_id.

Leaving those NAPIs on ndev->napi_list causes netdev_nl_napi_dump_one()
to expose dead NAPI IDs that return -ENOENT on lookup, and causes
netif_set_threaded() to spawn unused napi kthreads for them.

If any subchannel opened before rndis_set_subchannel() failed, its NAPI
would also remain enabled outside nvdev->num_chn while the device runs
in single-queue mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207060510.5119=
98-1-ernis@linux.microsoft.com?part=3D6
