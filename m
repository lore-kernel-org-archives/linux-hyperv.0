Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609026;
	b=pKyKRuL51SmbvVFPKT0jQR/lQcjrFfhKRUSVFreH/xffJ5seNmbuu5bDLzb7o8GAxBJU
	 dVSRK9naGciT4ZIHma1rJIRU0ms1ilopDXQs+6snQiCCix2/+v6wtfQlyFLOzUeUjv4Wf
	 JGTt69RtKjpE42hmmF20r0JLNOK0IHII8rSQuiU88FSUDXjJNJeKQRK56khb6qJo+F++0
	 vGByfHAVehKVFCe2GjD2idOayGOKgC6kBGHCH41jae6ismxpgbcRaFjHuH9KFzs9UWsct
	 f6vRu8GIdY3huRfY9BXiPIRDrZaJjVLCIBdqKJHzVMP8QCR8ISE0VWnVLMTlS2owGpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1dQxrwjqMw5BPkq8Ai+LV+aTb6DrVvoTNcrczNHUpvY=;
	b=Sq099+eQK1oidIxWlmnZIdOhbUiaoj+/cxynJ7qVFVNpIjDsR/9D31V0sNAUf+ejAzsT
	 hIq9dvPaz5h9u68LmaecS3w7ngdFRZAnxb45YdaqJVa4fH9E8JP6QsQvQrQ4CZBqSmCiu
	 ORhbE4YEMLWhlU4o1tAZrUO9sphX46ojqjsQHsU5ptxg0cJ00h2IjQyRE1hex75JjL1A9
	 X2t7bjzVp8FZ7t9xEY8IhtdQcV4DSRXVXrnonKHqStNHb4hGBtGXebAqAJBVFSDNP5KT1
	 SF8o7KvZ5Ahfe7xehwjzc+vXj2AosEXNUfYyZy1e8AA7A2cpDQGrqYAWhAc6xzZk/Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="oT55Q/sN";
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BE1606A336
	for <linux-hyperv@vger.kernel.org>; Fri, 18 Dec 2026 15:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29BE1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oT55Q/sN
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso911741a12.0
        for <linux-hyperv@vger.kernel.org>; Fri, 18 Dec 2026 07:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797609023; x=1798213823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1dQxrwjqMw5BPkq8Ai+LV+aTb6DrVvoTNcrczNHUpvY=;
        b=oT55Q/sNbpeoAVVhbBZCe5Syw2wIlA5xNvxSO1S4yuJCNPaRTp6iTsaBLAc+oI30Wz
         qJxEtWvP1mrCEMJgjjv42U1IfFuDVYMHnR+PARWpGCOoQtFpPYvswcWiCjlEQKkYQFge
         3wzwrw4laMW0PXAzWHRW+RX/sUdBPkdBopaylGTox6lOvcE/8a1PyVVMsuMYGFM1e2YN
         RYTizznB9xdDe3JZ2z51wN1J7Nf4oPal8dPqkC1AOPHSgtchMGnMV4HfWU5eZFjxwtFW
         edhnw2feWgzlVIZM0PXAbzZIB31RH7CNTyDRBfEH01t7mu7RzI5zNrIYNpun99z24j8Z
         9h7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609023; x=1798213823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1dQxrwjqMw5BPkq8Ai+LV+aTb6DrVvoTNcrczNHUpvY=;
        b=qaJQpVrMdr6P2VTUudI1M6sqwnsFZqq2fplW8rVqJm2w9MpZnfGV2C3r6+Y8YKOAhm
         3Z/v5O0nkuYLPr+wcoHOrtkFtK1wMVyByEZIy63w33yKEcCE4bE0x9ExUuguSszfvrSX
         yrVLjtYdrUQu56EVQcJKeMiKsbeQPBIotah/xVN43uAKOmyBDzHgSsLH7DwFtEbb/QI5
         LQZbAx7+ADFlOYtpfavGIuQck81UBLWRhLQpOSByYKGE3aQr3tw4ZrqMR9fn65px4JrF
         s0kLgujy2CQE0QlNmjar+YPIsidsmgVm8W2reGHyc5plctqCkXrD7edIxljYtbSZw0gI
         m6sQ==
