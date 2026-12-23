Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054363;
	b=vgU7seFaeN72BqHzHZzV3tgADjPBt8BzM3CiE/DUojIZ+EawlkpZza80cT2q5talSbhC
	 TQZNhxU5jgG/Xwzk9AbSmAmq5iTWz/pw2JComZiFT7JEv+bNMa5QqD3sdHk1KuzjluKvf
	 v7pSspMUuBXzkDrY0QIV0qpMwIhGhWC5FF/Gl3GEN70D1AgYaKIHfZaf7KYTVdLzhuBhv
	 QdmJ07L36ttmAmWFfpQ7TyZU8zK+TVb9MK9I+a1ZLGnTvhNj1OiGzxLH0OZ22JHQQvcBZ
	 VzIb3aGCNvYAtoMssxYRyTIqAYLfd5fFU2FWjtOTwlc1ZvwnZdLptjonkYdwuutGf8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054363;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1gVueWZNN6NnmOTuQ1Xyb9Ba0Aj8TBtOePtUKyLYQy4=;
	b=DSZ9xng0HKunWZuk8Acx5vFGDaZcvgcLDecNriUlRKPL/8uqCK3R47lPGVTIl88a8VZb
	 exgcNkn/U1weMDjIHMQ9pKQkw716SUps8Js19UAl8IPPSmQsRRQQlkV3unnCfnxRRKsab
	 DoKnLmsIdAQEd5Yd5wf3MaqdnVRCd881KYN89y0Om5izaVi3XzXeDxCI8Au9Bzi/QFwBE
	 Nkcjahd6S+6QFjcp9NNadHMRnEyd3j9SBhKJoHaeXv8qx0t7WJGqy+BQrc9lsPxBS6f7f
	 p/kY0thafet368YJGt19CXT709eGCW0VD7aQ4S6k1zvLTaw/Ouxyuom02NKKepXCufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUpW7476;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC15606A31A;
	Wed, 23 Dec 2026 19:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUpW7476
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10A5E1F000D9;
	Wed, 23 Dec 2026 19:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798054363;
	bh=1gVueWZNN6NnmOTuQ1Xyb9Ba0Aj8TBtOePtUKyLYQy4=;
	h=From:To:Cc:Subject:Date;
	b=LUpW7476Sbz5SgYlWHOtQAVQm6BT4ps2wxFtdl3imr0EeNqpQVdMC79M+1kpBW5IF
	 8+/dzKyH5LOqJx23nPooqRo3qSRZS14ew56aLDelZihGcS5RRbWKSME05hUmVYOo/Q
	 ar3mTF8r3WQ6CGlvOmtYyAtvyxfdkbgopzYnA5p+gjdFR11sTewpLqq0zqF53afI3u
	 6uZk4v3MeVQWUi+Bh54ZjiESxMS5AlsAoKBL/pU1VeMtH+EisVIoYvdVaSRZLzSmUR
	 B+3B+hRmKvAQxRmqSw2Xh7ioRNxXihJamdPLoXN5+21EB8ZFLOD8Jff4NDSvohDg0U
	 7aiDOcTF9U4Wg==
From: Hamza Mahfooz <hamza@kernel.org>
To: netdev@vger.kernel.org
Cc: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Sahil Chandna <sahilchandna@linux.microsoft.com>,
	linux-hyperv@vger.kernel.org,
	Hamza Mahfooz <hamza@kernel.org>,
	stable@vger.kernel.org,
	Ankit Patodiya <ankit.patodiya@microsoft.com>
Subject: [PATCH net] hv_netvsc: fix deadlock when a VF registers in another netns
Date: Wed, 23 Dec 2026 14:32:28 -0500
Message-ID: <20261223193228.334764-1-hamza@kernel.org>
X-Mailer: git-send-email 2.43.7
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When the host takes a VF away and gives it back, as it does for live
migration and, on Azure, hibernation, the VF registers in init_net. If
its netvsc device is in the netns of a container, netvsc_register_vf()
moves the VF there with dev_change_net_namespace(), from within the VF's
own NETDEV_REGISTER notifier. That notifier runs with the VF's instance
lock held, and the move takes the lock again. If the VF is ops-locked
(as it is for both mlx5 and mana), the task registering it deadlocks
with RTNL held, and the network can't be configured anymore until the VM
is rebooted:

  INFO: task kworker/0:3:302 blocked for more than 10 seconds.
  Call Trace:
   mutex_lock
   __dev_change_net_namespace
   dev_change_net_namespace
   netvsc_register_vf
   netvsc_netdev_event
   notifier_call_chain
   register_netdevice
   register_netdev
   mana_probe

