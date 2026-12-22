Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944363;
	b=FGn1cZmfQCfFF6j+nIR8hUfB4tylt9kl57l3Gnx+7SUKW0gvFncSNw2TUem7chhsznUi
	 CCLnDTYwspzPUZr5+jDYZ0E7lDcCLE6lYmSXT50zXOd+uSWAYVJcgJR8o+xdA0WeoudXP
	 e8GzRWjoKZyyCu3xFTmuvpy/sY/6nzZrRLqDuwthcUm2uKxpPqopGrBYu2DWpQDaCqYHm
	 7pE+fDD6Sq7ozOB05kUbuPoYWgBaUUF8hnH4nTpqLBpjgw0D2QdmTmaTyR/MPNJCEHZRI
	 arAxZxw3uwTX5fJtcXI1rW6O7PkE+rfNpsrWviwAqpTesbMJmLBV2VoceSagSRJDLpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944363;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lnD0VUPRQUBpz2962lEPJRuctnbYkMSRhRDDsS2Y5dQ=;
	b=vDVrmnjdy2E+FYMz6xgd4xHcbFvpCq0W7AWmXBxbtcaCFeyM93+JeQ3K0Qp3Itjf6qE+
	 f37h00r8R72GMx6OfGJ7ptRAFm7QqTHk28dIXejBxFy+N4hfXTwDE/HTqozTAMk8pyk4e
	 Nts40ppXLgFcIljkIDpXh219DWhKyp9SAA6+lgmz/VDkSgzxzcN0K34UtjLIBZD2gVwfn
	 baRSd2aIIMQ6VrfOwoE1zbRHVPlbIMArdYtBBUZxYS8EgJ4wB1CafBYMrm0e6eCNMbFQC
	 Y9GWXFwS3fUJvIfHUFgvsIdUQIRNJnx7g33+/WYSYSJtmRdgXlk1fE5Fj+p+eXX79mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=f4jv44OE;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 791C4606A33E;
	Tue, 22 Dec 2026 12:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 791C4606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=f4jv44OE
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id DB08220B7167; Tue, 22 Dec 2026 04:59:22 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com DB08220B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797944362;
	bh=lnD0VUPRQUBpz2962lEPJRuctnbYkMSRhRDDsS2Y5dQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=f4jv44OE3HFq3dJtbJC9lkuI5g5jAhoKqlnwdUpZhRJ/4qCBrsyMtZwzDi3q7G4P6
	 YWUnaIJfZs7ljgdLianVjrqrKhOYI3mbhq5GRrc//W8CjWyVkjYb+b0l2THOk5wkAH
	 SJLV4jFPQoHfIrCY3GbPEes9dHAhoaThbr5bCosQ=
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
Subject: [PATCH v2 1/9] Drivers: hv: vmbus: fix double kobject_put() on the channel setup error path
Date: Tue, 22 Dec 2026 04:58:52 -0800
Message-ID: <20261222125904.95118-2-ernis@linux.microsoft.com>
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

Channel cleanup can run before its kobject is initialized, and
vmbus_add_channel_kobj() drops the channel reference on error even though
its callers also clean up the channel. This can cause invalid kobject
puts and use-after-free.

Initialize the channel kobject when allocating the channel, and leave
the reference for the caller to drop if adding the kobject fails. Register
channel attributes through default_groups, and hold a channel reference
for the hv_device lifetime. On device registration failure, detach the
channel before dropping the device reference.

Fixes: c2e5df616e1a ("vmbus: add per-channel sysfs info")
Fixes: 8bc69f86328e ("Drivers: hv: vmbus: Fix memory leak in vmbus_add_channel_kobj")
Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
Changes in v2:
- Fold in Julius Bairaktaris's fixes to initialize channel kobjects at
  allocation and keep a channel reference for the hv_device lifetime.
- Use .default_groups for channel sysfs attributes.
- Detach the channel before putting a device that failed to register.
- Add a Fixes tag for the original per-channel sysfs code.
---

 drivers/hv/channel_mgmt.c | 27 +++++++++++-------
 drivers/hv/hyperv_vmbus.h |  3 +-
 drivers/hv/vmbus_drv.c    | 60 ++++++++++++++++++++-------------------
 3 files changed, 48 insertions(+), 42 deletions(-)

diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
index c42def04a..3a0b2a34c 100644
--- a/drivers/hv/channel_mgmt.c
+++ b/drivers/hv/channel_mgmt.c
@@ -367,6 +367,7 @@ static struct vmbus_channel *alloc_channel(void)
 		     vmbus_on_event, (unsigned long)channel);
 
 	hv_ringbuffer_pre_init(channel);
+	vmbus_init_channel_kobj(channel);
 
 	return channel;
 }
@@ -377,8 +378,6 @@ static struct vmbus_channel *alloc_channel(void)
 static void free_channel(struct vmbus_channel *channel)
 {
 	tasklet_kill(&channel->callback_event);
-	vmbus_remove_channel_attr_group(channel);
-
 	kobject_put(&channel->kobj);
 }
 
@@ -513,6 +512,7 @@ static void vmbus_add_channel_work(struct work_struct *work)
 	struct vmbus_channel *newchannel =
 		container_of(work, struct vmbus_channel, add_channel_work);
 	struct vmbus_channel *primary_channel = newchannel->primary_channel;
+	struct hv_device *device_obj;
 	int ret;
 
 	/*
@@ -552,10 +552,8 @@ static void vmbus_add_channel_work(struct work_struct *work)
 	 * binding which eventually invokes the device driver's AddDevice()
 	 * method.
 	 *
-	 * If vmbus_device_register() fails, the 'device_obj' is freed in
-	 * vmbus_device_release() as called by device_unregister() in the
-	 * error path of vmbus_device_register(). In the outside error
-	 * path, there's no need to free it.
+	 * If vmbus_device_register() fails, the error path below drops the
+	 * device after detaching the channel from it.
 	 */
 	ret = vmbus_device_register(newchannel->device_obj);
 
@@ -571,6 +569,13 @@ static void vmbus_add_channel_work(struct work_struct *work)
 err_deq_chan:
 	mutex_lock(&vmbus_connection.channel_mutex);
 
+	/*
+	 * Detach the channel from a device that failed to register, so that
+	 * vmbus_device_release() does not remove the channel through it.
+	 */
+	device_obj = newchannel->device_obj;
+	newchannel->device_obj = NULL;
+
 	/*
 	 * We need to set the flag, otherwise
 	 * vmbus_onoffer_rescind() can be blocked.
@@ -587,6 +592,10 @@ static void vmbus_add_channel_work(struct work_struct *work)
 
 	mutex_unlock(&vmbus_connection.channel_mutex);
 
+	/* The device holds a reference on the channel until it is released. */
+	if (device_obj)
+		put_device(&device_obj->device);
+
 	vmbus_release_relid(newchannel->offermsg.child_relid);
 
 	free_channel(newchannel);
@@ -662,11 +671,7 @@ static void vmbus_process_offer(struct vmbus_channel *newchannel)
 		if (newchannel->offermsg.offer.sub_channel_index == 0) {
 			mutex_unlock(&vmbus_connection.channel_mutex);
 			cpus_read_unlock();
-			/*
-			 * Don't call free_channel(), because newchannel->kobj
-			 * is not initialized yet.
-			 */
-			kfree(newchannel);
+			free_channel(newchannel);
 			WARN_ON_ONCE(1);
 			return;
 		}
diff --git a/drivers/hv/hyperv_vmbus.h b/drivers/hv/hyperv_vmbus.h
index 33923621a..d6633cefc 100644
--- a/drivers/hv/hyperv_vmbus.h
+++ b/drivers/hv/hyperv_vmbus.h
@@ -410,8 +410,7 @@ int vmbus_device_register(struct hv_device *child_device_obj);
 void vmbus_device_unregister(struct hv_device *device_obj);
 int vmbus_add_channel_kobj(struct hv_device *device_obj,
 			   struct vmbus_channel *channel);
-
-void vmbus_remove_channel_attr_group(struct vmbus_channel *channel);
+void vmbus_init_channel_kobj(struct vmbus_channel *channel);
 
 void vmbus_channel_map_relid(struct vmbus_channel *channel);
 void vmbus_channel_unmap_relid(struct vmbus_channel *channel);
diff --git a/drivers/hv/vmbus_drv.c b/drivers/hv/vmbus_drv.c
index c8330fffb..87cc9940d 100644
--- a/drivers/hv/vmbus_drv.c
+++ b/drivers/hv/vmbus_drv.c
@@ -980,9 +980,19 @@ static void vmbus_device_release(struct device *device)
 
 	hv_debug_rm_dev_dir(hv_dev);
 