X-Forwarded-Encrypted: i=1; AL+hErE8TAkBul+wJyXRuJqzeMHDnea0SXTQ5UGtzhFljqK+n55jVmvK9vG5MtvAV6MRBYEb7CWjQH+43AzRNkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgEj0v0KnYUBKz1Ktpd2nNUX2aHtjIiDDxHhlPcA8bAyjmncaC
	FGbmIOp9lEzk8turc3dHtUCWHGh39lDZjEEKPnp3K7fGwGPDxIEQ325KqsDkg1Bo4Q==
X-Gm-Gg: AZFdTZcfNtoiX09+vuEzorDTsWZyN9Pti5Pg81Bi5U6ClCL22QMeuP/ID2P3gj6fbe0
	M2KUnhzM2/3YSr+riokU/Og/5CS3Ff8jewJVesvWzBabGIxGAighWeqThYwviNMY0uKkynEgdVe
	ywt76gkb7CWqQ2t0J0dyLZyQJhrB0Ft2aVtNkDdKoP/T7jXpgIJiMRXVGNZLehyJWfa6ndltC0m
	AMc90Z6jqEQBA4iYyRK9VUPuJnOSlFcG1zRzDFxMbpFjotShnLOXv4oVG8Hg1A3URjhNReyVAUp
	w9Dw2qn4jQvbgMKFPufob9iuJ4A1231WinCxHga+ZRONfi40X2MBK0yaVKOL293lY3l9HRwUd75
	yTGglIX9jfDtuuBF26ldTrAFH9TJ1aeFdGjeeOsH6nartOKb53v2C+Ma3TJ39mr5f1iLSXnZIgG
	Ge6JXigBrE+7zbcGaK1ulEoFPkrh5DgCIyvog8tqa29TWjof0BPqxjvSb79JfrTwEaifhO6sPwr
	H2nkAu+j77M76iwIja+QfcEhUvp8SZuE1Ilvp7L5ftAhxQ0542yCoZr3e5Dc+la96xDFbWxNrbd
	UAcFXrJNkm3duOKTIYpucmybHy51ankRwoI8/6bGev7CpWLrd7Z3ho0laCxYVG1tRFZEomdMrDR
	yDrSpaDx5qmKkQL05f5+QZjAW6CbGW4N5de+52+aSF521QcJDZ3VP+LB212E58TR+cOc7/ajP5K
	jxyLiJMiwkGVABFbvFJPH15FIWzn/cU2v4/HejWTHC1CGcJrC0EBJopD4R9ux9khey2AZhptGHQ
	rW1kJYTYqxRyvC+HsgTKo+x3E/qV2rMw7wDIuOBKyHaeMcNH91I7EkQc9mcZk4HLXVJLMyApH/4
	5zdy/N4F8hINV2kNwe7PpNR3I73gOqOWNsQ=
X-Received: by 2002:a05:6402:cd82:b0:6bb:579a:c506 with SMTP id 4fb4d7f45d1cf-6cdb08dacc1mr197909a12.2.1797609023376;
        Fri, 18 Dec 2026 07:50:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fe82325asm3317506a12.13.2026.12.18.07.50.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:50:22 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/2] hv_netvsc: fall back to one queue when a sub channel fails to open
Date: Fri, 18 Dec 2026 16:50:18 +0100
Message-ID: <20261218155018.993217-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218155018.993217-1-julius@bairaktaris.de>
References: <20261218155018.993217-1-julius@bairaktaris.de>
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

netvsc_sc_open() counts a sub channel in open_chn even when vmbus_open()
fails, for example when the order-8 ring buffer allocation fails in a
guest with fragmented memory. The channel stays in chan_table with no
ring buffer and a disabled NAPI, and rndis_set_subchannel() goes on as if
it had opened.

The next netvsc_detach() or netvsc_close() then hangs in
netvsc_wait_until_empty(), with RTNL held: napi_synchronize() waits for
NAPI_STATE_SCHED to clear, and a disabled NAPI keeps it set.

  hv_netvsc ... eth0: sub channel open failed: -12
  task:GnsEngine state:D
   msleep+0x38/0x60
   netvsc_wait_until_empty+0x49/0x100
   netvsc_detach+0x135/0x1b0
   netvsc_change_mtu+0xb9/0x120

