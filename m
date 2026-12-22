Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944366;
	b=iF/xG4jja/5pEbd+3Ubq8cYeIvl68phK+pWrlvD2z4OFLTwfMs9NonFaw85mZ2lI+X0s
	 yP+yt5C8/+2Pa4H7Xy5YYMZ3kL9S3jQkNGynvrncE4bLR1QlxEtWW65T0HHfVVW5ciXEo
	 p6lsHza24h/5H5cF8awqLRA1wKwgVG4DHeKUyMBpDhsRTA8Fk9baARAydd89pXnYsfKuS
	 xBU5LMv/DL1C2QugALVfYiWikS8Lo1Np5O+TXqqWQ5unlZ9uJp67Ae09RUQK0RUBuT97O
	 Z+X4unWtG7VrbQuJKvDki6MFSLIjgWJEmz+Ofv+cbpTqtUwqCwgmdO42wQ+0dbov3WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944366;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0jwSqQhSOH+vFoAqFk16tbwCPPvbwN59wPqkNpeA8lE=;
	b=gaqSwnE7rPwU4HQJGkx+DXhaHjEPCaFamNCGDXkC84SgiqAERjEHt5MVY6I2Opn9uhI6
	 l6ZKvYGHsPKtfGv07DnoZWNXz+5yCJJs//agSmmmM3eyIvGDGhzPAoCPpbynYQqaPqxol
	 blb3R91Vg/k91OGvAu377nkOLVeVCWlRKJwvcXlULya7qX2F6jkONMUgw4a5ShfK9ioSV
	 6BasRvc9fWC0KhV5aYc6N4mI0zhhmMpXQNmBuvxO0k06drB60fpuUSpFda/lFaavkXfPa
	 ADuV9LHmMY5XBpIf66C5IKi3EItz0mo367xrRwiLyJPptmnV7EBhQnbVaTP7NK1fJAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=dH6WyKOo;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6C39606A683;
	Tue, 22 Dec 2026 12:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6C39606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=dH6WyKOo
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id 3C2B720B7170; Tue, 22 Dec 2026 04:59:25 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 3C2B720B7170
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797944365;
	bh=0jwSqQhSOH+vFoAqFk16tbwCPPvbwN59wPqkNpeA8lE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dH6WyKOo92BpCL4FYZXj/6rcYHGClVV3lTeO9OiEjrOMFR+1ROsl02iPQ0V5hCPLO
	 beCOXCNHTE0Fj8ZpXLYQN1UfcMxIW3l149P2B1DgSSmGm4DLIJYUjaJO8RHxIKoQUY
	 dMmD0zTyP6xIBX9krtmMenXqgYMioeaM/VDYJRGY=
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
Subject: [PATCH v2 4/9] Drivers: hv: vmbus: allow rescind messages to be handled concurrently
Date: Tue, 22 Dec 2026 04:58:55 -0800
Message-ID: <20261222125904.95118-5-ernis@linux.microsoft.com>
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

A rescind worker can block on RTNL while another NIC's probe waits for
an OPEN response. If the rescind needed by that probe is queued behind
the blocked worker on the same CPU, neither can make progress.

Use an unbound rescind workqueue with the default concurrency limit.
Do not set WQ_MEM_RECLAIM because device removal flushes driver
workqueues that are not reclaim-safe.

Keep the primary channel alive until its subchannels are released, and
serialize subchannel setup against device unregister with sc_lock. Set
CHANNEL_CLOSING_STATE and drop channel_mutex during GPADL teardown so
rescind can wake the waiters.

Fixes: 52be93558a9b ("Drivers: hv: vm_bus: Handle vmbus rescind calls after vmbus is suspended")
Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
Changes in v2:
- Hold a reference to the primary channel until each subchannel is
  released.
- Use sc_lock to serialize subchannel setup against device unregister
  and callback updates.
- Drop channel_mutex during GPADL teardown and use CHANNEL_CLOSING_STATE
  to prevent concurrent close or reopen.
- Add a Fixes tag.
---
 drivers/hv/channel.c      | 26 ++++++++++++++++++++------
 drivers/hv/channel_mgmt.c | 30 +++++++++++++++++++++---------
 drivers/hv/connection.c   |  7 ++++++-
 drivers/hv/vmbus_drv.c    | 15 +++++++++++++--
 include/linux/hyperv.h    |  4 ++++
 5 files changed, 64 insertions(+), 18 deletions(-)

diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
index 1aef63329..d7c7aef03 100644
--- a/drivers/hv/channel.c
+++ b/drivers/hv/channel.c
@@ -945,7 +945,9 @@ static int __vmbus_open(struct vmbus_channel *newchannel,
 		goto error_free_info;
 	}
 
+	mutex_lock(&vmbus_connection.channel_mutex);
 	newchannel->state = CHANNEL_OPENED_STATE;
+	mutex_unlock(&vmbus_connection.channel_mutex);
 	kfree(open_info);
 	return 0;
 
