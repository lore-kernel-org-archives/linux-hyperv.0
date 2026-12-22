Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944370;
	b=D69+cCMdrCnUSGJ+JjJ4ZFALbrzsM0nTN4rTW89gsAky9dCrSa99jP+LjiQb5o23aEVf
	 0ReiqT1pEwS/uq/0fHXJCsfa2iOUoZYVzfIlp7Kk9jU+sDB8vSC1XmfqgL1wnEtwT1JvR
	 I9mckmcwHQsNcyqqXVlIxT5TYAyawHu8roVm/3CBCAhD4qXLTp8xXN70X5eOy64LE2a29
	 IQXshjPQ3p7u3i48OWAZCBVlltqeH5L6lDZDH+gL8kINhulyih8ZpkyeQyQ4BOGI4uZF7
	 NSNQX8IJ5y6DQ41+6mGF9XwRFAr/MSX1S7wTcKaI2tPb7alJ+VmGkUiYE/Ri/5cvOOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944370;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jnk6MdOD9Pp7p5TmAj0diyikHpEA9Kxk+qMxPffdWco=;
	b=IVtulXy5An7exi3jS3/98Pv/k6D6qTr0i7RKbcmi/BBXuJmk8EEsLzoW2LjLbOxwk3td
	 vWimkIXdW2BJgU2CkJUrwd2NGiCmzMWZmygQogKVIij0vl77mLigeiWiRyq4HOtWzdtiP
	 K35xfljqUvC2kRouoMRzC6q0eRGESwlSdMPdbiiNNiEaDi0/AZO2W07DKW8tLdS1dJRrf
	 ApIOmq/8y5P6cFsYEirJvrLZyGZ+Y9ba60LnCa+jy/Ictn3Ps3n4bzQpm41q5nGMgCW/g
	 JzaQFV7utHYWptTAx4BxD8RMbnXm5q0oPNmQrOEa0emr7QWnYx9sRznGkVv9L3qRIPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=sGdoFJPd;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2A9B606A686;
	Tue, 22 Dec 2026 12:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A9B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=sGdoFJPd
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id 9412720B7178; Tue, 22 Dec 2026 04:59:29 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 9412720B7178
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797944369;
	bh=jnk6MdOD9Pp7p5TmAj0diyikHpEA9Kxk+qMxPffdWco=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=sGdoFJPdyFIt3Zh4G2ZRX3WZFnB+qUehMSZeVFMFl2/uYj6jR2s8yqQ99iXkUu8P3
	 TO5cm5pGszz21EfmLPP5ClFsQ30HwUfEeywA76EU1KgZ3kqR4HGbRHkt7yNafRN3Pc
	 Ug0w1dlWgS4TMMhLI/xK31CXIua2yOod4r+SgALU=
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
	kys@microsoft.com,
	stephen@networkplumber.org,
	mikelley@microsoft.com,
	shradhagupta@linux.microsoft.com,
	parri.andrea@gmail.com
Cc: julius@bairaktaris.de,
	Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Subject: [PATCH v2 9/9] net: hv_netvsc: do not wait forever for the host on a rescinded channel
Date: Tue, 22 Dec 2026 04:59:00 -0800
Message-ID: <20261222125904.95118-10-ernis@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261222125904.95118-1-ernis@linux.microsoft.com>
References: <20261222125904.95118-1-ernis@linux.microsoft.com>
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

RNDIS requests, subchannel setup and send draining can wait forever
when rescind prevents the host from completing them. A waiter holding
RTNL can block removal and prevent release of the channel ID.

Check for rescind at one-second intervals and stop waiting when the
primary is rescinded. Return -ENODEV from request and setup waits, fail
synchronous attach rather than falling back on rescind, and skip
rescinded channels when checking for outstanding sends.

Stop TX and multicast work before RNDIS teardown. Keep RNDIS requests
alive while the receive path uses them, and unmap request DMA on final
release. Discard unsent batches, but reclaim outstanding TX SKBs only
after successful ring teardown.

Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
Changes in v2:
- Fail synchronous attach rather than falling back when subchannel setup
  fails on a rescinded primary.
- Stop multicast work before RNDIS teardown and skip rescinded channels
  when checking for outstanding sends.
- Unmap RNDIS request DMA buffers on final release.
- Discard unsent TX batches, and reclaim pending TX SKBs only after
  successful ring teardown.
---
 drivers/net/hyperv/netvsc.c       |  58 +++++++++++-
 drivers/net/hyperv/netvsc_drv.c   |  12 ++-
 drivers/net/hyperv/rndis_filter.c | 143 ++++++++++++++++++++++++++----
 3 files changed, 192 insertions(+), 21 deletions(-)

diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
index d4f645132..da7da6ea7 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -766,6 +766,38 @@ static int netvsc_connect_vsp(struct hv_device *device,
 	return ret;
 }
 
+static void netvsc_drain_chan_pending_tx(struct hv_device *device,
+					 struct netvsc_device *nvdev,
+					 struct netvsc_channel *nvchan,
+					 struct sk_buff_head *pending_skbs)
+{
+	struct vmbus_channel *chan = nvchan->channel;
+	u32 trans_id;
+
+	if (nvchan->msd.skb) {
+		dev_kfree_skb_any(nvchan->msd.skb);
+		nvchan->msd.skb = NULL;
+		nvchan->msd.pkt = NULL;
+		nvchan->msd.count = 0;
+	}
+
+	if (!chan || (nvchan != &nvdev->chan_table[0] && chan == device->channel))
+		return;
+
+	for (trans_id = 1; trans_id <= chan->requestor.size; trans_id++) {
+		u64 req_addr = vmbus_request_addr(chan, trans_id);
+
+		if (req_addr == VMBUS_RQST_ERROR ||
+		    req_addr == VMBUS_NO_RQSTOR || !req_addr ||
+		    req_addr == (unsigned long)&nvdev->channel_init_pkt)
+			continue;
+
+		__skb_queue_tail(pending_skbs,
+				 (struct sk_buff *)(unsigned long)req_addr);
+	}
+	atomic_set(&nvchan->queue_sends, 0);
+}
+
 /*
  * netvsc_device_remove - Callback when the root bus device is removed
  */
@@ -775,12 +807,15 @@ void netvsc_device_remove(struct hv_device *device)
 	struct net_device_context *net_device_ctx = netdev_priv(ndev);
 	struct netvsc_device *net_device
 		= rtnl_dereference(net_device_ctx->nvdev);
+	struct sk_buff_head pending_skbs;
+	struct sk_buff *skb;
 	int i;
 
 	netvsc_revoke_recv_buf(device, net_device, ndev);
 	netvsc_revoke_send_buf(device, net_device, ndev);
 
 	RCU_INIT_POINTER(net_device_ctx->nvdev, NULL);
+	synchronize_net();
 	vmbus_set_sc_create_callback(device->channel, NULL);
 
 	/* Disable NAPI and disassociate its context from the device. */
@@ -793,14 +828,30 @@ void netvsc_device_remove(struct hv_device *device)
 		netif_napi_del(&nvchan->napi);
 	}
 
+	__skb_queue_head_init(&pending_skbs);
+	for (i = 0; i < VRSS_CHANNEL_MAX; i++)
+		netvsc_drain_chan_pending_tx(device, net_device,
+					     &net_device->chan_table[i],
+					     &pending_skbs);
+
 	/*
 	 * At this point, no one should be accessing net_device
 	 * except in here
 	 */
 	netdev_dbg(ndev, "net device safe to remove\n");
 
-	/* Now, we can close the channel safely */
-	vmbus_close(device->channel);
+	/*
+	 * Now, we can close the channel safely. Reclaim uncompleted TX SKBs
+	 * only after ring GPADL teardown succeeds.
+	 */
+	if (vmbus_disconnect_ring(device->channel) == 0) {
+		vmbus_free_ring(device->channel);
+		while ((skb = __skb_dequeue(&pending_skbs)) != NULL) {
+			netvsc_dma_unmap(device,
+					 (struct hv_netvsc_packet *)skb->cb);
+			dev_kfree_skb_any(skb);
+		}
+	}
 
 	/* Must do the GPADL teardown after channel is closed */
 	netvsc_teardown_recv_gpadl(device, net_device, ndev);
@@ -1069,6 +1120,7 @@ void netvsc_dma_unmap(struct hv_device *hv_dev,
 				 DMA_TO_DEVICE);
 
 	kfree(packet->dma_range);
