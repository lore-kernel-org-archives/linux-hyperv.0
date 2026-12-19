Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695444;
	b=FG++0dhTy9gIIqov4dAx/h3NfV9KPJdVT+X4FGOf5yTu8RRGuzJnn8mBVyARZIhhRQxA
	 fp0YIofhocaTtLiNF5pX1QP702/hoXOD5hDbqOc0LiAeQp+W4WjGJcsoUiaqAIfkWKAPB
	 KMzchdYcAodI2ch+DApMgw4AQn8aBKW9iE6Epu+8yvZtxWNHd+qCAMZYgywK15A+jlRGX
	 gddzzun4kXp4kmO/wxETOsCZXDieNrIw/oQ+hTy7NUFXvC9I9mJ3XubeuvmVbYpGh9goX
	 2OmQC1z4pdNrPGaBzQPTI1wYVcZPLvJq0zvm4VTjXUpTCIiEg0KTHxMbQtdPJSBVo0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E7mDgVN7CEpbqvOZU9jYKG+e+LxGHt38g+2BTOxEZPE=;
	b=xnHwxUdG9L5vHZVs62AsCzJj0Y+r3IkNeXjttjdGt6NBrPDTOIR5FALVwRfPDjAjiimn
	 5VGT/O/B8mngTwMJf4DkOVbL5BzbvzWtcJARe3G+mOi3VuRwZ+eBq4Jeesnhke17qnP05
	 xJdcMc3LlMdVexN0Il+rmga6GUs5FEXyR+clMTQxrI2Q9OKXjjtwNDO0yzCc1qCGXLJeX
	 PamGbivqP5U83x7AmObB5eAKcRaANAGxoKtyNXzfITqCzFuGApdm/lCIgY9ui9ZFh4MpF
	 5ydPLH2ohYQhWGsbOaQbMeWXm72WWPkx9YyiBCOmSeT72skA9jlLbpD6FH6OqEP/AhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAih8Z9d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B14F606A32F
	for <linux-hyperv@vger.kernel.org>; Sat, 19 Dec 2026 15:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAih8Z9d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0621E1F000D9;
	Sat, 19 Dec 2026 15:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695444;
	bh=E7mDgVN7CEpbqvOZU9jYKG+e+LxGHt38g+2BTOxEZPE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PAih8Z9dVGrQDo06/2qqzakuwhGGKaGEwngRR2tPLUIQwGN5VqqTq0kvW1D27Bf22
	 1QNI/f2yOW+3NPVfsnE+mrrUGVD9Q3KHdQV7ZTbkfINsjyKdVC6z9U4Om0k3dzZZFu
	 2pAK3J4AqhWltYxLWcNSfU1zraNzGhoAu4yhFzcZawXv1pIF4DTHS4QiXcejjtM5KU
	 6kgHIDsFEK6QTuvtrLq/gYphlGzLwFZbweTzZDCm64I2QUWd8axaCqzlpYrNm1HNRV
	 uPQ9RLmMPKFB/10hbqvfOwyNMBZHLA1rHZzSGHGedwg864PmFaIycNYK2fCvMbqoiD
	 UNYCl1TxeKFAg==
Message-ID: <sashiko-outbox-279620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 1/2] hv_netvsc: delete the NAPIs of the channels
 a lower count drops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261218155018.993217-2-julius@bairaktaris.de>
References: <20261218155018.993217-1-julius@bairaktaris.de>
 <20261218155018.993217-2-julius@bairaktaris.de>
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
Date: Sat, 19 Dec 2026 15:50:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] hv_netvsc: netvsc_drop_channels() races with netvsc_sc_open()
- [Medium] hv_netvsc: netvsc_drop_channels() causes repeated
  synchronize_net() calls
--

commit 04a710cf787bde7c1941132d4386db5234c82885
Author: Julius Bairaktaris <julius@bairaktaris.de>

hv_netvsc: delete the NAPIs of the channels a lower count drops

