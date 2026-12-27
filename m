Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798400403;
	b=E2cmwNX5DxhE8xXmhHRKFIHSAoJ4VXXpuiADK1cYACnyuXZ4L+dkO5kts0Qq+767IHo4
	 EBnLm2bG1Ld539xmiIsH8DMkLpGLblGxrp64lITZ/TYPD/1+MDQfxLDTjIN6+pLt43n1+
	 Fkfh6E2MRdbI1t7l2dp91HDkX9SolrYp3pOiCca5paxRiXMpAFU2pBhqKO44ijY2ykEOi
	 lZfX82aNKwAhM5epkqvlX2wS3ec96kA4oQHqvRoKRBC5Qssp9a0YUlMVHVZDhIeQ/Wc2b
	 rmrJ5I5OTsnc9dj2k1kBdV9D1sJkVZQKc5oaI3M3g6rv0akJkEDuEad4u4cUKYHGJ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798400403;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ySMeMq7MFPF5heQPtSP/J6cOhAB86SU1NXhU6hWn+pw=;
	b=D4HhZXZxel9AxUszIsKX2wj4HnnjFrxccWGO+eu8H/3tEEhE2u4RIIVLnqpmSrWxuPr9
	 a/u6QlaxoIznssAiafRuBDKemmGmpC2a7x6eOWpjjvFDX9hJdFDiE3vk4F6FhpcDPHqOw
	 B2Vi6FGTUsqq5jD99luFeAkFHE9tzfmJZ3gceQAsJ6esNlvKwtctlT1USvO9vOFaOYAol
	 wxWSNg9p7B1zjzb+C9cDzCwG0yogfcrEk2EhibFvogvpI8NGCj4yV2NVoTCqvyiMUH6E6
	 jP84yLyje25WSqCRaSjwG4KrWFeOu7veaJTrL7b2KRyWFPtnXxTdp6hNv8Riq/Yo5dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaaXSYRJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65088606A31A;
	Sun, 27 Dec 2026 19:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaaXSYRJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F06961F000D9;
	Sun, 27 Dec 2026 19:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798400402;
	bh=ySMeMq7MFPF5heQPtSP/J6cOhAB86SU1NXhU6hWn+pw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SaaXSYRJc9Q9/MpQ90jaBl2GFj0XiE4VQlioWhNlKz/c8duxOev8PmK6TGWRqcOGU
	 H/JBl+DcCPky1R90heXDmD7EKTmmlSNKksPUMNIcmA4RSi+N19pELOZxiye9mv+0Bk
	 X/NaGV1Y1SOqHeZTzgpV5vXD0Rd/qvGGN0XUi4r3UKBcMJje8pcIiiHDZ/Ji3CdJJa
	 uATP054S7YRrEoBnDl89I8wSGZna+C6Hrlk8n9M2yCvd07dbllpubCc+NBxpzjQz6w
	 KfHRV0JfQX2PGfbXzzwk79M/ZteGd3Rb6T+VAWP+egd7Z4uTh9W1RhMXCf/rfdlft2
	 VPzaTuOW+Y78g==
Subject:
 Re: [PATCH net] hv_netvsc: fix deadlock when a VF registers in another netns
From: netdev-bot+sashiko@kernel.org
To: hamza@kernel.org
Cc: netdev@vger.kernel.org, haiyangz@microsoft.com, wei.liu@kernel.org,
 decui@microsoft.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, sdf@fomichev.me,
 sahilchandna@linux.microsoft.com, linux-hyperv@vger.kernel.org,
 stable@vger.kernel.org, ankit.patodiya@microsoft.com
Date: Sun, 27 Dec 2026 19:40:01 +0000
Message-ID: <179840040144.179043.1158683706164131622@kernel.org>
In-Reply-To: <20261223193228.334764-1-hamza@kernel.org>
References: <20261223193228.334764-1-hamza@kernel.org>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 2 (2) · Medium: 5 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch does not fully close the vf_add hang that its commit
  message says it avoids.