+	packet->dma_range = NULL;
 }
 
 /* netvsc_dma_map - Map swiotlb bounce buffer with data page of
@@ -1198,13 +1250,13 @@ static inline int netvsc_send_pkt(
 		rpkt->send_buf_section_size = packet->total_data_buflen;
 
 	req_id = (ulong)skb;
+	packet->dma_range = NULL;
 
 	if (out_channel->rescind)
 		return -ENODEV;
 
 	trace_nvsp_send_pkt(ndev, out_channel, rpkt);
 
-	packet->dma_range = NULL;
 	if (packet->page_buf_cnt) {
 		struct vmbus_channel_packet_page_buffer desc;
 		u32 desc_size;
diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index 229ad7cb4..ac388f559 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -1035,6 +1035,8 @@ static int netvsc_attach(struct net_device *ndev,
 		/* if unavailable, just proceed with one queue */
 		if (ret) {
 			netvsc_subchannel_fallback(ndev, nvdev);
+			if (READ_ONCE(hdev->channel->rescind))
+				goto err1;
 			ret = netif_set_real_num_queues(ndev, 1, 1);
 			if (ret) {
 				netdev_err(ndev, "failed to set fallback queue counts: %d\n",
@@ -2682,8 +2684,16 @@ static void netvsc_remove(struct hv_device *dev)
 	if (vf_netdev)
 		netvsc_unregister_vf(vf_netdev);
 
-	if (nvdev)
+	if (nvdev) {
+		/*
+		 * Stop the tx path before tearing down the rndis device, so
+		 * no new packets are queued to a possibly already-rescinded
+		 * VMBus channel while rndis_filter_device_remove() is
+		 * draining outstanding completions.
+		 */
+		netvsc_tx_disable(nvdev, net);
 		rndis_filter_device_remove(dev, nvdev);
+	}
 
 	unregister_netdevice(net);
 	list_del(&ndev_ctx->list);
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 64123b8ec..ee73e728c 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -18,6 +18,7 @@
 #include <linux/if_vlan.h>
 #include <linux/nls.h>
 #include <linux/vmalloc.h>
+#include <linux/refcount.h>
 #include <linux/rtnetlink.h>
 #include <linux/ucs2_string.h>
 #include <linux/string.h>
@@ -31,6 +32,7 @@ static void rndis_set_multicast(struct work_struct *w);
 struct rndis_request {
 	struct list_head list_ent;
 	struct completion  wait_event;
+	refcount_t refs;
 
 	struct rndis_message response_msg;
 	/*
@@ -92,6 +94,7 @@ static struct rndis_request *get_rndis_request(struct rndis_device *dev,
 		return NULL;
 
 	init_completion(&request->wait_event);
+	refcount_set(&request->refs, 1);
 
 	rndis_msg = &request->request_msg;
 	rndis_msg->ndis_msg_type = msg_type;
@@ -115,16 +118,59 @@ static struct rndis_request *get_rndis_request(struct rndis_device *dev,
 	return request;
 }
 
+static void rndis_request_put_ref(struct hv_device *hv_dev,
+				  struct rndis_request *req)
+{
+	if (refcount_dec_and_test(&req->refs)) {
+		netvsc_dma_unmap(hv_dev, &req->pkt);
+		kfree(req);
+	}
+}
+
 static void put_rndis_request(struct rndis_device *dev,
 			    struct rndis_request *req)
 {
+	struct net_device_context *ndev_ctx = netdev_priv(dev->ndev);
 	unsigned long flags;
 
 	spin_lock_irqsave(&dev->request_lock, flags);
 	list_del(&req->list_ent);
 	spin_unlock_irqrestore(&dev->request_lock, flags);
 
-	kfree(req);
+	rndis_request_put_ref(ndev_ctx->device_ctx, req);
+}
+
+/*
+ * Has the primary vmbus channel been rescinded, e.g. because the vNIC is
+ * being hot-removed?  Once it is, the host stops processing the ring buffer,
+ * so every unbounded wait on host activity in this file has to give up.
+ */
+static bool netvsc_channel_rescinded(const struct net_device *ndev)
+{
+	const struct net_device_context *ndev_ctx = netdev_priv(ndev);
+
+	return READ_ONCE(ndev_ctx->device_ctx->channel->rescind);
+}
+
+/*
+ * Wait for the host to respond to an RNDIS request.  Several callers hold
+ * RTNL across this wait, and blocking forever there deadlocks the rescind
+ * handler, which needs RTNL too.  Setting of chan->rescind does not wake the
+ * completion, so poll it.  Returns -ENODEV once the channel is gone.
+ */
+static int rndis_wait_for_response(struct rndis_device *dev,
+				   struct rndis_request *request)
+{
+	while (!wait_for_completion_timeout(&request->wait_event, HZ)) {
+		if (netvsc_channel_rescinded(dev->ndev)) {
+			netdev_err(dev->ndev,
+				   "RNDIS request 0x%x aborted, channel rescinded\n",
+				   request->request_msg.ndis_msg_type);
+			return -ENODEV;
+		}
+	}
+
+	return 0;
 }
 
 static void dump_rndis_message(struct net_device *netdev,
@@ -312,6 +358,8 @@ static void rndis_filter_receive_response(struct net_device *ndev,
 		 * field
 		 */
 		if (request->request_msg.msg.init_req.req_id == *req_id) {
+			/* Keep the request alive after dropping request_lock. */
+			refcount_inc(&request->refs);
 			found = true;
 			break;
 		}
@@ -319,6 +367,9 @@ static void rndis_filter_receive_response(struct net_device *ndev,
 	spin_unlock_irqrestore(&dev->request_lock, flags);
 
 	if (found) {
+		struct hv_device *hv_dev =
+			((struct net_device_context *)netdev_priv(ndev))->device_ctx;
+
 		if (resp->msg_len <=
 		    sizeof(struct rndis_message) + RNDIS_EXT_LEN) {
 			memcpy(&request->response_msg, resp, RNDIS_HEADER_SIZE + sizeof(*req_id));
@@ -349,9 +400,9 @@ static void rndis_filter_receive_response(struct net_device *ndev,
 			}
 		}
 
-		netvsc_dma_unmap(((struct net_device_context *)
-			netdev_priv(ndev))->device_ctx, &request->pkt);
+		netvsc_dma_unmap(hv_dev, &request->pkt);
 		complete(&request->wait_event);
+		rndis_request_put_ref(hv_dev, request);
 	} else {
 		netdev_err(ndev,
 			"no rndis request found for this response "
@@ -695,7 +746,9 @@ static int rndis_filter_query_device(struct rndis_device *dev,
 	if (ret != 0)
 		goto cleanup;
 
-	wait_for_completion(&request->wait_event);
+	ret = rndis_wait_for_response(dev, request);
+	if (ret != 0)
+		goto cleanup;
 
 	/* Copy the response back */
 	query_complete = &request->response_msg.msg.query_complete;
@@ -835,7 +888,9 @@ int rndis_filter_set_device_mac(struct netvsc_device *nvdev,
 	if (ret != 0)
 		goto cleanup;
 
-	wait_for_completion(&request->wait_event);
+	ret = rndis_wait_for_response(rdev, request);
+	if (ret != 0)
+		goto cleanup;
 
 	set_complete = &request->response_msg.msg.set_complete;
 	if (set_complete->status != RNDIS_STATUS_SUCCESS)
@@ -891,7 +946,10 @@ rndis_filter_set_offload_params(struct net_device *ndev,
 	if (ret != 0)
 		goto cleanup;
 
-	wait_for_completion(&request->wait_event);
+	ret = rndis_wait_for_response(rdev, request);
+	if (ret != 0)
+		goto cleanup;
+
 	set_complete = &request->response_msg.msg.set_complete;
 	if (set_complete->status != RNDIS_STATUS_SUCCESS) {
 		netdev_err(ndev, "Fail to set offload on host side:0x%x\n",
@@ -958,7 +1016,10 @@ static int rndis_set_rss_param_msg(struct rndis_device *rdev,
 	if (ret != 0)
 		goto cleanup;
 
-	wait_for_completion(&request->wait_event);
+	ret = rndis_wait_for_response(rdev, request);
+	if (ret != 0)
+		goto cleanup;
+
 	set_complete = &request->response_msg.msg.set_complete;
 	if (set_complete->status == RNDIS_STATUS_SUCCESS) {
 		if (!(flag & NDIS_RSS_PARAM_FLAG_DISABLE_RSS) &&
@@ -1046,8 +1107,9 @@ static int rndis_filter_set_packet_filter(struct rndis_device *dev,
 
 	ret = rndis_filter_send_request(dev, request);
 	if (ret == 0) {
-		wait_for_completion(&request->wait_event);
-		dev->filter = new_filter;
+		ret = rndis_wait_for_response(dev, request);
+		if (ret == 0)
+			dev->filter = new_filter;
 	}
 
 	put_rndis_request(dev, request);
@@ -1111,7 +1173,11 @@ static int rndis_filter_init_device(struct rndis_device *dev,
 		goto cleanup;
 	}
 
-	wait_for_completion(&request->wait_event);
+	ret = rndis_wait_for_response(dev, request);
+	if (ret != 0) {
+		dev->state = RNDIS_DEV_UNINITIALIZED;
+		goto cleanup;
+	}
 
 	init_complete = &request->response_msg.msg.init_complete;
 	status = init_complete->status;
@@ -1136,8 +1202,12 @@ static bool netvsc_device_idle(const struct netvsc_device *nvdev)
 {
 	int i;
 
-	for (i = 0; i < nvdev->num_chn; i++) {
+	for (i = 0; i < VRSS_CHANNEL_MAX; i++) {
 		const struct netvsc_channel *nvchan = &nvdev->chan_table[i];
+		struct vmbus_channel *chan = READ_ONCE(nvchan->channel);
+
+		if (!chan || READ_ONCE(chan->rescind))
+			continue;
 
 		if (nvchan->mrc.first != nvchan->mrc.next)
 			return false;
@@ -1176,8 +1246,19 @@ static void rndis_filter_halt_device(struct netvsc_device *nvdev,
 	/* Force flag to be ordered before waiting */
 	wmb();
 
-	/* Wait for all send completions */
-	wait_event(nvdev->wait_drain, netvsc_device_idle(nvdev));
+	/*
+	 * Wait for all send/recv completions to drain.  A rescinded channel
+	 * never delivers them, and this is the wait that keeps the guest from
+	 * sending CHANNELMSG_RELID_RELEASED.  It is on a waitqueue rather than
+	 * a completion, so it cannot use rndis_wait_for_response().
+	 */
+	while (!netvsc_device_idle(nvdev) &&
+	       !netvsc_channel_rescinded(dev->ndev)) {
+		wait_event_timeout(nvdev->wait_drain,
+				   netvsc_device_idle(nvdev) ||
+				   netvsc_channel_rescinded(dev->ndev),
+				   HZ);
+	}
 
 	if (request)
 		put_rndis_request(dev, request);
@@ -1265,6 +1346,7 @@ static void netvsc_sc_open(struct vmbus_channel *new_sc)
 	if (ret != 0) {
 		netdev_notice(ndev, "sub channel open failed: %d\n", ret);
 		netvsc_napi_disable(nvchan);
+		WRITE_ONCE(nvchan->channel, new_sc->primary_channel);
 	} else {
 		atomic_inc(&nvscdev->open_chn_ok);
 	}
@@ -1309,7 +1391,18 @@ int rndis_set_subchannel(struct net_device *ndev,
 		return ret;
 	}
 
-	wait_for_completion(&nvdev->channel_init_wait);
+	/*
+	 * A rescinded channel never completes this, and this function is
+	 * called with RTNL held, which would block the rescind handler in
+	 * netvsc_remove() forever.  Bail out once the channel is gone.
+	 */
+	while (!wait_for_completion_timeout(&nvdev->channel_init_wait, HZ)) {
+		if (netvsc_channel_rescinded(ndev)) {
+			netdev_err(ndev, "sub channel allocate aborted, channel rescinded\n");
+			return -ENODEV;
+		}
+	}
+
 	if (init_packet->msg.v5_msg.subchn_comp.status != NVSP_STAT_SUCCESS) {
 		netdev_err(ndev, "sub channel request failed\n");
 		return -EIO;
@@ -1323,9 +1416,23 @@ int rndis_set_subchannel(struct net_device *ndev,
 	nvdev->num_chn = 1 +
 		init_packet->msg.v5_msg.subchn_comp.num_subchannels;
 
-	/* Read OPEN results after observing all completion updates. */
-	wait_event(nvdev->subchan_open,
-		   atomic_read_acquire(&nvdev->open_chn) == nvdev->num_chn);
+	/*
+	 * Wait for all sub channels to open.  If the device is rescinded while
+	 * they are being offered, netvsc_sc_open() is not called for the
+	 * remaining ones and open_chn never reaches num_chn.
+	 */
+	while (atomic_read_acquire(&nvdev->open_chn) != nvdev->num_chn &&
+	       !netvsc_channel_rescinded(ndev)) {
+		wait_event_timeout(nvdev->subchan_open,
+				   atomic_read_acquire(&nvdev->open_chn) == nvdev->num_chn ||
+				   netvsc_channel_rescinded(ndev),
+				   HZ);
+	}
+
+	if (netvsc_channel_rescinded(ndev)) {
+		netdev_err(ndev, "sub channel open aborted, channel rescinded\n");
+		return -ENODEV;
+	}
 
 	if (nvdev->num_chn > 1 && !atomic_read(&nvdev->open_chn_ok)) {
 		netdev_err(ndev, "no sub channel could be opened\n");
@@ -1630,6 +1737,8 @@ void rndis_filter_device_remove(struct hv_device *dev,
 
 	ndc = netdev_priv(net);
 
+	disable_work_sync(&rndis_dev->mcast_work);
+
 	/* Halt and release the rndis device */
 	rndis_filter_halt_device(net_dev, rndis_dev);
 
-- 
2.34.1