Moving the VF away from netvsc by hand deadlocks the same way:

  ip link set $VF netns $NS

Join the VF in the netns it registers in, and leave the move to
vfns_work, as netvsc already does when it changes netns itself.

The VF now joins before it moves, so the move also runs
netvsc_unregister_vf(). Don't reset vf_add for a move, as the host
doesn't send the VF's association again. Otherwise, if the host takes
the VF away before netvsc brings it up, netvsc_vf_changed() waits for
vf_add with RTNL held until the host offers a VF again (if it ever
does).

Until the work runs, userspace sees the VF in the netns it registered
in, with an IFLA_MASTER from another netns. If the move fails or suspend
cancels it, the VF stays there, but netvsc uses it. A VF which netvsc
doesn't take over is no longer moved.

Cc: stable@vger.kernel.org
Fixes: 7e4d784f5810 ("net: hold netdev instance lock during rtnetlink operations")
Fixes: 4c975fd70002 ("net: hold instance lock during NETDEV_REGISTER/UP")
Reported-by: Ankit Patodiya <ankit.patodiya@microsoft.com>
Closes: https://lore.kernel.org/KUXP153MB1681625CD857F69E50F6F78B8927A@KUXP153MB1681.APCP153.PROD.OUTLOOK.COM
Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
---
The hang was found on Azure, where live migration removes and re-adds
the VF in production. It was reproduced with an unmodified mainline
kernel on Azure VMs with a mana (Standard_D2ds_v5) and a ConnectX-4 Lx
VF (Standard_D4s_v4), by moving the VF by hand and, with mana, by
rebinding its driver. With this change both work on both VMs, and so
does turning accelerated networking off and on, which has the host
remove and re-add the ConnectX VF. The VF carries netvsc's traffic
afterwards. Hibernating the mana VM hung on resume without this change,
because the host re-adds the VF, and works with it.
---
 drivers/net/hyperv/netvsc_drv.c | 32 +++++++++++++-------------------
 1 file changed, 13 insertions(+), 19 deletions(-)

diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index 6fb5c21b88dc5..bd2a35acae42c 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -2338,24 +2338,6 @@ static int netvsc_register_vf(struct net_device *vf_netdev, int context)
 		return NOTIFY_DONE;
 	}
 
-	/* if synthetic interface is a different namespace,
-	 * then move the VF to that namespace; join will be
-	 * done again in that context.
-	 */
-	if (!net_eq(dev_net(ndev), dev_net(vf_netdev))) {
-		ret = dev_change_net_namespace(vf_netdev,
-					       dev_net(ndev), "eth%d");
-		if (ret)
-			netdev_err(vf_netdev,
-				   "could not move to same namespace as %s: %d\n",
-				   ndev->name, ret);
-		else
-			netdev_info(vf_netdev,
-				    "VF moved to namespace with: %s\n",
-				    ndev->name);
-		return NOTIFY_DONE;
-	}
-
 	/* Install netvsc's program before joining, so that a VF which
 	 * refuses it never gets used. Syncing the features first turns
 	 * off LRO, which the VF may not run XDP with.
@@ -2391,6 +2373,14 @@ static int netvsc_register_vf(struct net_device *vf_netdev, int context)
 	vf_netdev->wanted_features = ndev->features;
 	netdev_update_features(vf_netdev);
 
+	/* If the synthetic interface is in a different namespace, the VF
+	 * has to move there. Leave that to vfns_work: the move takes the
+	 * VF's instance lock, which is held around NETDEV_REGISTER. The VF
+	 * joins again when it registers in the new namespace.
+	 */
+	if (!net_eq(dev_net(ndev), dev_net(vf_netdev)))
+		schedule_delayed_work(&net_device_ctx->vfns_work, 0);
+
 	return NOTIFY_OK;
 }
 
@@ -2478,7 +2468,11 @@ static int netvsc_unregister_vf(struct net_device *vf_netdev)
 
 	netdev_info(ndev, "VF unregistering: %s\n", vf_netdev->name);
 
-	reinit_completion(&net_device_ctx->vf_add);
+	/* A VF which only moves to another netns keeps its association with
+	 * the host, so no new message will come to complete vf_add.
+	 */
+	if (vf_netdev->reg_state == NETREG_UNREGISTERING)
+		reinit_completion(&net_device_ctx->vf_add);
 	netdev_rx_handler_unregister(vf_netdev);
 
 	/* Take our program back now that frames from the VF no longer
-- 
2.56.1