@@ -1096,7 +1098,7 @@ void vmbus_reset_channel_cb(struct vmbus_channel *channel)
 	channel->onchannel_callback = NULL;
 	spin_unlock_irqrestore(&channel->sched_lock, flags);
 
-	channel->sc_creation_callback = NULL;
+	WRITE_ONCE(channel->sc_creation_callback, NULL);
 
 	/* Re-enable tasklet for use on re-open */
 	tasklet_enable(&channel->callback_event);
@@ -1109,6 +1111,8 @@ static int vmbus_close_internal(struct vmbus_channel *channel)
 
 	vmbus_reset_channel_cb(channel);
 
+	lockdep_assert_held(&vmbus_connection.channel_mutex);
+
 	/*
 	 * In case a device driver's probe() fails (e.g.,
 	 * util_probe() -> vmbus_open() returns -ENOMEM) and the device is
@@ -1119,7 +1123,7 @@ static int vmbus_close_internal(struct vmbus_channel *channel)
 	if (channel->state != CHANNEL_OPENED_STATE)
 		return -EINVAL;
 
-	channel->state = CHANNEL_OPEN_STATE;
+	channel->state = CHANNEL_CLOSING_STATE;
 
 	/* Send a closing message */
 
@@ -1143,7 +1147,11 @@ static int vmbus_close_internal(struct vmbus_channel *channel)
 
 	/* Tear down the gpadl for the channel's ring buffer */
 	else if (channel->ringbuffer_gpadlhandle.gpadl_handle) {
-		ret = vmbus_teardown_gpadl(channel, &channel->ringbuffer_gpadlhandle);
+		/* Drop channel_mutex so rescind can wake GPADL teardown. */
+		mutex_unlock(&vmbus_connection.channel_mutex);
+		ret = vmbus_teardown_gpadl(channel,
+					   &channel->ringbuffer_gpadlhandle);
+		mutex_lock(&vmbus_connection.channel_mutex);
 		if (ret) {
 			pr_err("Close failed: teardown gpadl return %d\n", ret);
 			/*
@@ -1156,6 +1164,8 @@ static int vmbus_close_internal(struct vmbus_channel *channel)
 	if (!ret)
 		vmbus_free_requestor(&channel->requestor);
 
+	channel->state = CHANNEL_OPEN_STATE;
+
 	return ret;
 }
 
@@ -1220,9 +1230,13 @@ int vmbus_disconnect_ring(struct vmbus_channel *channel)
 			}
 
 			/* OPEN may have finished after the first pass. */
-			if (cur_channel->state == CHANNEL_OPENED_STATE &&
-			    vmbus_close_internal(cur_channel) == 0)
-				vmbus_free_ring(cur_channel);
+			if (cur_channel->state == CHANNEL_OPENED_STATE) {
+				if (vmbus_close_internal(cur_channel) == 0)
+					vmbus_free_ring(cur_channel);
+				hv_process_channel_removal(cur_channel);
+				mutex_unlock(&vmbus_connection.channel_mutex);
+				goto retry;
+			}
 			hv_process_channel_removal(cur_channel);
 		} else if (cur_channel->setup_failed) {
 			hv_process_channel_removal(cur_channel);
diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
index 7968f3c3d..b91117b1b 100644
--- a/drivers/hv/channel_mgmt.c
+++ b/drivers/hv/channel_mgmt.c
@@ -181,10 +181,8 @@ static void vmbus_rescind_cleanup(struct vmbus_channel *channel)
 	list_for_each_entry(msginfo, &vmbus_connection.chn_msg_list,
 				msglistentry) {
 
-		if (msginfo->waiting_channel == channel) {
+		if (msginfo->waiting_channel == channel)
 			complete(&msginfo->waitevent);
-			break;
-		}
 	}
 	spin_unlock_irqrestore(&vmbus_connection.channelmsg_lock, flags);
 }
@@ -360,6 +358,7 @@ static struct vmbus_channel *alloc_channel(void)
 
 	spin_lock_init(&channel->sched_lock);
 	init_completion(&channel->rescind_event);
+	init_rwsem(&channel->sc_lock);
 
 	INIT_LIST_HEAD(&channel->sc_list);
 
@@ -538,13 +537,22 @@ static void vmbus_add_channel_work(struct work_struct *work)
 
 	if (primary_channel != NULL) {
 		/* newchannel is a sub-channel. */
-		struct hv_device *dev = primary_channel->device_obj;
-
-		if (vmbus_add_channel_kobj(dev, newchannel))
+		void (*sc_cr_cb)(struct vmbus_channel *new_sc);
+		struct hv_device *dev;
+
+		down_read(&primary_channel->sc_lock);
+		dev = primary_channel->device_obj;
+		if (primary_channel->sc_creation_stopped || !dev ||
+		    !dev->channels_kset ||
+		    vmbus_add_channel_kobj(dev, newchannel)) {
+			up_read(&primary_channel->sc_lock);
 			goto err_deq_chan;
+		}
 
-		if (primary_channel->sc_creation_callback != NULL)
-			primary_channel->sc_creation_callback(newchannel);
+		sc_cr_cb = READ_ONCE(primary_channel->sc_creation_callback);
+		if (sc_cr_cb)
+			sc_cr_cb(newchannel);
+		up_read(&primary_channel->sc_lock);
 
 		/* Pair with smp_load_acquire() in vmbus_onoffer_rescind(). */
 		smp_store_release(&newchannel->probe_done, true);
@@ -676,6 +684,8 @@ static void vmbus_process_offer(struct vmbus_channel *newchannel)
 			       &newchannel->offermsg.offer.if_instance)) {
 			fnew = false;
 			newchannel->primary_channel = channel;
+			/* The child can outlive removal of the primary. */
+			kobject_get(&channel->kobj);
 			break;
 		}
 	}
