Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944369;
	b=kJMUgE1Xv7ThDWqjHKSe5pj7NSnC5SSx4m7Swdb46IrfF5t1ftQEa4osHcEmD4zi/gEU
	 AffPouVYt48sVhkES5nyNakWiHWzGyp7CjA7vc+Wq6m/EaSW25VCbFXSe7NpC7KcZXXMQ
	 GMn1Zn0XhvI2MZVLBCSjGT9bR7L323bWejjvSdEPZ2vJSfGClKN2SIMtx5mEQJlJXymfj
	 k9OYEAsj8Ny6kglvco9MVTmrY0Tia3JUgZhK/fdWJ7S3RdnNqYAN7g5YYf/fA0sjJMfbA
	 ciD+n6hV/IGvNbsX60HinjzmExyeH5tdZCfrys8qslkEuIfvgZyucssCC0Pf/XXVe0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944369;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FrCertSm7W4ogujoOmHZreDb8bWixU67h1L9/FD7Zhs=;
	b=CdJli4/HDObaimvoLbRB1Mfzle+wqod5VOQ00J3q8P4LnjMeqj6aYdGpTZ9oB42p2bOO
	 nquHMEhLFmfVAPPWdgJUIRI0ZrMbjPm92AmTE3sK1yfW8cNjtBmCNv6W5FdqGSS7Ipv5g
	 /KlGM1TTlEtk21gIvIL5dypleN68EKQ8ETXFNZ9g5AxvbdqxlNgujdquruwmUBmmmrZEQ
	 Gbw7rc7tS8+KvymjXRWfKzky/JmQVVv3FfTNd5SZyWfVing+XWBdPH/THk/ARJmDiMtIu
	 EjXK/QSEugp5O86Nf2odAS4vnhoY8++oN7lePfY+adzi92GN/HR3IENfVLiboHLEhZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=U7zCtIDy;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60488606A685;
	Tue, 22 Dec 2026 12:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60488606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=U7zCtIDy
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id 0441D20B7169; Tue, 22 Dec 2026 04:59:29 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 0441D20B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797944369;
	bh=FrCertSm7W4ogujoOmHZreDb8bWixU67h1L9/FD7Zhs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=U7zCtIDyJTgXlWBJhIRf57x3KWiWZAXK9Jbfrr5MD2FPx6Gf25Ige+wVgVB5gES2g
	 fLQgY2R8CpIjR2PooTpShPatZ+l8RykEMGcRIoaBaFWarmBqNlAzqyAK5R+qxMwXgl
	 3j6AnTXTcdghk3ERjm5bsUlHzZtEhTTHoSQEajXk=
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
Subject: [PATCH v2 8/9] net: hv_netvsc: abort primary channel NVSP waits on rescind
Date: Tue, 22 Dec 2026 04:58:59 -0800
Message-ID: <20261222125904.95118-9-ernis@linux.microsoft.com>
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

NVSP negotiation, buffer setup and datapath switching can wait forever
if the primary channel is rescinded before the host responds. A waiter
holding RTNL can block device removal.

Check for rescind at one-second intervals while waiting for a response.
Return -ENODEV on rescind and pass it back from version negotiation.
Log the message type without reading the shared packet on abort, and
check for rescind before reusing the packet.

On initialization failure, stop callbacks and disable and delete
primary NAPI before closing a channel that opened successfully.
Export the callback reset helper for modular builds.

Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
Changes in v2:
- Stop NVSP version negotiation on -ENODEV and pass the error back.
- Pass the message type by value for abort logging.
- Check for rescind before reusing the shared NVSP packet for datapath
  switching or subchannel setup.
---
 drivers/hv/channel.c              |  1 +
 drivers/net/hyperv/netvsc.c       | 63 +++++++++++++++++++++++++------
 drivers/net/hyperv/rndis_filter.c |  3 ++
 3 files changed, 56 insertions(+), 11 deletions(-)

diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
index d7c7aef03..484064014 100644
--- a/drivers/hv/channel.c
+++ b/drivers/hv/channel.c
@@ -1103,6 +1103,7 @@ void vmbus_reset_channel_cb(struct vmbus_channel *channel)
 	/* Re-enable tasklet for use on re-open */
 	tasklet_enable(&channel->callback_event);
 }
