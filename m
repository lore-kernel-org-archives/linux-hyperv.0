Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944364;
	b=HPNabNfA/cITJF8zMpEnDO4Oz7v/PMr5yP8KprPyX8DU+SdXGbeJqzot6BdKIZwmRcvN
	 EaEuXV1smW1PukGJmQw+fxVNOWTbLiVCagHpnpcA4Wqfp42LZv5t7pV63Wwo0I1BY/rBT
	 aIJMqgFaKTwSC12tgBuDOOC6oluFCiql1yZ/ImcgiFSU/g8kEEfasQS6ce31ZJPxWuWJ0
	 T8jb9oybQWn7bLTLwuOoxkFhnYjU0YQSUDntUV9H5FF1KEB5Xgl16C1U6fXQRPuRg1uCP
	 DLqtOcU4OZPcLImJw9DpOEUZ1ODtL1l+iAX8X7gm1PciQcgbOIMwC5+YsqsqSGAUiBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944364;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u2iS9tYsMaIFPIl5+ij6hzQ/sUqyaNUnEkQ8KmSUBHQ=;
	b=tdmWn1Q+rEfkYhMT5J4zO7rIAhOUKV/5ZS7Jb393L2CpSg6nzX/4f3YgYDTk76cTrEZi
	 hzxJNoWPY+IOqoZ20OAWg2tb800Fzk2tSTnuQmYXMrRtuny5B8Vns2Jz7VV+QokYRYL6c
	 qewqJE539ifMMiY+HSytvsYa4XAaxIgAMEol29TPO4A8NT7Wy4brsdvR9lI83vUqBjHLG
	 L74dUZ22uqD3Oj+jhJkkmPOYKniHQ76nTrPoXblGrUKrVP4QG/TU1UYxoOVyY8rc38E+a
	 8MiKS+EJ8MiSdXy594q7QgJ6FTxKthdNI++gK2zc6jW75zjGZ2/pTD3DV3EObEvPvxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=jehOPtTj;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30476606A68A;
	Tue, 22 Dec 2026 12:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30476606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=jehOPtTj
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id AA24220B7168; Tue, 22 Dec 2026 04:59:23 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com AA24220B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797944363;
	bh=u2iS9tYsMaIFPIl5+ij6hzQ/sUqyaNUnEkQ8KmSUBHQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jehOPtTjkvEswwWe52du5hpN/zZCOpYO2sgK1maP9BQLVahEDmgkFNR8i3T1gj/+/
	 CmUs0Q+ZJ6esMQfpvwbN66z7ULEFo+RlJVhfPHPI3Z1y0oI9Qje9vthfpXHtldPGXe
	 a4goeqsuCCqBWg7Cv2GJqMcuPSNePfKeaNhrbwqo=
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
Subject: [PATCH v2 2/9] Drivers: hv: vmbus: don't free a channel that the rescind handler owns
Date: Tue, 22 Dec 2026 04:58:53 -0800
Message-ID: <20261222125904.95118-3-ernis@linux.microsoft.com>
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

If channel setup fails, vmbus_add_channel_work() can free the channel
even after the rescind handler has claimed it. The rescind handler can
then access freed memory or try to free the channel again.

Fix this by checking rescind_ref under channel_mutex. Leave claimed
channels to the rescind handler, including primary channels whose
device registration failed. Otherwise, unmap the relid before dropping
channel_mutex so a later rescind cannot find the channel. Use
release/acquire ordering on probe_done so the rescind handler sees
device_obj cleared on failure.

Fixes: 37c2578c0c40 ("Drivers: hv: vmbus: Offload the handling of channels to two workqueues")
Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
Changes in v2:
- Fold in Julius Bairaktaris's fix to honor rescind ownership for failed
  primary channels as well as subchannels.
- Unmap the RELID if setup retains cleanup ownership, and use
  release/acquire ordering on probe_done so rescind sees device_obj
  cleared on failure.
---
 drivers/hv/channel_mgmt.c | 51 +++++++++++++++++++++++++++------------
 1 file changed, 36 insertions(+), 15 deletions(-)

diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
index 3a0b2a34c..832db6d91 100644
--- a/drivers/hv/channel_mgmt.c
+++ b/drivers/hv/channel_mgmt.c
@@ -513,6 +513,7 @@ static void vmbus_add_channel_work(struct work_struct *work)
 		container_of(work, struct vmbus_channel, add_channel_work);
 	struct vmbus_channel *primary_channel = newchannel->primary_channel;
 	struct hv_device *device_obj;
