Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140772;
	b=qpOr8Wj9zkQYIHgYoxW4TJkalOaaJsHebhLk6PUc8Ph1cpfo4DrWvB+sQUuaUQJC7563
	 z6TIkFw/IaYAjmBR1u7AKxwHvfxJjbHfvP+e9u0tD6FysdUukdufDg4OwQFnIxmfjzY0c
	 G2j8sO001xzhIoxCzJawcWcLTOvbhxiue9JGJB+Q/wEGZXGJejBIoTWrW4KCm9ZbXXrNv
	 2+rDciOWp6SYy44oO20QY48lHoOZqospemGhQyrv2uYL/AZluLZGvg5v/drAJOULBpHWK
	 qHRH4z2d1V5IZ4c1UYgiN4qPS/wHOw9oIEBfXzNi1HNVDjwdkdnCuEs8lNMkE2zU99A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140772;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UDNbzAzuGrRl+5nblQXkS1rtz4SG3K6cAG18ifwre/I=;
	b=E5ujZ7srcVzmShfq0RO56lWGQR5dCOrNW1lNiGQM6YeVFX88zoUVEiPpNN3ItGXrIvU/
	 neuGYmvH2vb0Qws0wFD/AlCWAPF5ATHXHa48x3dlDcQg0hD+GZiMO/cjBw8hSZGruwG3X
	 qU01/oDIYNt/PPUDzExOU2DsTIdbACKllnjskZ8nDOkPrGCXuJSowjLuzpM5tuYDCX0pR
	 SyMTtHqSn5qmbr7aeGGVpk4hn3g0fPUUO2NLdzdCRLLnhYYApbdxX9kjO3dEv7LsyVh7D
	 EzyNIEOsb5LBADQyEFHSSRsKOv2kLIgRTVIwgXlYttSHES07+7amto9VutyP2KjA3kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwwmlxJx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A96606A31A
	for <linux-hyperv@vger.kernel.org>; Thu, 24 Dec 2026 19:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwwmlxJx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56DC21F000DA;
	Thu, 24 Dec 2026 19:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798140772;
	bh=UDNbzAzuGrRl+5nblQXkS1rtz4SG3K6cAG18ifwre/I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KwwmlxJxpIzKkPK6oH7k87BTleI26Xs3GS2rR0bgaEfSsZplgtn8q4ATqPRLyjRs2
	 6j/vr5sNMfO3aFj8ODQKpai7hSFtduqzAkaGsi/pceIwU3xSlxGMRCoxn8mAv0e3oV
	 DkZPgbbinRv39G4vsyYCLTdnmxfwhUWO4ZztroYinBUpRKlYJY9a+u7/RZtNzAZ83Z
	 QmO9qAhSgSLiWP8aV81GMM7TbICS8dafxU5oBC4z8nFC1zkmJoc6WXr7dCsX5sn5dn
	 XlEcIOKaPdhiydKToLyLb7piVoiKYv7a9/LVIaKHrltqqHx0MbRcJpTWjPlUQnkses
	 4VIKNBoGy3QbA==
Message-ID: <sashiko-outbox-287659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] hv_netvsc: fix deadlock when a VF registers in
 another netns
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hamza Mahfooz" <hamza@kernel.org>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261223193228.334764-1-hamza@kernel.org>
References: <20261223193228.334764-1-hamza@kernel.org>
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
Date: Thu, 24 Dec 2026 19:32:51 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] hv_netvsc: netvsc_vf_changed() can deadlock RTNL on consumed
  vf_add completion
- [Medium] hv_netvsc: cross-netns VF SKB handoff lacks
  skb_scrub_packet() and skb_orphan()
- [Medium] hv_netvsc: cross-netns join adds RTNL synchronize_net() and
  vf_takeover thrash
--

commit 383401c9d20983b3d896334692dd6921fec0ea7e
Author: Hamza Mahfooz <hamza@kernel.org>

hv_netvsc: fix deadlock when a VF registers in another netns

This commit joins the VF in its registration namespace instead of calling
dev_change_net_namespace() from netvsc_register_vf(), deferring the
namespace move to vfns_work.  It also skips reinit_completion() on vf_add
in netvsc_unregister_vf() when the VF is only changing namespaces.

> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_=
drv.c
> index 6fb5c21b88dc5..bd2a35acae42c 100644
> --- a/drivers/net/hyperv/netvsc_drv.c
> +++ b/drivers/net/hyperv/netvsc_drv.c

[ ... ]