+	/*
+	 * vmbus_add_channel_work() detaches the channel from a device that
+	 * failed to register and removes the channel itself.
+	 */
 	mutex_lock(&vmbus_connection.channel_mutex);
-	hv_process_channel_removal(channel);
+	if (channel->device_obj == hv_dev) {
+		channel->device_obj = NULL;
+		hv_process_channel_removal(channel);
+	}
 	mutex_unlock(&vmbus_connection.channel_mutex);
+
+	/* Taken in vmbus_device_create(). */
+	kobject_put(&channel->kobj);
 	kfree(hv_dev);
 }
 
@@ -2022,11 +2032,19 @@ static const struct attribute_group vmbus_chan_group = {
 	.bin_size = vmbus_chan_bin_size,
 };
 
+__ATTRIBUTE_GROUPS(vmbus_chan);
+
 static const struct kobj_type vmbus_chan_ktype = {
 	.sysfs_ops = &vmbus_chan_sysfs_ops,
 	.release = vmbus_chan_release,
+	.default_groups = vmbus_chan_groups,
 };
 
+void vmbus_init_channel_kobj(struct vmbus_channel *channel)
+{
+	kobject_init(&channel->kobj, &vmbus_chan_ktype);
+}
+
 /**
  * hv_create_ring_sysfs() - create "ring" sysfs entry corresponding to ring buffers for a channel.
  * @channel: Pointer to vmbus_channel structure
@@ -2090,44 +2108,25 @@ EXPORT_SYMBOL_GPL(hv_remove_ring_sysfs);
  */
 int vmbus_add_channel_kobj(struct hv_device *dev, struct vmbus_channel *channel)
 {
-	const struct device *device = &dev->device;
 	struct kobject *kobj = &channel->kobj;
 	u32 relid = channel->offermsg.child_relid;
 	int ret;
 
+	/*
+	 * The reference that keeps the channel alive is taken in
+	 * vmbus_init_channel_kobj(); on failure the caller drops it with
+	 * free_channel().
+	 */
 	kobj->kset = dev->channels_kset;
-	ret = kobject_init_and_add(kobj, &vmbus_chan_ktype, NULL,
-				   "%u", relid);
-	if (ret) {
-		kobject_put(kobj);
-		return ret;
-	}
-
-	ret = sysfs_create_group(kobj, &vmbus_chan_group);
-
-	if (ret) {
-		/*
-		 * The calling functions' error handling paths will cleanup the
-		 * empty channel directory.
-		 */
-		kobject_put(kobj);
-		dev_err(device, "Unable to set up channel sysfs files\n");
+	ret = kobject_add(kobj, NULL, "%u", relid);
+	if (ret)
 		return ret;
-	}
 
 	kobject_uevent(kobj, KOBJ_ADD);
 
 	return 0;
 }
 
-/*
- * vmbus_remove_channel_attr_group - remove the channel's attribute group
- */
-void vmbus_remove_channel_attr_group(struct vmbus_channel *channel)
-{
-	sysfs_remove_group(&channel->kobj, &vmbus_chan_group);
-}
-
 /*
  * vmbus_device_create - Creates and registers a new child device
  * on the vmbus.
@@ -2144,6 +2143,8 @@ struct hv_device *vmbus_device_create(const guid_t *type,
 		return NULL;
 	}
 
+	/* Dropped in vmbus_device_release(). */
+	kobject_get(&channel->kobj);
 	child_device_obj->channel = channel;
 	guid_copy(&child_device_obj->dev_type, type);
 	guid_copy(&child_device_obj->dev_instance, instance);
@@ -2154,6 +2155,8 @@ struct hv_device *vmbus_device_create(const guid_t *type,
 
 /*
  * vmbus_device_register - Register the child device
+ *
+ * On failure the caller drops the device with put_device().
  */
 int vmbus_device_register(struct hv_device *child_device_obj)
 {
@@ -2179,7 +2182,6 @@ int vmbus_device_register(struct hv_device *child_device_obj)
 	ret = device_register(&child_device_obj->device);
 	if (ret) {
 		pr_err("Unable to register child device\n");
-		put_device(&child_device_obj->device);
 		return ret;
 	}
 
@@ -2218,7 +2220,7 @@ int vmbus_device_register(struct hv_device *child_device_obj)
 	kset_unregister(child_device_obj->channels_kset);
 
 err_dev_unregister:
-	device_unregister(&child_device_obj->device);
+	device_del(&child_device_obj->device);
 	return ret;
 }
 
-- 
2.34.1

