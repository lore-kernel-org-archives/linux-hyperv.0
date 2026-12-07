Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623518;
	b=B0QgoI7igpusFG/frwvwyWAWiPRA2eTuh5JIpf0gIwss5FLdNQS91jpj98CSI8vDaJO+
	 E9TgkXifuVgHUu+E3nI99oz/UNgqbZ8ecvIqqWqLZw75GtfXYHSiy/rfaVZp6/9VOZlnO
	 mlJUBOAHoTNda7YOz/tHDPTjK9sOAjOY+2UJXa4HJlsVdLS7i9w2nuSEUce5cftO8xFEe
	 O2vHtaLcNGeclifUqd8oMUMSiDRmXc9pUZLre4QfhxPTbydnmYCUUT/yG2rV9UworO3F0
	 d682nVwiMeqVbPDXKNcSWzKl3PwCLzlkfqCZwc2OYlCtD8kfWM8FVxoB/qdJOi3zDVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623518;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WUkk7sneiDD+LzzRKt5PYZVy1sS0ESRkY5SOvpQvBiM=;
	b=t+xXQtuT1ywETqum6JDAgw5iA4XsHO/dGxijR9/ibaKxs7UTEAjIJ6paQ1+A1zREqOdd
	 Xfsh2wpxmqN6/7Q/HHmQZqq3CKrNnVssVCzqBMCpqJy6gQB73In3Ps1dNKydDw+s/f0hk
	 voBwKXi0Ol15VWaJaZUE0VuN1l0qAMXwjT4fpoz9puFlDnhnLu9nsox30b7mcr62eTqTz
	 /nZuG08oaWp+2Xv7DN4CC3/5gmMyORwtN695/MbQFNhbtKoeZg8ir41K4ekLokmdUEqIT
	 Q+V9f+HK1NdSzbeXX8zUwpeOkPwIy/FbRsrOguHjUtBffUR1imsW7rk2mBLM9al1Iug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=C8ND218w;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA3EC606A337;
	Mon,  7 Dec 2026 06:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA3EC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=C8ND218w
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id D193120B7187; Sun,  6 Dec 2026 22:05:15 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com D193120B7187
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796623515;
	bh=WUkk7sneiDD+LzzRKt5PYZVy1sS0ESRkY5SOvpQvBiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=C8ND218wcCDsW1Nd7Fq7HmzOC9D+r7YFjPyeY57QKtujqwOUdeeY1ktSTnBrU7AsF
	 UovA2Lh+KxmKhwUXNq8+s8vy75ggpXg9prIdOL2KSEUNPlR38d5m3PsKJTf8gUivz4
	 HDPCZd/TfIktZ0rrTzxhnI9UAWCk5aYUIkHkWlyo=
From: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	juvazq@linux.microsoft.com,
	linmq006@gmail.com,
	gregkh@linuxfoundation.org,
	kys@microsoft.com
Cc: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Subject: [PATCH 5/9] net: hv_netvsc: disable a sub channel NAPI exactly once
Date: Sun,  6 Dec 2026 22:05:05 -0800
Message-ID: <20261207060510.511998-6-ernis@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207060510.511998-1-ernis@linux.microsoft.com>
References: <20261207060510.511998-1-ernis@linux.microsoft.com>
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

A failed subchannel OPEN disables NAPI, but device removal may disable
it again. A second napi_disable() without a matching enable can hang.
Conversely, primary-only fallback can delete NAPI for successfully
opened children without first disabling it.

