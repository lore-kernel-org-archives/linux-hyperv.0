Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944365;
	b=JdlxnW13NuuzZYTuVodIwjKgHoBMtSDMDPjdb5Vj70MaRgYI0fE5sX3HlHv6CWabf+8J
	 NsDhp6EkxwT8SwFNQTfoOUv7ecHAVfgEsWp2LvhpQvgdrrv3pA2hh2yCx3p/X+A/pc4/M
	 yFMC+NCS9FZZwoT/mtKf/62+Fwb2qqIYGZtbOFtBia5w36udXTYWJGLYDcebMp981ypCU
	 aEnyG4lRw+e+6TrH8vONXivMKItFyCwjXZoTNtbwFTkmE9C6Iuk4Q8Pa8/XnW7iwmb6Of
	 us/EqK9ha+Ok+8oXPhkOasz2T2ES1XT2GR7tqyEkbvKwTUaL6ITJ7ErWzXa8giF7b1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944365;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gZ86k4Z2b/qPa9jsWwUpk/YAGdlkpY+aLOTeR2FymGY=;
	b=ymxRDGHoANQx5sAN+SvIMVocfxsCr0r8RcCdEUDIowOPzYoLdKrETwhWB+WcPhATBNZo
	 1JijVxGgbNCVdgEoDDUhueTtvDvEVBpAPYioyqpdHRduDkFWlZbFuTcEhYSM8ZpyL/g0m
	 FAvi5yFCHjKsTn4ldoVSZzKaVzGdx4M/Q0oisK4yVvQvK614yUrjV1dtkAtDwJZvTuJfA
	 QoGWlsonPlRuNTZ0mbr8gjyNmL9Ym1QnpoPIq8UozogLEeK8vvNnGtJpH91a8DqwoHhvu
	 VCofZOeUFco0WM2vQU1uU06Y47fQTw8fOq9xE0Ekw7hlqvN8blmnib1KXU60tnsRkZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=hQGihpCj;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1BFE606A69B;
	Tue, 22 Dec 2026 12:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1BFE606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=hQGihpCj
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id 81B4B20B7171; Tue, 22 Dec 2026 04:59:24 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 81B4B20B7171
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797944364;
	bh=gZ86k4Z2b/qPa9jsWwUpk/YAGdlkpY+aLOTeR2FymGY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hQGihpCjyGRZ2+4VGwFdkcIBYR9OOqL28yIgAE+8gIUa2Y2O/ene7a6p9i//M5RjY
	 Aysi7lSRB1dG36mVK0gbpMmlBImUZFW7wO+LxBC4qxPeHhS3YjXVLGWE5hyFkyjeTq
	 +wHM2Crp3FPZnyrzvD018INzEqe+kJufVJY7IHO0=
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
Subject: [PATCH v2 3/9] Drivers: hv: vmbus: fix the rescind ownership protocol for sub channels
Date: Tue, 22 Dec 2026 04:58:54 -0800
Message-ID: <20261222125904.95118-4-ernis@linux.microsoft.com>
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

Subchannel close can race with setup and rescind. Another worker can
free the channel while the closer is using it, or the closer can wait
for a handoff that never comes.

Claim subchannels under channel_mutex and wait only for a rescind
handler that has taken a reference. Drop the mutex while waiting and
restart the list walk afterward. Close channels that finished opening
after the first pass, and balance suspend accounting for failed
subchannels removed without a rescind.

Fixes: 7fa32e5ec28b ("Drivers: hv: vmbus: Fix a rescind issue")
Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
Changes in v2:
- Check rescind_ref under channel_mutex and use complete_all() to keep
  the handoff visible after the closer wakes.
- Close subchannels that finish opening after the first close pass.
- Balance suspend accounting for failed, non-rescinded subchannels.
---
 drivers/hv/channel.c      | 66 ++++++++++++++++++++++++++++++++++-----
 drivers/hv/channel_mgmt.c | 41 ++++++++++++++++++------
 include/linux/hyperv.h    |  9 ++++++
 3 files changed, 98 insertions(+), 18 deletions(-)

diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
index a0883ddf3..1aef63329 100644
--- a/drivers/hv/channel.c
+++ b/drivers/hv/channel.c
@@ -1159,6 +1159,33 @@ static int vmbus_close_internal(struct vmbus_channel *channel)
 	return ret;
 }
 
