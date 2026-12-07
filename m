Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623531;
	b=wv+DIXsxZeMBUQzVpzOIAA6/S3CQCUDxdrDOjAlgZLsxuhQ9wBvE7mBnqHIZmx6aJieY
	 MKzeQqNFTsEv9LIh633TXO77VkGWUGyDq3CPnqaiy5CesXFqET/sZFESka41AWJg9yYus
	 VpkbnQQewvcbL/eWM6y/kAZA3xJ+zUwIyF8xGys5XTp97m9VasDKOZtO9r9uOKDjJdYsa
	 gEo3X8vBYlKQCunvCv6sa7pSio3u0RCTT2rjlVdyWyFkGWmfpb7viLDc4881fV9pIsiZg
	 1Bm36eRBZ8e9qXZFeeSecq2X/WncWe2Ar1QgpK40wXwUhFYIzxQfHQHXHcnAevlJhWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623531;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lbs6zjrbkPq1xR5DkgV6A6WksnoEUHieDY20LbF2B2k=;
	b=Ki2fv+kiUpI9KsmgQV9oN+iqg51QmBqFkty1Ln/O6YJe/xO1j3C7l3JnWp/z8LRlk+kD
	 SfKNCVKcVOAvJgaGqdLsqrHg2mb9X6UkuXYu+ZE97vuxmS2VikncuZUshLEcQpl+eDX7o
	 TVk3SkQVDbQeP1hAaPZkMw49tHq9ky3BCAAO4kkmGMVfBdRux0XvtxieREtMks+G3F1jo
	 XPXcoksdWJ7WnLQn3kykyCHvapOPwmuOOE2jOS8Z85nrP7uyhXrJIU5+WeVYWV/xs2WIG
	 y4o571BCnkaFlOJi2Rp14DDWqyzPHRFqmKeR+v96YlCxWknqeEuLI/jJtuwfR/QVPww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=rsYSdlKC;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1D6E606A6AB;
	Mon,  7 Dec 2026 06:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1D6E606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=rsYSdlKC
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id E41C720B7198; Sun,  6 Dec 2026 22:05:24 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com E41C720B7198
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796623524;
	bh=lbs6zjrbkPq1xR5DkgV6A6WksnoEUHieDY20LbF2B2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rsYSdlKCTlUMf2cEoBMILoa6BFWYO8XhSKxxL0/BOTUlW8w3IzJFrrgw1RafKSDg9
	 tbC9YupowuTYY3I9V1n6CxOB90nE/NzdRwl+/1rBly/1Z8B/jPuXRc4F2Y8SYafhFU
	 ZzwU3Lh9OWxoUyTm7FfD7GfWOGFv//6ySB0r+SL4=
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
Subject: [PATCH 9/9] net: hv_netvsc: do not wait forever for the host on a rescinded channel
Date: Sun,  6 Dec 2026 22:05:09 -0800
Message-ID: <20261207060510.511998-10-ernis@linux.microsoft.com>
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

RNDIS requests, subchannel setup and HALT draining can wait forever
after primary-channel rescind prevents further host completions. These
waits can hold RTNL, blocking removal and preventing release of the
channel identifier.

Poll the response and drain conditions at one-second intervals and stop
when the primary is rescinded. Return -ENODEV from request/setup waits
and leave the drain loop on rescind. Disable the transmit path before
RNDIS teardown to stop new ordinary sends.

An aborted waiter can unlink a request while the receive path is still
using it. Take a reference under the request-list lock and release it
after processing the response, so cancellation does not free the
request too early.

Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
 drivers/net/hyperv/netvsc_drv.c   |  10 ++-
 drivers/net/hyperv/rndis_filter.c | 126 ++++++++++++++++++++++++++----
 2 files changed, 121 insertions(+), 15 deletions(-)

diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index 3db5703d1..7dffa684f 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -2683,8 +2683,16 @@ static void netvsc_remove(struct hv_device *dev)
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
index d4e0bc5b9..a99d4caa2 100644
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
@@ -115,6 +118,12 @@ static struct rndis_request *get_rndis_request(struct rndis_device *dev,
 	return request;
 }
 