- [High] netvsc_register_vf() now joins the VF and starts using it before
  it is back in netvsc's netns, and the VF stays in use if the move back…
- [Medium] The VF's move into netvsc's netns now depends on one
  successful run of vfns_work, and nothing re-arms the work if it is…
- [Medium] netvsc_register_vf() now links the VF to a netvsc master in a
  different netns before the VF moves.
- [Medium] Moving an already joined VF to another netns empties the VF's
  unicast and multicast lists, but netvsc's own lists still mark those…
- [Medium] If a moved VF fails to re-join netvsc, vf_add is never reset
  and its stale count carries over to the next VF.
- [Medium] Preserving vf_add across a netns move lets an old association
  count authorize a switch to a VF that the host has since withdrawn.
- [Low] The new comment in netvsc_unregister_vf() does not describe the
  case the check protects.
- [Low] The new comment in netvsc_register_vf() states without
  qualification that the VF's instance lock "is held around…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but netvsc_probe()
  can free the net_device while vfns_work, which is embedded in its…
- [High] This problem wasn't introduced by this patch, but VF teardown
  silently does nothing while netvsc's backend is detached.

--

hv_netvsc: fix deadlock when a VF registers in another netns

This commit stops netvsc_register_vf() from moving a VF to netvsc's netns
inside the VF's own NETDEV_REGISTER notifier, which deadlocks on the instance
lock of ops-locked VFs. The VF now joins netvsc in the netns it registers in,
and vfns_work moves it afterwards. netvsc_unregister_vf() no longer resets
vf_add when the VF only moves between namespaces.

Closes: https://lore.kernel.org/KUXP153MB1681625CD857F69E50F6F78B8927A@KUXP153MB1681.APCP153.PROD.OUTLOOK.COM

> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
> index 6fb5c21b88dc5..bd2a35acae42c 100644
> --- a/drivers/net/hyperv/netvsc_drv.c
> +++ b/drivers/net/hyperv/netvsc_drv.c
> @@ -2338,24 +2338,6 @@ static int netvsc_register_vf(struct net_device *vf_netdev, int context)
>  		return NOTIFY_DONE;
>  	}
>  
> -	/* if synthetic interface is a different namespace,
> -	 * then move the VF to that namespace; join will be
> -	 * done again in that context.
> -	 */
> -	if (!net_eq(dev_net(ndev), dev_net(vf_netdev))) {
> -		ret = dev_change_net_namespace(vf_netdev,
> -					       dev_net(ndev), "eth%d");
> -		if (ret)
> -			netdev_err(vf_netdev,
> -				   "could not move to same namespace as %s: %d\n",
> -				   ndev->name, ret);
> -		else
> -			netdev_info(vf_netdev,
> -				    "VF moved to namespace with: %s\n",
> -				    ndev->name);
> -		return NOTIFY_DONE;
> -	}
> -

[Severity: High]
Can a user with CAP_NET_ADMIN only in the netns holding the VF use this to
reach the traffic of a netvsc device in another netns, such as init_net?

The removed block in netvsc_register_vf() returned without joining when the
namespaces differed, so a VF that could not be moved was never used. Now the
VF is joined first, and it stays joined and in use if the move fails.

The user in the VF's netns seems able to force that failure:

admin
  ip link set $VF netns B          (netvsc stays in init_net)
    netvsc_register_vf()           joins the VF, queues vfns_work

user with CAP_NET_ADMIN in B
  RTM_NEWLINKPROP                  adds an altname to the VF that is already
                                   in use in init_net

netvsc_vfns_work()
  netvsc_event_set_vf_ns()
    dev_change_net_namespace()     returns -EEXIST, which is only logged

The first run of netvsc_vfns_work() normally fails its rtnl_trylock(),
because the move into B still holds RTNL. It retries a jiffy later, which
leaves room for a task in B to take RTNL first.