+/*
+ * Claim the next sub channel that has not been visited yet, or NULL once all
+ * of them have been.
+ *
+ * The list is re-read on every round because the caller sleeps, and both
+ * vmbus_onoffer_rescind() and the error path of vmbus_add_channel_work()
+ * remove entries meanwhile, so a cached next pointer can be freed.
+ * closer_owns is both the claim and the visited marker: while it is set,
+ * neither of those paths frees the channel.
+ */
+static struct vmbus_channel *vmbus_claim_next_sc(struct vmbus_channel *primary)
+{
+	struct vmbus_channel *sc, *claimed = NULL;
+
+	mutex_lock(&vmbus_connection.channel_mutex);
+	list_for_each_entry(sc, &primary->sc_list, sc_list) {
+		if (!sc->closer_owns) {
+			sc->closer_owns = true;
+			claimed = sc;
+			break;
+		}
+	}
+	mutex_unlock(&vmbus_connection.channel_mutex);
+
+	return claimed;
+}
+
 /* disconnect ring - close all channels */
 int vmbus_disconnect_ring(struct vmbus_channel *channel)
 {
@@ -1168,19 +1195,42 @@ int vmbus_disconnect_ring(struct vmbus_channel *channel)
 	if (channel->primary_channel != NULL)
 		return -EINVAL;
 
+	while ((cur_channel = vmbus_claim_next_sc(channel)) != NULL) {
+		mutex_lock(&vmbus_connection.channel_mutex);
+		if (!cur_channel->rescind_ref ||
+		    completion_done(&cur_channel->rescind_event)) {
+			if (vmbus_close_internal(cur_channel) == 0)
+				vmbus_free_ring(cur_channel);
+		}
+		mutex_unlock(&vmbus_connection.channel_mutex);
+	}
+
+retry:
+	mutex_lock(&vmbus_connection.channel_mutex);
 	list_for_each_entry_safe(cur_channel, tmp, &channel->sc_list, sc_list) {
-		if (cur_channel->rescind)
-			wait_for_completion(&cur_channel->rescind_event);
+		if (!cur_channel->closer_owns)
+			continue;
 
-		mutex_lock(&vmbus_connection.channel_mutex);
-		if (vmbus_close_internal(cur_channel) == 0) {
-			vmbus_free_ring(cur_channel);
+		if (cur_channel->rescind_ref) {
+			if (!completion_done(&cur_channel->rescind_event)) {
+				/* The rescind handler needs channel_mutex. */
+				mutex_unlock(&vmbus_connection.channel_mutex);
+				wait_for_completion(&cur_channel->rescind_event);
+				goto retry;
+			}
 
-			if (cur_channel->rescind)
-				hv_process_channel_removal(cur_channel);
+			/* OPEN may have finished after the first pass. */
+			if (cur_channel->state == CHANNEL_OPENED_STATE &&
+			    vmbus_close_internal(cur_channel) == 0)
+				vmbus_free_ring(cur_channel);
+			hv_process_channel_removal(cur_channel);
+		} else if (cur_channel->setup_failed) {
+			hv_process_channel_removal(cur_channel);
+		} else {
+			cur_channel->closer_owns = false;
 		}
-		mutex_unlock(&vmbus_connection.channel_mutex);
 	}
+	mutex_unlock(&vmbus_connection.channel_mutex);
 
 	/*
 	 * Now close the primary.
diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
index 832db6d91..7968f3c3d 100644
--- a/drivers/hv/channel_mgmt.c
+++ b/drivers/hv/channel_mgmt.c
@@ -446,10 +446,20 @@ static void vmbus_release_relid(u32 relid)
 	trace_vmbus_release_relid(&msg, ret);
 }
 
+static void check_ready_for_suspend_event(void);
+
 void hv_process_channel_removal(struct vmbus_channel *channel)
 {
+	bool failed_child;
+
 	lockdep_assert_held(&vmbus_connection.channel_mutex);
-	BUG_ON(!channel->rescind);
+
+	failed_child = channel->primary_channel &&
+		       channel->setup_failed &&
+		       channel->closer_owns &&
+		       !channel->rescind_ref;
+	if (WARN_ON_ONCE(!channel->rescind && !failed_child))
+		return;
 
 	/*
 	 * hv_process_channel_removal() could find INVALID_RELID only for
@@ -490,6 +500,9 @@ void hv_process_channel_removal(struct vmbus_channel *channel)
 	if (channel->offermsg.child_relid != INVALID_RELID)
 		vmbus_release_relid(channel->offermsg.child_relid);
 
+	if (failed_child && is_sub_channel(channel))
+		check_ready_for_suspend_event();
+
 	free_channel(channel);
 }
 
@@ -513,7 +526,7 @@ static void vmbus_add_channel_work(struct work_struct *work)
 		container_of(work, struct vmbus_channel, add_channel_work);
 	struct vmbus_channel *primary_channel = newchannel->primary_channel;
 	struct hv_device *device_obj;
-	bool rescinded;
+	bool handed_off;
 	int ret;
 
 	/*
@@ -571,6 +584,7 @@ static void vmbus_add_channel_work(struct work_struct *work)
 
 err_deq_chan:
 	mutex_lock(&vmbus_connection.channel_mutex);
+	newchannel->setup_failed = true;
 
 	/*
 	 * Detach the channel from a device that failed to register, so that
@@ -581,12 +595,14 @@ static void vmbus_add_channel_work(struct work_struct *work)
 	newchannel->device_obj = NULL;
 
 	/*
-	 * A vmbus_onoffer_rescind() that has claimed the channel removes it
-	 * once probe_done is set. Without a claim, unmapping the relid here
-	 * makes a later rescind find no channel.
+	 * If vmbus_onoffer_rescind() or vmbus_disconnect_ring() has claimed
+	 * the channel, leave removal to that owner once probe_done is set;
+	 * otherwise unlink and unmap the relid now so a later rescind finds
+	 * no channel.
 	 */
-	rescinded = newchannel->rescind_ref;
-	if (!rescinded) {
+	handed_off = newchannel->rescind_ref ||
+		     (primary_channel && newchannel->closer_owns);
+	if (!handed_off) {
 		if (!primary_channel)
 			list_del(&newchannel->listentry);
 		else
@@ -605,11 +621,14 @@ static void vmbus_add_channel_work(struct work_struct *work)
 	if (device_obj)
 		put_device(&device_obj->device);
 
-	if (rescinded)
+	if (handed_off)
 		return;
 
 	vmbus_release_relid(newchannel->offermsg.child_relid);
 
+	if (primary_channel && is_sub_channel(newchannel))
+		check_ready_for_suspend_event();
+
 	free_channel(newchannel);
 }
 
@@ -1310,14 +1329,16 @@ static void vmbus_onoffer_rescind(struct vmbus_channel_message_header *hdr)
 		 * 2. Then close the primary channel.
 		 */
 		mutex_lock(&vmbus_connection.channel_mutex);
-		if (channel->state == CHANNEL_OPEN_STATE) {
+		if (!channel->closer_owns &&
+		    channel->state == CHANNEL_OPEN_STATE) {
 			/*
 			 * The channel is currently not open;
 			 * it is safe for us to cleanup the channel.
 			 */
 			hv_process_channel_removal(channel);
 		} else {
-			complete(&channel->rescind_event);
+			/* Keep the handoff visible after the closer wakes. */
+			complete_all(&channel->rescind_event);
 		}
 		mutex_unlock(&vmbus_connection.channel_mutex);
 	}
diff --git a/include/linux/hyperv.h b/include/linux/hyperv.h
index e85a1a043..a8ca11f53 100644
--- a/include/linux/hyperv.h
+++ b/include/linux/hyperv.h
@@ -833,6 +833,15 @@ struct vmbus_channel {
 
 	bool rescind; /* got rescind msg */
 	bool rescind_ref; /* got rescind msg, got channel reference */
+	/*
+	 * Set by vmbus_disconnect_ring() under channel_mutex to claim a sub
+	 * channel and mark it visited.  While it is set the channel must not
+	 * be freed by anyone else; the rescind handler only completes
+	 * rescind_event and leaves the teardown to the closer.
+	 */
+	bool closer_owns;
+	/* Setup error published under channel_mutex before cleanup handoff. */
+	bool setup_failed;
 	struct completion rescind_event;
 
 	struct vmbus_gpadl ringbuffer_gpadlhandle;
-- 
2.34.1