+static void rndis_request_put_ref(struct rndis_request *req)
+{
+	if (refcount_dec_and_test(&req->refs))
+		kfree(req);
+}
+
 static void put_rndis_request(struct rndis_device *dev,
 			    struct rndis_request *req)
 {
@@ -124,7 +133,40 @@ static void put_rndis_request(struct rndis_device *dev,
 	list_del(&req->list_ent);
 	spin_unlock_irqrestore(&dev->request_lock, flags);
 
-	kfree(req);
+	rndis_request_put_ref(req);
+}
+
+/*
+ * Has the primary vmbus channel been rescinded, e.g. because the vNIC is
+ * being hot-removed?  Once it is, the host stops processing the ring buffer,
+ * so every unbounded wait on host activity in this file has to give up.
+ */
+static bool netvsc_channel_rescinded(struct net_device *ndev)
+{
+	struct net_device_context *ndev_ctx = netdev_priv(ndev);
+
+	return ndev_ctx->device_ctx->channel->rescind;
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
@@ -312,6 +354,8 @@ static void rndis_filter_receive_response(struct net_device *ndev,
 		 * field
 		 */
 		if (request->request_msg.msg.init_req.req_id == *req_id) {
+			/* Keep the request alive after dropping request_lock. */
+			refcount_inc(&request->refs);
 			found = true;
 			break;
 		}
@@ -352,6 +396,7 @@ static void rndis_filter_receive_response(struct net_device *ndev,
 		netvsc_dma_unmap(((struct net_device_context *)
 			netdev_priv(ndev))->device_ctx, &request->pkt);
 		complete(&request->wait_event);
+		rndis_request_put_ref(request);
 	} else {
 		netdev_err(ndev,
 			"no rndis request found for this response "
@@ -695,7 +740,9 @@ static int rndis_filter_query_device(struct rndis_device *dev,
 	if (ret != 0)
 		goto cleanup;
 
-	wait_for_completion(&request->wait_event);
+	ret = rndis_wait_for_response(dev, request);
+	if (ret != 0)
+		goto cleanup;
 
 	/* Copy the response back */
 	query_complete = &request->response_msg.msg.query_complete;
@@ -835,7 +882,9 @@ int rndis_filter_set_device_mac(struct netvsc_device *nvdev,
 	if (ret != 0)
 		goto cleanup;
 
-	wait_for_completion(&request->wait_event);
+	ret = rndis_wait_for_response(rdev, request);
+	if (ret != 0)
+		goto cleanup;
 
 	set_complete = &request->response_msg.msg.set_complete;
 	if (set_complete->status != RNDIS_STATUS_SUCCESS)
@@ -891,7 +940,10 @@ rndis_filter_set_offload_params(struct net_device *ndev,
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
@@ -958,7 +1010,10 @@ static int rndis_set_rss_param_msg(struct rndis_device *rdev,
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
@@ -1046,8 +1101,9 @@ static int rndis_filter_set_packet_filter(struct rndis_device *dev,
 
 	ret = rndis_filter_send_request(dev, request);
 	if (ret == 0) {
-		wait_for_completion(&request->wait_event);
-		dev->filter = new_filter;
+		ret = rndis_wait_for_response(dev, request);
+		if (ret == 0)
+			dev->filter = new_filter;
 	}
 
 	put_rndis_request(dev, request);
@@ -1111,7 +1167,11 @@ static int rndis_filter_init_device(struct rndis_device *dev,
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
@@ -1176,8 +1236,21 @@ static void rndis_filter_halt_device(struct netvsc_device *nvdev,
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
+	while (true) {
+		wait_event_timeout(nvdev->wait_drain,
+				   netvsc_device_idle(nvdev) ||
+				   netvsc_channel_rescinded(dev->ndev),
+				   HZ);
+		if (netvsc_device_idle(nvdev) ||
+		    netvsc_channel_rescinded(dev->ndev))
+			break;
+	}
 
 	if (request)
 		put_rndis_request(dev, request);
@@ -1306,7 +1379,18 @@ int rndis_set_subchannel(struct net_device *ndev,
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
@@ -1320,9 +1404,23 @@ int rndis_set_subchannel(struct net_device *ndev,
 	nvdev->num_chn = 1 +
 		init_packet->msg.v5_msg.subchn_comp.num_subchannels;
 
-	/* wait for all sub channels to open */
-	wait_event(nvdev->subchan_open,
-		   atomic_read(&nvdev->open_chn) == nvdev->num_chn);
+	/*
+	 * Wait for all sub channels to open.  If the device is rescinded while
+	 * they are being offered, netvsc_sc_open() is not called for the
+	 * remaining ones and open_chn never reaches num_chn.
+	 */
+	while (atomic_read(&nvdev->open_chn) != nvdev->num_chn &&
+	       !netvsc_channel_rescinded(ndev)) {
+		wait_event_timeout(nvdev->subchan_open,
+				   atomic_read(&nvdev->open_chn) == nvdev->num_chn ||
+				   netvsc_channel_rescinded(ndev),
+				   HZ);
+	}
+
+	if (netvsc_channel_rescinded(ndev)) {
+		netdev_err(ndev, "sub channel open aborted, channel rescinded\n");
+		return -ENODEV;
+	}
 
 	/* Read OPEN results after observing the completion count. */
 	smp_rmb();
-- 
2.34.1