+EXPORT_SYMBOL_GPL(vmbus_reset_channel_cb);
 
 static int vmbus_close_internal(struct vmbus_channel *channel)
 {
diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
index d1534a16c..d4f645132 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -31,6 +31,24 @@
 
 static struct workqueue_struct *netvsc_wq;
 
+static int netvsc_wait_for_nvsp_response(struct hv_device *device,
+					 struct netvsc_device *net_device,
+					 u32 msg_type)
+{
+	struct net_device *ndev = hv_get_drvdata(device);
+
+	while (!wait_for_completion_timeout(&net_device->channel_init_wait, HZ)) {
+		if (READ_ONCE(device->channel->rescind)) {
+			netdev_err(ndev,
+				   "NVSP message 0x%x aborted, channel rescinded\n",
+				   msg_type);
+			return -ENODEV;
+		}
+	}
+
+	return 0;
+}
+
 /*
  * Switch the data path from the synthetic interface to the VF
  * interface.
@@ -47,6 +65,9 @@ int netvsc_switch_datapath(struct net_device *ndev, bool vf)
 	if (!vf)
 		net_device_ctx->data_path_is_vf = vf;
 
+	if (READ_ONCE(dev->channel->rescind))
+		return -ENODEV;
+
 	memset(init_pkt, 0, sizeof(struct nvsp_message));
 	init_pkt->hdr.msg_type = NVSP_MSG4_TYPE_SWITCH_DATA_PATH;
 	if (vf)
@@ -87,7 +108,11 @@ int netvsc_switch_datapath(struct net_device *ndev, bool vf)
 		}
 	}
 
-	wait_for_completion(&nv_dev->channel_init_wait);
+	ret = netvsc_wait_for_nvsp_response(dev, nv_dev,
+					    NVSP_MSG4_TYPE_SWITCH_DATA_PATH);
+	if (ret)
+		return ret;
+
 	net_device_ctx->data_path_is_vf = vf;
 
 	return 0;
@@ -443,7 +468,10 @@ static int netvsc_init_buf(struct hv_device *device,
 		goto cleanup;
 	}
 
-	wait_for_completion(&net_device->channel_init_wait);
+	ret = netvsc_wait_for_nvsp_response(device, net_device,
+					    NVSP_MSG1_TYPE_SEND_RECV_BUF);
+	if (ret)
+		goto cleanup;
 
 	/* Check the response */
 	resp = &init_packet->msg.v1_msg.send_recv_buf_complete;
@@ -549,7 +577,10 @@ static int netvsc_init_buf(struct hv_device *device,
 		goto cleanup;
 	}
 
-	wait_for_completion(&net_device->channel_init_wait);
+	ret = netvsc_wait_for_nvsp_response(device, net_device,
+					    NVSP_MSG1_TYPE_SEND_SEND_BUF);
+	if (ret)
+		goto cleanup;
 
 	/* Check the response */
 	if (init_packet->msg.v1_msg.
@@ -623,7 +654,10 @@ static int negotiate_nvsp_ver(struct hv_device *device,
 	if (ret != 0)
 		return ret;
 
-	wait_for_completion(&net_device->channel_init_wait);
+	ret = netvsc_wait_for_nvsp_response(device, net_device,
+					    NVSP_MSG_TYPE_INIT);
+	if (ret)
+		return ret;
 
 	if (init_packet->msg.init_msg.init_complete.status !=
 	    NVSP_STAT_SUCCESS)
@@ -674,12 +708,16 @@ static int netvsc_connect_vsp(struct hv_device *device,
 	init_packet = &net_device->channel_init_pkt;
 
 	/* Negotiate the latest NVSP protocol supported */
-	for (i = ARRAY_SIZE(ver_list) - 1; i >= 0; i--)
-		if (negotiate_nvsp_ver(device, net_device, init_packet,
-				       ver_list[i])  == 0) {
+	for (i = ARRAY_SIZE(ver_list) - 1; i >= 0; i--) {
+		ret = negotiate_nvsp_ver(device, net_device, init_packet,
+					 ver_list[i]);
+		if (ret == -ENODEV)
+			goto cleanup;
+		if (!ret) {
 			net_device->nvsp_version = ver_list[i];
 			break;
 		}
+	}
 
 	if (i < 0) {
 		ret = -EPROTO;
@@ -1799,6 +1837,7 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 	struct netvsc_device *net_device;
 	struct net_device *ndev = hv_get_drvdata(device);
 	struct net_device_context *net_device_ctx = netdev_priv(ndev);
+	bool channel_open = false;
 
 	net_device = alloc_net_device();
 	if (!net_device)
@@ -1868,6 +1907,8 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 		goto cleanup;
 	}
 
+	channel_open = true;
+
 	/* Channel is opened */
 	netdev_dbg(ndev, "hv_netvsc channel opened successfully\n");
 
@@ -1889,14 +1930,14 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 close:
 	RCU_INIT_POINTER(net_device_ctx->nvdev, NULL);
 
-	/* Now, we can close the channel safely */
-	vmbus_close(device->channel);
-
 cleanup:
+	vmbus_reset_channel_cb(device->channel);
+	netvsc_napi_disable(&net_device->chan_table[0]);
 	netif_queue_set_napi(ndev, 0, NETDEV_QUEUE_TYPE_TX, NULL);
 	netif_queue_set_napi(ndev, 0, NETDEV_QUEUE_TYPE_RX, NULL);
-	netvsc_napi_disable(&net_device->chan_table[0]);
 	netif_napi_del(&net_device->chan_table[0].napi);
+	if (channel_open)
+		vmbus_close(device->channel);
 
 cleanup2:
 	/*
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index ecd33ccc5..64123b8ec 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1289,6 +1289,9 @@ int rndis_set_subchannel(struct net_device *ndev,
 
 	ASSERT_RTNL();
 
+	if (READ_ONCE(hv_dev->channel->rescind))
+		return -ENODEV;
+
 	memset(init_packet, 0, sizeof(struct nvsp_message));
 	init_packet->hdr.msg_type = NVSP_MSG5_TYPE_SUBCHANNEL;
 	init_packet->msg.v5_msg.subchn_req.op = NVSP_SUBCHANNEL_ALLOCATE;
-- 
2.34.1

