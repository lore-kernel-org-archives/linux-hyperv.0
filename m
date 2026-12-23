Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030780;
	b=o9CxzawspxYTcs3ByhwzG5hJprKKr7yMX1LWjMCpe/ridR0QP3zSsW5x7AGfl1ry7Bki
	 FyAGTew9Dg23Gg7S5MVAgsbDXKIVbS7EkZMY6mXwpVjqVIr6H1cA4Aw8icrgc+FDBIuUg
	 w9pvcjk+pUS7RQB2bZkkcNuW0THTyCnn4b2eejdHNwB6VYX+Py13XZrNBuMIhOw98gWT0
	 qbprjpvrzYX+Oyv10KUBNMXrfEusSIPuFZLrwLyf7OFzE5pcsgt6+vzalnNiolMYzZOUK
	 d5Ebu36exy4KVdOF8UgHfsJslsTGEHr9xPQRz0UJ6RE25C6+a27GcrcO4AD7fDQgWBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z5cexAXEXsvU8X287a161oE1z6y++YGujF3eTETEG88=;
	b=nqbs+dbVmC5s+4XpECfgcRzuvJjTU3JIcbytsql1gAxL8+7JmqNlx2LxclvANzcBviYM
	 okjZtc0y+8/7WwhviWiqXoHjSHijRj0DdDVqxWSGMseF0Q8tUrjCS52kvowv+pxsLUucO
	 3Wf5hdfgoWAwEga+G18UD366+8+EgtoQkObkKx8y2pNaRpIp+hinLTCojrWZwAvWXTWAK
	 vkIpclhADCd+D321pspTNSX2Wz7f6MAKqxkkw0CN/fWRVgMfbNo16CHOytyKCyj1PqbcP
	 /c3XA+X4WNLXbMgmRgVx27N7df4OYzHH3V1lCfRPMiXkKq/aOXq1UqRzWDJBfOy2bvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGkZEQk+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F353D606A33B
	for <linux-hyperv@vger.kernel.org>; Wed, 23 Dec 2026 12:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGkZEQk+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCD471F008B4;
	Wed, 23 Dec 2026 12:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030779;
	bh=Z5cexAXEXsvU8X287a161oE1z6y++YGujF3eTETEG88=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KGkZEQk+x9qKKrjdUINh8Ce7EZl9V+4IuzNV6quBd/v62VKS4wxzU3S3bKWlj9kk7
	 1/LJhBDAyfJ9f2hijVb3Ntn1xoVZGcpCxpOePkFKjl/9o+OcE0mk8fGsp8hAU5BFTf
	 LGDHgrTqthOgGit8vZRBDeGje73PdVz6MV65MJUF4te9+e9dUvcaSHZs766J8Wo0Ym
	 7EhLTeL74ZOHxZLi8O6aLun4LAttwHMlBgqNq8SruH2iY4b6aa0M/ZiAjiQJo6wbpD
	 pbNySCt40k6dRMoeJzCrsJvB3VJDeBrvhDOUDCyTlBPVG3nOWYryxxP3z8BkY5a6dN
	 BBuPCiqCV8yqA==
Message-ID: <sashiko-outbox-286189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/9] net: hv_netvsc: do not touch queue/NAPI
 association outside sub channel setup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erni Sri Satya Vennela" <ernis@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261222125904.95118-8-ernis@linux.microsoft.com>
References: <20261222125904.95118-1-ernis@linux.microsoft.com>
 <20261222125904.95118-8-ernis@linux.microsoft.com>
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
Date: Wed, 23 Dec 2026 12:59:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: hv_netvsc: undrained sc_creation_callback races in
  rndis_set_subchannel()
--

commit 43f54e631ab1fe0fb6b4a67986ce4464363eb56c
Author: Erni Sri Satya Vennela <ernis@linux.microsoft.com>

net: hv_netvsc: do not touch queue/NAPI association outside sub channel set=
up

This commit moves queue-to-NAPI association for subchannels out of
netvsc_sc_open() into rndis_set_subchannel() under RTNL, and clears the
queue-to-NAPI links for all registered NAPIs in netvsc_device_remove().

> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis=
_filter.c
> index 09e4a02843091..ecd33ccc579da 100644
> --- a/drivers/net/hyperv/rndis_filter.c
> +++ b/drivers/net/hyperv/rndis_filter.c
[ ... ]
> @@ -1337,6 +1329,17 @@ int rndis_set_subchannel(struct net_device *ndev,
>  		return -ENODEV;
>  	}
> =20
> +	for (i =3D 1; i < nvdev->num_chn; i++) {
> +		struct netvsc_channel *nvchan =3D &nvdev->chan_table[i];
> +
> +		if (!nvchan->napi_enabled)
> +			continue;
> +		netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_RX,
> +				     &nvchan->napi);
> +		netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_TX,
> +				     &nvchan->napi);
> +	}
> +
>  	for (i =3D 0; i < VRSS_SEND_TAB_SIZE; i++)
>  		ndev_ctx->tx_table[i] =3D i % nvdev->num_chn;

[Severity: Medium]
Can this loop race with an active netvsc_sc_open() callback because
rndis_set_subchannel() never drains sc_creation_callback?

vmbus_process_offer() rejects sub_channel_index =3D=3D 0, but it does not r=
eject
duplicate sub_channel_index offers with distinct child_relid values.  A
misbehaving host can therefore invoke netvsc_sc_open() concurrently on
handle_sub_chan_wq while this loop runs:

CPU0 (rndis_set_subchannel)       CPU1 (netvsc_sc_open)
                                  napi_enable(&nvchan->napi)
                                  nvchan->napi_enabled =3D true
wait_event(open_chn =3D=3D num_chn)
  /* woken by duplicate offer */
if (!nvchan->napi_enabled)
netif_queue_set_napi(..., &napi)
                                  vmbus_open() -> error
                                  netvsc_napi_disable(nvchan)
                                    <-- queues bound to disabled NAPI

Because netvsc_sc_open() sets nvchan->napi_enabled before vmbus_open()
succeeds, an early wake from a duplicate offer lets this loop bind RX and TX
queues to a NAPI that is about to be disabled.

Leaving sc_creation_callback armed also lets a duplicate offer overwrite a
live nvchan->channel and call napi_enable() twice, hitting
BUG_ON(!test_bit(NAPI_STATE_SCHED, &val)) in napi_enable_locked().

Clearing the callback with vmbus_set_sc_create_callback(hv_dev->channel, NU=
LL)
before this loop and rejecting already-used subchannel indices in
netvsc_sc_open() would prevent both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222125904.9511=
8-1-ernis@linux.microsoft.com?part=3D7