> @@ -2391,6 +2373,14 @@ static int netvsc_register_vf(struct net_device *v=
f_netdev, int context)
>  	vf_netdev->wanted_features =3D ndev->features;
>  	netdev_update_features(vf_netdev);
> =20
> +	/* If the synthetic interface is in a different namespace, the VF
> +	 * has to move there. Leave that to vfns_work: the move takes the
> +	 * VF's instance lock, which is held around NETDEV_REGISTER. The VF
> +	 * joins again when it registers in the new namespace.
> +	 */
> +	if (!net_eq(dev_net(ndev), dev_net(vf_netdev)))
> +		schedule_delayed_work(&net_device_ctx->vfns_work, 0);
> +
>  	return NOTIFY_OK;
>  }

[Severity: Medium]
Can joining the VF before it moves leak SKB metadata across network
namespaces?

While vf_netdev and ndev are in different namespaces (until vfns_work
runs, or permanently if the move fails on an altname collision or suspend
cancels it), netvsc_vf_handle_frame() switches skb->dev to ndev and
returns RX_HANDLER_ANOTHER without calling skb_scrub_packet(skb, true).
Any init_net skb->_nfct, mark, or secmark attached on VF ingress enters
the container netns, causing nf_conntrack_in() to skip tracking and
allowing container nft_ct rules to mutate init_net's nf_conn state.

On TX, netvsc_vf_xmit() similarly switches skb->dev to vf_netdev and
calls dev_queue_xmit() without skb_scrub_packet(skb, true) or
skb_orphan(skb), carrying container-controlled mark, secmark, and _nfct
into init_net egress hooks.  Calling skb_scrub_packet(skb, true) when the
two devices are in different namespaces would keep their state isolated.

[Severity: Medium]
Does joining in the old namespace add an extra synchronize_net() under
RTNL and cause vf_takeover to thrash against vfns_work?

Because netvsc_vf_join() now registers the rx_handler before the move,
dev_change_net_namespace() triggers netvsc_unregister_vf() ->
netdev_rx_handler_unregister() -> synchronize_net(), adding a third
synchronous RCU grace period under global rtnl_lock() per VF move.

netvsc_vf_join() also schedules vf_takeover unconditionally.  When
multiple container VFs re-register concurrently and serialize behind
rtnl_lock(), netvsc_vf_setup() retries rtnl_trylock() with delay 0 and
outraces netvsc_vfns_work() (delay 1 jiffy), opening the VF and switching
the host datapath in the wrong namespace right before vfns_work closes
and tears it down to move it.  Skipping vf_takeover when the namespaces
differ and scheduling it only if the move fails would avoid this churn.

> @@ -2478,7 +2468,11 @@ static int netvsc_unregister_vf(struct net_device =
*vf_netdev)
> =20
>  	netdev_info(ndev, "VF unregistering: %s\n", vf_netdev->name);
> =20
> -	reinit_completion(&net_device_ctx->vf_add);
> +	/* A VF which only moves to another netns keeps its association with
> +	 * the host, so no new message will come to complete vf_add.
> +	 */
> +	if (vf_netdev->reg_state =3D=3D NETREG_UNREGISTERING)
> +		reinit_completion(&net_device_ctx->vf_add);
>  	netdev_rx_handler_unregister(vf_netdev);
> =20
>  	/* Take our program back now that frames from the VF no longer

[Severity: Medium]
Can netvsc_vf_changed() still deadlock under rtnl_lock() if an earlier
wait_for_completion() already consumed vf_add?

netvsc_send_vf() calls complete(&net_device_ctx->vf_add) rather than
complete_all(), so wait_for_completion() decrements vf_add.done back to
0.  If the VF opens before the host sends vf_alloc =3D 1 and later moves
namespaces right as the host revokes the VF, skipping reinit_completion()
still leaves vf_add.done at 0:

CPU0 (RTNL)                           CPU1 (VMBus)
netvsc_vf_changed()
  wait_for_completion(&vf_add)
                                      netvsc_send_vf(vf_alloc =3D 1)
                                        complete(&vf_add)
  (wakes; vf_add.done-- -> 0)
netvsc_vfns_work()
  dev_change_net_namespace()
    netvsc_unregister_vf()
      (skips reinit_completion)
    netvsc_register_vf()
                                      netvsc_send_vf(vf_alloc =3D 0)
netvsc_vf_setup() -> dev_open()
  netvsc_vf_changed()
    wait_for_completion(&vf_add)  <-- hangs forever under rtnl_lock()

Because rtnl_lock() is held across the unbounded wait, PCI eject cannot
run unregister_netdev() and all network configuration stalls.  Using
complete_all(&net_device_ctx->vf_add) in netvsc_send_vf() would keep
vf_add completed across moves until NETREG_UNREGISTERING resets it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223193228.3347=
64-1-hamza@kernel.org?part=3D1
