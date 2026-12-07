Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623527;
	b=HMznLKtyrUxe2UEHCHne9jHF22F3EM9clj6LifZdK3d6qjZOOhat595kAe8LHkQdZLm/
	 pOn3/xPhVkmMiCLrT3WR6uAkqFGMp1p6j2xTgIBFQTzoXYWM2sK0HZeiX6y3ekV6I+RWb
	 OoC6QiPXP7JL1n1Jg3K6YXKp2sOfwd3E/5MRzBwQxIG/ClQ/orIK4vTozrhk6udc/Zfzp
	 ZxegEh92Ecn7jo1R1MsyLN7Ka06IfTC5QbtSS7Rv2H6kSXKILNZehfZaAlZqa09oa3j7W
	 sbFQRzPDVMVexyaGPKaAWY1/qNd5BaRYPhQS7g2hW8Z5Mskio94/EPBADp5q4vmJyNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623527;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dc+zf1Pwv4zmP2vX6Ne0bOqQExo2s3FBcdur7X9TbBY=;
	b=j9fWGeZTFAUXIcT1Kjckrunvd9Xda7PSUnx+hVVtHIdOMg3qdol0F3OfBmR+Byj5q6Uz
	 oAQawFD8Ju+UZ8h12Lsq3RJFYW5KhzBjBk3E4frSIKaj49E7wA7aNc8nzr8LyvaMmQbh3
	 /prxkgv8I/uROzduIpVPgsFTo9MfaDjyWt9w8fS28k6p1prd5x4CI8wmQIJkJChshdcw9
	 5Z3la8sFuCOKfCRAeGLX4OD0r7jNrzxcvcca3h3EsidSiaJ6E+OmtleJphPnuddauYL9M
	 fc4m9KYggXcAm+RRbNftjDIrMVSypCDtipYC+vsbsoe0/gR0WrKW3pKD23DFpIE38qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=HluPhSKw;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A4EB606A339;
	Mon,  7 Dec 2026 06:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A4EB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=HluPhSKw
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id 7655D20B7194; Sun,  6 Dec 2026 22:05:18 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 7655D20B7194
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796623518;
	bh=Dc+zf1Pwv4zmP2vX6Ne0bOqQExo2s3FBcdur7X9TbBY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HluPhSKw3gwgHLJSEcwpT+Kz2IXKzIqKf6SydZOrUbBqFoKCbTXb8uu6KWOW271HE
	 EiwysdycNn05asJD56lg21Our+O6KpEw2s0u+Abg7Rcq1AlnpuQaDZ5nnDJdBHWqxb
	 gnwEhd5QE188NtLjcGQw6EJKahpd1VdlhTI2yD+4=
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
Subject: [PATCH 8/9] net: hv_netvsc: abort primary channel NVSP waits on rescind
Date: Sun,  6 Dec 2026 22:05:08 -0800
Message-ID: <20261207060510.511998-9-ernis@linux.microsoft.com>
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

NVSP negotiation, buffer setup and datapath switching wait indefinitely
for host responses. If the primary channel is rescinded, a response may
never arrive. A waiter holding RTNL then blocks device removal and other
network configuration.

Use a common helper to wait in one-second intervals and return -ENODEV
when an unanswered wait observes rescind. Keep waiting for completion
while the channel has not been rescinded.

On initialization failure, stop channel callbacks and disable/delete
primary NAPI before closing its rings. Close the channel only after a
successful OPEN, and export the callback-reset helper for modular builds.

Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
 drivers/hv/channel.c        |  1 +
 drivers/net/hyperv/netvsc.c | 45 ++++++++++++++++++++++++++++++-------
 2 files changed, 38 insertions(+), 8 deletions(-)

diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
index 76e65beb5..0d3622469 100644
--- a/drivers/hv/channel.c
+++ b/drivers/hv/channel.c
@@ -1101,6 +1101,7 @@ void vmbus_reset_channel_cb(struct vmbus_channel *channel)
 	/* Re-enable tasklet for use on re-open */
 	tasklet_enable(&channel->callback_event);
 }
+EXPORT_SYMBOL_GPL(vmbus_reset_channel_cb);
 
 static int vmbus_close_internal(struct vmbus_channel *channel)
 {
diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
index a8f119734..3855fbecd 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -31,6 +31,23 @@
 
 static struct workqueue_struct *netvsc_wq;
 
+static int netvsc_wait_for_nvsp_response(struct hv_device *device,
+					 struct netvsc_device *net_device)
+{
+	struct net_device *ndev = hv_get_drvdata(device);
+
+	while (!wait_for_completion_timeout(&net_device->channel_init_wait, HZ)) {
+		if (device->channel->rescind) {
+			netdev_err(ndev,
+				   "NVSP message 0x%x aborted, channel rescinded\n",
+				   net_device->channel_init_pkt.hdr.msg_type);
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
@@ -87,7 +104,10 @@ int netvsc_switch_datapath(struct net_device *ndev, bool vf)
 		}
 	}
 
-	wait_for_completion(&nv_dev->channel_init_wait);
+	ret = netvsc_wait_for_nvsp_response(dev, nv_dev);
+	if (ret)
+		return ret;
+
 	net_device_ctx->data_path_is_vf = vf;
 
 	return 0;
@@ -441,7 +461,9 @@ static int netvsc_init_buf(struct hv_device *device,
 		goto cleanup;
 	}
 
-	wait_for_completion(&net_device->channel_init_wait);
+	ret = netvsc_wait_for_nvsp_response(device, net_device);
+	if (ret)
+		goto cleanup;
 
 	/* Check the response */
 	resp = &init_packet->msg.v1_msg.send_recv_buf_complete;
@@ -547,7 +569,9 @@ static int netvsc_init_buf(struct hv_device *device,
 		goto cleanup;
 	}
 
-	wait_for_completion(&net_device->channel_init_wait);
+	ret = netvsc_wait_for_nvsp_response(device, net_device);
+	if (ret)
+		goto cleanup;
 
 	/* Check the response */
 	if (init_packet->msg.v1_msg.
@@ -621,7 +645,9 @@ static int negotiate_nvsp_ver(struct hv_device *device,
 	if (ret != 0)
 		return ret;
 
-	wait_for_completion(&net_device->channel_init_wait);
+	ret = netvsc_wait_for_nvsp_response(device, net_device);
+	if (ret)
+		return ret;
 
 	if (init_packet->msg.init_msg.init_complete.status !=
 	    NVSP_STAT_SUCCESS)
@@ -1796,6 +1822,7 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 	struct netvsc_device *net_device;
 	struct net_device *ndev = hv_get_drvdata(device);
 	struct net_device_context *net_device_ctx = netdev_priv(ndev);
+	bool channel_open = false;
 
 	net_device = alloc_net_device();
 	if (!net_device)
@@ -1865,6 +1892,8 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 		goto cleanup;
 	}
 
+	channel_open = true;
+
 	/* Channel is opened */
 	netdev_dbg(ndev, "hv_netvsc channel opened successfully\n");
 
@@ -1886,14 +1915,14 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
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
-- 
2.34.1