Track enabled state per channel and use an atomic claim to avoid
duplicate disable calls. Use the helper in OPEN failure, fallback,
removal and initialization cleanup, and disable child NAPI before
deleting it during fallback.

Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
 drivers/net/hyperv/hyperv_net.h   | 18 +++++++++++++++++
 drivers/net/hyperv/netvsc.c       | 33 ++++++++++++++++++++++++-------
 drivers/net/hyperv/rndis_filter.c |  3 ++-
 3 files changed, 46 insertions(+), 8 deletions(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index 4841367fd..503f844fe 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -1136,6 +1136,7 @@ struct netvsc_channel {
 	void *recv_buf; /* buffer to copy packets out from the receive buffer */
 	const struct vmpacket_descriptor *desc;
 	struct napi_struct napi;
+	atomic_t napi_enabled;
 	struct multi_send_data msd;
 	struct multi_recv_comp mrc;
 	atomic_t queue_sends;
@@ -1149,6 +1150,23 @@ struct netvsc_channel {
 	struct netvsc_stats_rx rx_stats;
 };
 
+/*
+ * Disable a netvsc channel NAPI exactly once.  napi_disable() leaves
+ * NAPI_STATE_SCHED set and spins for as long as it is set, so a second call
+ * never returns, and it spins holding the netdev instance lock, which wedges
+ * every other netdev_lock() user and through them RTNL.  netvsc_sc_open() and
+ * the sub channel setup fallback are not serialised against each other, so
+ * claim the disable atomically.  Return true if this caller performed it.
+ */
+static inline bool netvsc_napi_disable(struct netvsc_channel *nvchan)
+{
+	if (atomic_cmpxchg(&nvchan->napi_enabled, 1, 0) != 1)
+		return false;
+
+	napi_disable(&nvchan->napi);
+	return true;
+}
+
 /* Per netvsc device */
 struct netvsc_device {
 	u32 nvsp_version;
diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
index fc6548b16..0a7040d3c 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -117,8 +117,19 @@ static void netvsc_subchan_work(struct work_struct *w)
 			netif_device_attach(rdev->ndev);
 		} else {
 			/* fallback to only primary channel */
-			for (i = 1; i < nvdev->num_chn; i++)
-				netif_napi_del(&nvdev->chan_table[i].napi);
+			for (i = 1; i < nvdev->num_chn; i++) {
+				struct netvsc_channel *nvchan =
+					&nvdev->chan_table[i];
+
+				/*
+				 * netif_napi_del() requires the NAPI to be
+				 * disabled, and some sub channels may have
+				 * opened before the setup was aborted.
+				 */
+				netvsc_napi_disable(nvchan);
+
+				netif_napi_del(&nvchan->napi);
+			}
 
 			nvdev->max_chn = 1;
 			nvdev->num_chn = 1;
@@ -732,17 +743,24 @@ void netvsc_device_remove(struct hv_device *device)
 
 	/* Disable NAPI and disassociate its context from the device. */
 	for (i = 0; i < net_device->num_chn; i++) {
+		struct netvsc_channel *nvchan = &net_device->chan_table[i];
+
 		/* See also vmbus_reset_channel_cb(). */
-		/* only disable enabled NAPI channel */
-		if (i < ndev->real_num_rx_queues) {
+		/*
+		 * netvsc_sc_open() already disables the NAPI of a sub channel
+		 * whose vmbus_open() failed, so only disable it if it is still
+		 * enabled.
+		 */
+		if (i < ndev->real_num_rx_queues &&
+		    atomic_read(&nvchan->napi_enabled)) {
 			netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_TX,
 					     NULL);
 			netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_RX,
 					     NULL);
-			napi_disable(&net_device->chan_table[i].napi);
+			netvsc_napi_disable(nvchan);
 		}
 
-		netif_napi_del(&net_device->chan_table[i].napi);
+		netif_napi_del(&nvchan->napi);
 	}
 
 	/*
@@ -1836,6 +1854,7 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 	/* Enable NAPI handler before init callbacks */
 	netif_napi_add(ndev, &net_device->chan_table[0].napi, netvsc_poll);
 	napi_enable(&net_device->chan_table[0].napi);
+	atomic_set(&net_device->chan_table[0].napi_enabled, 1);
 	netif_queue_set_napi(ndev, 0, NETDEV_QUEUE_TYPE_RX,
 			     &net_device->chan_table[0].napi);
 	netif_queue_set_napi(ndev, 0, NETDEV_QUEUE_TYPE_TX,
@@ -1883,7 +1902,7 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 cleanup:
 	netif_queue_set_napi(ndev, 0, NETDEV_QUEUE_TYPE_TX, NULL);
 	netif_queue_set_napi(ndev, 0, NETDEV_QUEUE_TYPE_RX, NULL);
-	napi_disable(&net_device->chan_table[0].napi);
+	netvsc_napi_disable(&net_device->chan_table[0]);
 	netif_napi_del(&net_device->chan_table[0].napi);
 
 cleanup2:
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 9b6c44979..3a4972186 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1257,6 +1257,7 @@ static void netvsc_sc_open(struct vmbus_channel *new_sc)
 	 * out if napi was not enabled.
 	 */
 	napi_enable(&nvchan->napi);
+	atomic_set(&nvchan->napi_enabled, 1);
 	netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_RX,
 			     &nvchan->napi);
 	netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_TX,
@@ -1271,7 +1272,7 @@ static void netvsc_sc_open(struct vmbus_channel *new_sc)
 				     NULL);
 		netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_RX,
 				     NULL);
-		napi_disable(&nvchan->napi);
+		netvsc_napi_disable(nvchan);
 	}
 
 	if (atomic_inc_return(&nvscdev->open_chn) == nvscdev->num_chn)
-- 
2.34.1