netvsc_device_remove() would also call napi_disable() on it a second
time, which never returns either.

Record in netvsc_sc_open() which sub channels opened, and fall back to
one queue unless all of them did. A sub channel that opened cannot be
closed on its own; vmbus_close() closes it together with the primary
channel. So when one opened, both callers set the device up again with
one channel, as netvsc_set_channels() does: netvsc_attach() removes and
adds the device, and netvsc_subchan_work(), where the device may already
be up, detaches and attaches it. When none opened, they only drop to one
channel. Either way the device keeps the channel maximum the host
offers, so ethtool -L can raise the count again, and its indirection
table points at the one queue. netvsc_subchan_work() takes the device
info it needs for this before it asks for the sub channels.

netvsc_attach() now sets the real queue counts to 1 whenever the device
ends up with one channel, which also covers ethtool -L combined 1; that
kept the previous counts before. netvsc_subchan_work() runs only after
probe, which set them to 1.

If adding the device again fails, it is left without a netvsc_device, as
after a channel or MTU change whose restore fails: netvsc_attach()
returns the error to its caller, and netvsc_subchan_work() logs it.

Fixes: 7b2ee50c0cd5 ("hv_netvsc: common detach logic")
Link: https://github.com/microsoft/WSL/issues/41622
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2:
- record which sub channels opened in netvsc_sc_open() instead of reading
  the vmbus channel state (Sashiko: use-after-free, false match on the
  primary channel)
- when a sub channel opened, set the device up again with one channel;
  keep the host's channel maximum; one-queue indirection table (Sashiko:
  ethtool -L, stale indirection table, opened sub channels left open)
- set the real queue counts to 1 whenever the device ends up with one
  channel
v1: https://lore.kernel.org/netdev/20261114220358.5429-1-julius@bairaktaris.de/

 drivers/net/hyperv/hyperv_net.h   |  4 ++
 drivers/net/hyperv/netvsc.c       | 32 ++++++++----
 drivers/net/hyperv/netvsc_drv.c   | 86 ++++++++++++++++++++++++++++---
 drivers/net/hyperv/rndis_filter.c | 32 +++++++++++-
 4 files changed, 134 insertions(+), 20 deletions(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index c6033c4a8fb64..92c7d9424503c 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -227,6 +227,9 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 int netvsc_alloc_recv_comp_ring(struct netvsc_device *net_device, u32 q_idx);
 void netvsc_device_remove(struct hv_device *device);
 void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn);
+bool netvsc_subchan_opened(const struct netvsc_device *nvdev);
+void netvsc_subchan_setup(struct net_device *ndev,
+			  struct netvsc_device *nvdev);
 int netvsc_send(struct net_device *net,
 		struct hv_netvsc_packet *packet,
 		struct rndis_message *rndis_msg,
@@ -1145,6 +1148,7 @@ struct netvsc_channel {
 	struct bpf_prog __rcu *bpf_prog;
 	struct xdp_rxq_info xdp_rxq;
 	bool xdp_flush;
+	bool opened;	/* sub channel opened by netvsc_sc_open() */
 
 	struct netvsc_stats_tx tx_stats;
 	struct netvsc_stats_rx rx_stats;
diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
index a9d7afce4a753..a830018ee4ab5 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -112,6 +112,25 @@ void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn)
 	nvdev->num_chn = num_chn;
 }
 
+/**
+ * netvsc_subchan_opened - check whether a sub channel of a device opened
+ * @nvdev: the netvsc device
+ *
+ * Return: true if netvsc_sc_open() opened one of the sub channels below
+ * @nvdev->num_chn.
+ */
+bool netvsc_subchan_opened(const struct netvsc_device *nvdev)
+{
+	u32 i;
+
+	for (i = 1; i < nvdev->num_chn; i++) {
+		if (nvdev->chan_table[i].opened)
+			return true;
+	}
+
+	return false;
+}
+
 /* Worker to setup sub channels on initial setup
  * Initial hotplug event occurs in softirq context
  * and can't wait for channels.
@@ -121,7 +140,6 @@ static void netvsc_subchan_work(struct work_struct *w)
 	struct netvsc_device *nvdev =
 		container_of(w, struct netvsc_device, subchan_work);
 	struct rndis_device *rdev;
-	int ret;
 
 	/* Avoid deadlock with device removal already under RTNL */
 	if (!rtnl_trylock()) {
@@ -130,16 +148,8 @@ static void netvsc_subchan_work(struct work_struct *w)
 	}
 
 	rdev = nvdev->extension;