@@ -1727,7 +1737,9 @@ int vmbus_request_offers(void)
 void vmbus_set_sc_create_callback(struct vmbus_channel *primary_channel,
 				void (*sc_cr_cb)(struct vmbus_channel *new_sc))
 {
-	primary_channel->sc_creation_callback = sc_cr_cb;
+	down_write(&primary_channel->sc_lock);
+	WRITE_ONCE(primary_channel->sc_creation_callback, sc_cr_cb);
+	up_write(&primary_channel->sc_lock);
 }
 EXPORT_SYMBOL_GPL(vmbus_set_sc_create_callback);
 
diff --git a/drivers/hv/connection.c b/drivers/hv/connection.c
index 818667ef9..565ba265e 100644
--- a/drivers/hv/connection.c
+++ b/drivers/hv/connection.c
@@ -199,8 +199,13 @@ int vmbus_connect(void)
 		goto cleanup;
 	}
 
+	/*
+	 * Run rescinds on an unbound workqueue with WQ_DFL_ACTIVE rather than
+	 * create_workqueue() (one work item per CPU) so independent devices
+	 * cannot block each other.
+	 */
 	vmbus_connection.rescind_work_queue =
-		create_workqueue("hv_vmbus_rescind");
+		alloc_workqueue("hv_vmbus_rescind", WQ_UNBOUND, 0);
 	if (!vmbus_connection.rescind_work_queue) {
 		ret = -ENOMEM;
 		goto cleanup;
diff --git a/drivers/hv/vmbus_drv.c b/drivers/hv/vmbus_drv.c
index 87cc9940d..8862381ae 100644
--- a/drivers/hv/vmbus_drv.c
+++ b/drivers/hv/vmbus_drv.c
@@ -1615,6 +1615,9 @@ static void vmbus_chan_release(struct kobject *kobj)
 	struct vmbus_channel *channel
 		= container_of(kobj, struct vmbus_channel, kobj);
 
+	if (channel->primary_channel)
+		kobject_put(&channel->primary_channel->kobj);
+
 	kfree_rcu(channel, rcu);
 }
 
@@ -2217,9 +2220,11 @@ int vmbus_device_register(struct hv_device *child_device_obj)
 	return 0;
 
 err_kset_unregister:
-	kset_unregister(child_device_obj->channels_kset);
-
 err_dev_unregister:
+	down_write(&child_device_obj->channel->sc_lock);
+	child_device_obj->channel->sc_creation_stopped = true;
+	up_write(&child_device_obj->channel->sc_lock);
+	kset_unregister(child_device_obj->channels_kset);
 	device_del(&child_device_obj->device);
 	return ret;
 }
@@ -2230,9 +2235,15 @@ int vmbus_device_register(struct hv_device *child_device_obj)
  */
 void vmbus_device_unregister(struct hv_device *device_obj)
 {
+	struct vmbus_channel *channel = device_obj->channel;
+
 	pr_debug("child device %s unregistered\n",
 		dev_name(&device_obj->device));
 
+	down_write(&channel->sc_lock);
+	channel->sc_creation_stopped = true;
+	up_write(&channel->sc_lock);
+
 	kset_unregister(device_obj->channels_kset);
 
 	/*
diff --git a/include/linux/hyperv.h b/include/linux/hyperv.h
index a8ca11f53..dd369b559 100644
--- a/include/linux/hyperv.h
+++ b/include/linux/hyperv.h
@@ -24,6 +24,7 @@
 #include <linux/device-id/hv_vmbus.h>
 #include <linux/interrupt.h>
 #include <linux/reciprocal_div.h>
+#include <linux/rwsem.h>
 #include <hyperv/hvhdk.h>
 
 #define MAX_PAGE_BUFFER_COUNT				32
@@ -723,6 +724,7 @@ enum vmbus_channel_state {
 	CHANNEL_OPENING_STATE,
 	CHANNEL_OPEN_STATE,
 	CHANNEL_OPENED_STATE,
+	CHANNEL_CLOSING_STATE,
 };
 
 /*
@@ -948,6 +950,8 @@ struct vmbus_channel {
 	 * All Sub-channels of a primary channel are linked here.
 	 */
 	struct list_head sc_list;
+	struct rw_semaphore sc_lock;
+	bool sc_creation_stopped;
 	/*
 	 * The primary channel this sub-channel belongs to.
 	 * This will be NULL for the primary channel.
-- 
2.34.1