+	bool rescinded;
 	int ret;
 
 	/*
@@ -532,7 +533,8 @@ static void vmbus_add_channel_work(struct work_struct *work)
 		if (primary_channel->sc_creation_callback != NULL)
 			primary_channel->sc_creation_callback(newchannel);
 
-		newchannel->probe_done = true;
+		/* Pair with smp_load_acquire() in vmbus_onoffer_rescind(). */
+		smp_store_release(&newchannel->probe_done, true);
 		return;
 	}
 
@@ -563,7 +565,8 @@ static void vmbus_add_channel_work(struct work_struct *work)
 		goto err_deq_chan;
 	}
 
-	newchannel->probe_done = true;
+	/* Pair with smp_load_acquire() in vmbus_onoffer_rescind(). */
+	smp_store_release(&newchannel->probe_done, true);
 	return;
 
 err_deq_chan:
@@ -571,24 +574,30 @@ static void vmbus_add_channel_work(struct work_struct *work)
 
 	/*
 	 * Detach the channel from a device that failed to register, so that
-	 * vmbus_device_release() does not remove the channel through it.
+	 * neither vmbus_device_release() nor vmbus_onoffer_rescind() removes
+	 * the channel through it.
 	 */
 	device_obj = newchannel->device_obj;
 	newchannel->device_obj = NULL;
 
 	/*
-	 * We need to set the flag, otherwise
-	 * vmbus_onoffer_rescind() can be blocked.
+	 * A vmbus_onoffer_rescind() that has claimed the channel removes it
+	 * once probe_done is set. Without a claim, unmapping the relid here
+	 * makes a later rescind find no channel.
 	 */
-	newchannel->probe_done = true;
-
-	if (primary_channel == NULL)
-		list_del(&newchannel->listentry);
-	else
-		list_del(&newchannel->sc_list);
+	rescinded = newchannel->rescind_ref;
+	if (!rescinded) {
+		if (!primary_channel)
+			list_del(&newchannel->listentry);
+		else
+			list_del(&newchannel->sc_list);
+
+		/* vmbus_process_offer() has mapped the channel. */
+		vmbus_channel_unmap_relid(newchannel);
+	}
 
-	/* vmbus_process_offer() has mapped the channel. */
-	vmbus_channel_unmap_relid(newchannel);
+	/* Pair with smp_load_acquire() in vmbus_onoffer_rescind(). */
+	smp_store_release(&newchannel->probe_done, true);
 
 	mutex_unlock(&vmbus_connection.channel_mutex);
 
@@ -596,6 +605,9 @@ static void vmbus_add_channel_work(struct work_struct *work)
 	if (device_obj)
 		put_device(&device_obj->device);
 
+	if (rescinded)
+		return;
+
 	vmbus_release_relid(newchannel->offermsg.child_relid);
 
 	free_channel(newchannel);
@@ -1250,7 +1262,8 @@ static void vmbus_onoffer_rescind(struct vmbus_channel_message_header *hdr)
 	 * Now wait for offer handling to complete.
 	 */
 	vmbus_rescind_cleanup(channel);
-	while (READ_ONCE(channel->probe_done) == false) {
+	/* Pair with smp_store_release() in vmbus_add_channel_work(). */
+	while (!smp_load_acquire(&channel->probe_done)) {
 		/*
 		 * We wait here until any channel offer is currently
 		 * being processed.
@@ -1280,7 +1293,15 @@ static void vmbus_onoffer_rescind(struct vmbus_channel_message_header *hdr)
 			vmbus_device_unregister(channel->device_obj);
 			put_device(dev);
 		}
-	} else if (channel->primary_channel != NULL) {
+	} else if (!channel->primary_channel) {
+		/*
+		 * vmbus_add_channel_work() could not set up the device and
+		 * left the channel to us.
+		 */
+		mutex_lock(&vmbus_connection.channel_mutex);
+		hv_process_channel_removal(channel);
+		mutex_unlock(&vmbus_connection.channel_mutex);
+	} else {
 		/*
 		 * Sub-channel is being rescinded. Following is the channel
 		 * close sequence when initiated from the driveri (refer to
-- 
2.34.1