-	if (rdev) {
-		ret = rndis_set_subchannel(rdev->ndev, nvdev, NULL);
-		if (ret == 0) {
-			netif_device_attach(rdev->ndev);
-		} else {
-			/* fallback to only primary channel */
-			netvsc_drop_channels(nvdev, 1);
-			nvdev->max_chn = 1;
-		}
-	}
+	if (rdev)
+		netvsc_subchan_setup(rdev->ndev, nvdev);
 
 	rtnl_unlock();
 }
diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index beaa67c0c9194..ff30a9f2969c7 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -976,17 +976,13 @@ static void netvsc_devinfo_put(struct netvsc_device_info *dev_info)
 	kfree(dev_info);
 }
 
-static int netvsc_detach(struct net_device *ndev,
-			 struct netvsc_device *nvdev)
+static int __netvsc_detach(struct net_device *ndev,
+			   struct netvsc_device *nvdev)
 {
 	struct net_device_context *ndev_ctx = netdev_priv(ndev);
 	struct hv_device *hdev = ndev_ctx->device_ctx;
 	int ret;
 
-	/* Don't try continuing to try and setup sub channels */
-	if (cancel_work_sync(&nvdev->subchan_work))
-		netvsc_drop_channels(nvdev, 1);
-
 	netvsc_xdp_set(ndev, NULL, NULL, nvdev);
 
 	/* If device was up (receiving) then shutdown */
@@ -1015,14 +1011,26 @@ static int netvsc_detach(struct net_device *ndev,
 	return 0;
 }
 
+static int netvsc_detach(struct net_device *ndev,
+			 struct netvsc_device *nvdev)
+{
+	/* Don't try continuing to try and setup sub channels */
+	if (cancel_work_sync(&nvdev->subchan_work))
+		netvsc_drop_channels(nvdev, 1);
+
+	return __netvsc_detach(ndev, nvdev);
+}
+
 static int netvsc_attach(struct net_device *ndev,
 			 struct netvsc_device_info *dev_info)
 {
 	struct net_device_context *ndev_ctx = netdev_priv(ndev);
 	struct hv_device *hdev = ndev_ctx->device_ctx;
+	struct netvsc_device_info one_chn;
 	struct netvsc_device *nvdev;
 	struct rndis_device *rdev;
 	struct bpf_prog *prog;
+	bool reopen;
 	int ret = 0;
 
 	nvdev = rndis_filter_device_add(hdev, dev_info);
@@ -1032,13 +1040,31 @@ static int netvsc_attach(struct net_device *ndev,
 	if (nvdev->num_chn > 1) {
 		ret = rndis_set_subchannel(ndev, nvdev, dev_info);
 
-		/* if unavailable, just proceed with one queue */
+		/*
+		 * If unavailable, proceed with one queue. A sub channel that
+		 * opened is closed only together with the primary channel, so
+		 * then set the device up again with one channel.
+		 */
 		if (ret) {
+			reopen = netvsc_subchan_opened(nvdev);
 			netvsc_drop_channels(nvdev, 1);
-			nvdev->max_chn = 1;
+			if (reopen) {
+				rndis_filter_device_remove(hdev, nvdev);
+
+				one_chn = *dev_info;
+				one_chn.num_chn = 1;
+				nvdev = rndis_filter_device_add(hdev, &one_chn);
+				if (IS_ERR(nvdev))
+					return PTR_ERR(nvdev);
+			}
 		}
 	}
 
+	if (nvdev->num_chn == 1) {
+		netif_set_real_num_tx_queues(ndev, 1);
+		netif_set_real_num_rx_queues(ndev, 1);
+	}
+
 	prog = dev_info->bprog;
 	if (prog) {
 		bpf_prog_inc(prog);
@@ -1077,6 +1103,50 @@ static int netvsc_attach(struct net_device *ndev,
 	return ret;
 }
 
+/**
+ * netvsc_subchan_setup - open the sub channels of a device after probe
+ * @ndev: the network device
+ * @nvdev: its netvsc device
+ *
+ * For netvsc_subchan_work(), with RTNL held. If a sub channel fails to open,
+ * fall back to one channel. A sub channel that opened is closed only together
+ * with the primary channel, so then set the device up again with one channel.
+ */
+void netvsc_subchan_setup(struct net_device *ndev, struct netvsc_device *nvdev)
+{
+	struct netvsc_device_info *dev_info;
+	bool reopen;
+	int ret;
+
+	/* Taken before a sub channel opens: the fallback needs it */
+	dev_info = netvsc_devinfo_get(nvdev);
+	if (!dev_info) {
+		netvsc_drop_channels(nvdev, 1);
+		return;
+	}
+
+	ret = rndis_set_subchannel(ndev, nvdev, NULL);
+	if (ret == 0) {
+		netif_device_attach(ndev);
+		goto out;
+	}
+
+	/* fallback to only primary channel */
+	reopen = netvsc_subchan_opened(nvdev);
+	netvsc_drop_channels(nvdev, 1);
+	if (reopen) {
+		dev_info->num_chn = 1;
+		ret = __netvsc_detach(ndev, nvdev);
+		if (!ret)
+			ret = netvsc_attach(ndev, dev_info);
+		if (ret)
+			netdev_err(ndev, "unable to set up one channel: %d\n",
+				   ret);
+	}
+out:
+	netvsc_devinfo_put(dev_info);
+}
+
 static int netvsc_set_channels(struct net_device *net,
 			       struct ethtool_channels *channels)
 {
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index b42eaf44188c8..48f0381a1f349 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1272,6 +1272,8 @@ static void netvsc_sc_open(struct vmbus_channel *new_sc)
 		netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_RX,
 				     NULL);
 		napi_disable(&nvchan->napi);
+	} else {
+		nvchan->opened = true;
 	}
 
 	if (atomic_inc_return(&nvscdev->open_chn) == nvscdev->num_chn)
@@ -1290,7 +1292,7 @@ int rndis_set_subchannel(struct net_device *ndev,
 	struct net_device_context *ndev_ctx = netdev_priv(ndev);
 	struct hv_device *hv_dev = ndev_ctx->device_ctx;
 	struct rndis_device *rdev = nvdev->extension;
-	u32 num_subchn;
+	u32 num_subchn, opened = 0;
 	int i, ret;
 
 	ASSERT_RTNL();
@@ -1330,6 +1332,34 @@ int rndis_set_subchannel(struct net_device *ndev,
 	wait_event(nvdev->subchan_open,
 		   atomic_read(&nvdev->open_chn) == nvdev->num_chn);
 
+	/* Pairs with atomic_inc_return() in netvsc_sc_open() */
+	smp_rmb();
+
+	/*
+	 * open_chn also counts the sub channels that failed to open. They
+	 * have no ring buffer and a disabled NAPI, so fall back to one queue:
+	 * disable the NAPI of those that opened, and let the caller close them.
+	 */
+	for (i = 1; i < nvdev->num_chn; i++) {
+		if (nvdev->chan_table[i].opened)
+			opened++;
+	}
+	if (opened != nvdev->num_chn - 1) {
+		netdev_warn(ndev, "%u of %u sub channels opened, using one queue\n",
+			    opened, nvdev->num_chn - 1);
+		for (i = 1; i < nvdev->num_chn; i++) {
+			if (!nvdev->chan_table[i].opened)
+				continue;
+
+			netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_TX,
+					     NULL);
+			netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_RX,
+					     NULL);
+			napi_disable(&nvdev->chan_table[i].napi);
+		}
+		return -EIO;
+	}
+
 	for (i = 0; i < VRSS_SEND_TAB_SIZE; i++)
 		ndev_ctx->tx_table[i] = i % nvdev->num_chn;
 
-- 
2.53.0