Once the VF is up, netvsc_vf_changed() switches the data path to it. On
receive, __netif_receive_skb_core() runs packet taps and tc ingress on the VF
in B before the rx_handler hands the skb to netvsc. On transmit,
netvsc_vf_xmit() sends through the VF with dev_queue_xmit(), so egress hooks
and taps in B see those packets too.

The commit message says netvsc still uses the VF if the move fails, but not
that the netns holding the VF can cause the failure.

Could the VF be unjoined when the move fails, or could the takeover and the
data path switch wait until the namespaces match?

[Severity: Medium]
With this check gone, does rtnetlink report a misleading IFLA_MASTER for the
VF?

netvsc_register_vf() now reaches netvsc_vf_join(), which calls
netdev_master_upper_dev_link() while the VF and netvsc are in different
namespaces. put_master_ifindex() in net/core/rtnetlink.c then emits the
master's ifindex without a netns check:

	ret = nla_put_u32(skb, IFLA_MASTER,
			  READ_ONCE(upper_dev->ifindex));

That ifindex may not exist in the VF's netns, or it may belong to an unrelated
device there. IFLA_LINK has IFLA_LINK_NETNSID for this case, but IFLA_MASTER
has no equivalent.

register_netdevice() sends RTM_NEWLINK with RTNL still held, before vfns_work
can move the VF, so this would happen on every such registration. The commit
message mentions the cross-netns IFLA_MASTER, but not that userspace has no
way to detect it. The state also persists if the move fails or suspend cancels
the work.

>  	/* Install netvsc's program before joining, so that a VF which
>  	 * refuses it never gets used. Syncing the features first turns
>  	 * off LRO, which the VF may not run XDP with.
> @@ -2391,6 +2373,14 @@ static int netvsc_register_vf(struct net_device *vf_netdev, int context)
>  	vf_netdev->wanted_features = ndev->features;
>  	netdev_update_features(vf_netdev);
>  
> +	/* If the synthetic interface is in a different namespace, the VF
> +	 * has to move there. Leave that to vfns_work: the move takes the
> +	 * VF's instance lock, which is held around NETDEV_REGISTER. The VF
> +	 * joins again when it registers in the new namespace.
> +	 */

[Severity: Low]
This isn't a runtime problem, but should this comment in netvsc_register_vf()
say that the instance lock is held around NETDEV_REGISTER only for ops-locked
VFs?

For other VFs netdev_lock_ops() does nothing, and __dev_change_net_namespace()
drops the lock before the notifier:

	if (!netdev_need_ops_lock(dev))
		netdev_unlock(dev);

Documentation/networking/netdevices.rst has the same limit ("For devices with
locked ops"), and so does the commit message ("If the VF is ops-locked").

> +	if (!net_eq(dev_net(ndev), dev_net(vf_netdev)))
> +		schedule_delayed_work(&net_device_ctx->vfns_work, 0);

[Severity: Medium]
What moves the VF if this one run of vfns_work is cancelled, or if the move
fails?

netvsc_suspend() cancels the work before steps that can still fail:

	cancel_delayed_work_sync(&ndev_ctx->vfns_work);

	nvdev = rtnl_dereference(ndev_ctx->nvdev);
	if (nvdev == NULL) {
		ret = -ENODEV;
		goto out;
	}

Neither its error paths nor netvsc_resume() schedule the work again or compare
the namespaces. netvsc_event_set_vf_ns() only logs an error from
dev_change_net_namespace().

A VF driver that keeps its netdev across hibernation, as the comment above
netvsc_vf_changed() describes for mlx5, doesn't send NETDEV_REGISTER again. In
that case the VF would carry netvsc's traffic from the wrong netns until
someone moves it by hand.

The commit message acknowledges that the VF stays behind, but could vfns_work
be scheduled at the end of a successful netvsc_resume() and on the
netvsc_suspend() error paths? The work does nothing when the namespaces
already match.

[Severity: High]
This isn't a bug introduced by this patch, but can netvsc_probe() free the
net_device while vfns_work, which is embedded in its private data, is still
queued?

netvsc_netdev_event() queues the work from netvsc's own NETDEV_REGISTER, before
register_netdevice() is known to have succeeded. If a later notifier returns
an error, for example addrconf_notify() when ipv6_add_dev() fails:

netvsc_probe()
  register_netdevice()
    netvsc_netdev_event()
      schedule_delayed_work(&ndev_ctx->vfns_work, 0)
    addrconf_notify()              returns an error
  goto register_failed
    rndis_filter_device_remove()
    rtnl_unlock()
    free_netdev(net)               vfns_work was not cancelled

While RTNL is held, netvsc_vfns_work() keeps re-arming itself with a one
jiffy delay, so it is normally still pending when the error path drops the
lock. The timer or the worker can then run on freed memory.

netvsc_remove() and netvsc_suspend() both call cancel_delayed_work_sync() on
vfns_work. Should the register_failed path do the same? This dates from commit
33caa208dba6fa, which added vfns_work.

> +
>  	return NOTIFY_OK;
>  }
>  
> @@ -2478,7 +2468,11 @@ static int netvsc_unregister_vf(struct net_device *vf_netdev)
>  
>  	netdev_info(ndev, "VF unregistering: %s\n", vf_netdev->name);
>  
> -	reinit_completion(&net_device_ctx->vf_add);
> +	/* A VF which only moves to another netns keeps its association with
> +	 * the host, so no new message will come to complete vf_add.
> +	 */