This commit adds netvsc_drop_channels() to delete the NAPIs above the new
channel count whenever nvdev->num_chn is lowered, and delays filling the
default RSS indirection table until rndis_set_subchannel() knows the final
channel count.

> diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
> index fc6548b16c91e..a9d7afce4a753 100644
> --- a/drivers/net/hyperv/netvsc.c
> +++ b/drivers/net/hyperv/netvsc.c
> @@ -93,6 +93,25 @@ int netvsc_switch_datapath(struct net_device *ndev, bo=
ol vf)
>  	return 0;
>  }
> =20
> +/**
> + * netvsc_drop_channels - lower the channel count of a netvsc device
> + * @nvdev: the netvsc device
> + * @num_chn: the new channel count, at most @nvdev->num_chn
> + *
> + * rndis_filter_device_add() added a NAPI for every channel it asked the=
 host
> + * for, and netvsc_device_remove() deletes only num_chn of them, so dele=
te the
> + * NAPIs of the channels dropped here. They must not be enabled.
> + */
> +void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn)
> +{
> +	u32 i;
> +
> +	for (i =3D num_chn; i < nvdev->num_chn; i++)
> +		netif_napi_del(&nvdev->chan_table[i].napi);

[Severity: Medium]
Can this loop trigger up to 63 consecutive synchronize_rcu_expedited()
calls while holding rtnl_lock()?

All callers hold rtnl_lock(), and netif_napi_del() calls synchronize_net()
on every iteration, which runs synchronize_rcu_expedited() under RTNL.
Dropping from VRSS_CHANNEL_MAX (64) to 1 sends 63 broadcast IPI storms
across all online CPUs while stalling other RTNL operations.

Calling __netif_napi_del() in the loop and a single synchronize_net()
afterwards when num_chn < nvdev->num_chn would avoid the repeated IPIs.

> +
> +	nvdev->num_chn =3D num_chn;
> +}

[Severity: High]
Can netvsc_drop_channels() race with netvsc_sc_open() and delete a NAPI
that was just enabled, or let netvsc_sc_open() enable one that was just
deleted?

rndis_filter_device_add() installs netvsc_sc_open() as sc_creation_callback,
which runs asynchronously on handle_sub_chan_wq without RTNL.
netvsc_drop_channels() sleeps in netif_napi_del() before lowering
nvdev->num_chn, without disarming or flushing sc_creation_callback.

If a misbehaving or hostile host (including across the host-guest boundary
in confidential guests) sends a subchannel offer with chn_index >=3D num_ch=
n:

CPU0 (rndis_set_subchannel)       CPU1 (handle_sub_chan_wq)
netvsc_drop_channels(nvdev, n)
  netif_napi_del(&chan[n].napi)
    /* sleeps, num_chn unchanged */
                                  netvsc_sc_open(new_sc) /* chn_index =3D k=
 */
                                    if (k >=3D nvdev->num_chn) /* false */
                                    napi_enable(&chan[k].napi)
                                    netif_queue_set_napi(..., &chan[k].napi)
                                    vmbus_open(...)
  netif_napi_del(&chan[k].napi)   <-- deletes enabled NAPI
  nvdev->num_chn =3D n

Deleting an enabled NAPI hits WARN_ON(!test_bit(NAPI_STATE_SCHED,
&napi->state)) in __netif_napi_del_locked() and frees its GRO state while
netvsc_channel_cb() can still schedule it.

Because netvsc_device_remove() only disables and detaches queue NAPIs
below net_device->num_chn, this also leaves dangling pointers in napi_hash
and the RX/TX queue NAPI pointers after nvdev is freed (use-after-free).

In rndis_set_subchannel(), the extra increment of nvdev->open_chn also
pushes open_chn past nvdev->num_chn, causing the subsequent wait_event()
for exact equality to block forever while holding rtnl_lock().

Separately, even with a well-behaved host, the plain store to
nvdev->num_chn under rtnl_lock() is a data race against the lockless read
in netvsc_sc_open() and the RCU read in netvsc_get_stats64().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218155018.9932=
17-1-julius@bairaktaris.de?part=3D1