[Severity: Low]
This isn't a runtime problem, but does this comment in netvsc_unregister_vf()
describe the case the check protects?

The only waiter on vf_add is in netvsc_vf_changed(), and it runs only when the
association is absent:

	if (vf_is_up && !net_device_ctx->vf_alloc) {

If the VF keeps its association, nothing waits on vf_add and resetting it
would be harmless. The check matters when the host withdraws the VF after the
move and before bring-up. The commit message explains that, but the comment
doesn't.

Also, a VF matched through the MAC fallback in get_netvsc_byslot() can join
and move before its association message arrives, so a new message may still
come.

> +	if (vf_netdev->reg_state == NETREG_UNREGISTERING)
> +		reinit_completion(&net_device_ctx->vf_add);

[Severity: High]
Can netvsc_vf_changed() still hang on vf_add with RTNL held after this change?

Skipping reinit_completion() in netvsc_unregister_vf() only helps if vf_add
still holds an unconsumed count. netvsc_send_vf() in
drivers/net/hyperv/netvsc.c uses complete(), which adds a single count per
association, and each successful wait consumes one.

The count can already be zero while vf_alloc is 1 and no further message is
due:

- The VF registered before its association message, matched through the MAC
  fallback in get_netvsc_byslot(), and its first bring-up consumed the count.

- The VF driver was unbound and rebound. The unbind is a real unregister, so
  vf_add is reset here, but the host association didn't change and no new
  message is sent.

If the host then withdraws the VF after the move and before vf_takeover opens
it, netvsc_vf_changed() reaches this with vf_alloc == 0 and no count left:

	if (vf_is_up && !net_device_ctx->vf_alloc) {
		netdev_info(ndev, "Waiting for the VF association from host\n");
		wait_for_completion(&net_device_ctx->vf_add);
	}

The wait has no timeout, and a withdrawal only clears vf_alloc without waking
anyone. Removing the VF netdev needs RTNL too, so it can't break the wait.

Would it be safer to wait on the association state itself, or to bound the
wait and recheck vf_alloc?

[Severity: Medium]
In the opposite case, where a count is left over, can it authorize a switch to
a VF that the host has already withdrawn?

association arrives                vf_alloc = 1, one count in vf_add
VF joins, vfns_work moves it       the count is now kept
host withdraws the VF              vf_alloc = 0, the count remains
vf_takeover opens the VF
  netvsc_vf_changed()
    wait_for_completion()          returns at once on the old count
    netvsc_switch_datapath(ndev, true)

netvsc_vf_changed() doesn't check vf_alloc again after the wait, and
netvsc_switch_datapath() records data_path_is_vf = true. netvsc_xmit() would
then send through the withdrawn VF while it is running with carrier, until it
goes down or is removed.

Before this patch the move reset vf_add. Could netvsc_vf_changed() recheck
vf_alloc after the wait and stay on the synthetic path if the VF is gone?

[Severity: Medium]
Can the preserved count also carry over to the next VF, if the moved VF fails
to join again?

After the move, netvsc_register_vf() can return NOTIFY_DONE without joining,
for example when netvsc_vf_setxdp() fails or when netvsc_vf_join() gets an
error from netdev_master_upper_dev_link().

When that VF is later really unregistered, netvsc_unregister_vf() returns
before it gets to reinit_completion(), because the VF has no netvsc master:

	ndev = get_netvsc_byref(vf_netdev);
	if (!ndev)
		return NOTIFY_DONE;

If the next VF matches through the MAC fallback and comes up with vf_alloc ==
0, wait_for_completion() in netvsc_vf_changed() returns on the stale count.
The data path is then switched before the host has associated that VF.

Would resetting vf_add in netvsc_send_vf() when the association is withdrawn
avoid this?

>  	netdev_rx_handler_unregister(vf_netdev);

[Severity: Medium]
Does netvsc_unregister_vf() also need to unsync netvsc's unicast and multicast
lists from the VF, now that every deferred move goes through it?

netvsc_set_rx_mode() and __netvsc_vf_setup() copy netvsc's addresses to the VF
with dev_uc_sync() and dev_mc_sync(), which marks them as synced on netvsc's
lists. The move then empties the VF's lists in __dev_change_net_namespace():

	dev_uc_flush(dev);
	dev_mc_flush(dev);

Nothing in drivers/net/hyperv calls dev_uc_unsync() or dev_mc_unsync(), so
netvsc's entries keep sync_cnt == 1 and refcount == 2. When the VF joins again,
__hw_addr_sync() matches neither branch for them:

	if (!ha->sync_cnt) {
		err = __hw_addr_sync_one(to_list, ha, addr_len);
		...
	} else if (ha->refcount == 1)

The VF would then lack netvsc's secondary unicast and multicast addresses,
such as IPv6 solicited-node groups. mlx5 builds its L2 filter from these
lists. Whether frames are lost depends on the NIC and on how the host forwards
multicast.

The missing unsync is older than this patch, but moving a joined VF by hand,
which the commit message describes, reaches it without any race. Joining
before the move also lets netvsc_set_rx_mode() sync addresses that the move
then flushes.

Could both lists be unsynced here before the upper device is unlinked?

[Severity: High]
This is a pre-existing issue, but can netvsc_unregister_vf() skip all of this
teardown when netvsc's backend is detached?

get_netvsc_byref() returns NULL for a valid netvsc master if nvdev is NULL:

	if (!rtnl_dereference(net_device_ctx->nvdev))
		return NULL;	/* device is removed */

netvsc_unregister_vf() then returns before it unregisters the rx_handler,
unlinks the upper device and drops the VF reference.

A failed netvsc_attach() in netvsc_resume() leaves that state, with the VF
still joined:

netvsc_suspend()
  netvsc_detach()
    rndis_filter_device_remove()
      netvsc_device_remove()       nvdev = NULL
netvsc_resume()
  netvsc_attach()                  fails, nvdev stays NULL
netvsc_remove()
  netvsc_unregister_vf()           returns early
  unregister_netdevice(net)        waits for the reference held by the VF's
                                   adjacency entry

If the VF is removed first, its unregister waits for the reference taken by
dev_hold() in netvsc_register_vf() instead. netvsc_change_mtu() and
netvsc_set_channels() can reach the same state if both the attach and the
rollback attach fail.

Only the XDP cleanup needs the backend, and netvsc_unregister_vf() already
checks nvdev for that. Could the lookup used here ignore nvdev?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223193228.334764-1-hamza%40kernel.org
