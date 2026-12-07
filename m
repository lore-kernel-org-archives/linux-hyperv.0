Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623526;
	b=BSrcp790hWTgawPQTYhm3oM/aSdrr8bc5dv2Uoy72UGktPPzXpM0yEsS/ON6oPd41Gjf
	 Br5gEXGce8A2eDo1TBnd1JPcaRfXylb190Ss8pFroV7KUsx3LzBahVhhZgUwmC1cjcm5d
	 ewIvlgYdzlKHdhmnVAOwdtMZoaRzfdeAnYwUK+dtndzFhrQ599Li3Mwepv0CDpxeb6UNT
	 43O+OQPmC8Bt4Vuf3EYQ1GnahK3GH8rjONFp8ZwsnZb24/+t9jqAVAv1cNuADmqNcoC35
	 p8FHSnjh/U2Cuh5Y69chFPBz1PhHmT6s3TAV/iAIus8BI0yAfUMh9q3/nBG+3mhixPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623526;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pRbLxyiA30fEfozaLPeoVC/vUCiLz2/acA6fa4HRN84=;
	b=heD6QwU6xWW3hCZVaUIVxZz/Bm82SQcIalTSkJB4ngEOc2mEeyZqxlEdWUU5DdnXnbkJ
	 dG2w2kQSFEADi9Dh9GjbTLI520LsYRmRF/iKCEokJ/CkrHHyxSg8fJ6D/EVcpTDhi+Vj7
	 j2KevRNBx0CeBvX4V5OAoXdLvetTyfvQ6t9shs2tPXY8nua+vgvNL544ExPQOfW1F5r/c
	 b1sHw19Ycg//HeDKdgUVur2U1cXd61hBz3ZDKhsnH9AnFIyt7stXdisWjgvqB0DWTP9h0
	 t2Aqo/lIs7TdjRd1T+fwKes9gJ18J0vuXI5Rn0mNvDzl2ccRT0Smj4xp815oVq/nnog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=r+uMrLh6;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A75D606A6A1;
	Mon,  7 Dec 2026 06:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A75D606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=r+uMrLh6
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id 2DAAA20B7185; Sun,  6 Dec 2026 22:05:14 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 2DAAA20B7185
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796623514;
	bh=pRbLxyiA30fEfozaLPeoVC/vUCiLz2/acA6fa4HRN84=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=r+uMrLh66X+1LK23ePjIopNd2N2Ih7CNF1416xKAGKstwfT+IPE5ICDn7owinaioh
	 9qIcVHUe6W49eDxTLqO3bOOdx0PBSF+iWsFO2h4XG9veQ9TKqfh+saV5DB42B1aSn1
	 cHY2OCa0L2tMlFFRbHUW1a1GOOYuaQgwFZzKWyhY=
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
Subject: [PATCH 3/9] Drivers: hv: vmbus: fix the rescind ownership protocol for sub channels
Date: Sun,  6 Dec 2026 22:05:03 -0800
Message-ID: <20261207060510.511998-4-ernis@linux.microsoft.com>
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

The closer and rescind handler can disagree on who releases a
subchannel, leaving removal waiting for an event that never arrives.
A setup error can also strand a non-rescinded child and its RELID when
the setup worker defers cleanup to the closer.

Claim children under channel_mutex so setup and rescind honor the
closer's ownership, and re-read the list after sleeping operations.
Record setup failure before handing off cleanup. Have the final sweep
remove failed children not owned by rescind through the existing
removal function.

Fixes: 7fa32e5ec28b ("Drivers: hv: vmbus: Fix a rescind issue")
Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
 drivers/hv/channel.c      | 72 +++++++++++++++++++++++++++++++++++----
 drivers/hv/channel_mgmt.c | 35 ++++++++++++++-----
 include/linux/hyperv.h    |  9 +++++
 3 files changed, 101 insertions(+), 15 deletions(-)

diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
index a0883ddf3..76e65beb5 100644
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
@@ -1168,20 +1195,53 @@ int vmbus_disconnect_ring(struct vmbus_channel *channel)
 	if (channel->primary_channel != NULL)
 		return -EINVAL;
 
-	list_for_each_entry_safe(cur_channel, tmp, &channel->sc_list, sc_list) {
-		if (cur_channel->rescind)
+	while ((cur_channel = vmbus_claim_next_sc(channel)) != NULL) {
+		if (cur_channel->rescind) {
+			/*
+			 * The channel is claimed, so the rescind handler only
+			 * completes rescind_event rather than freeing it, and
+			 * this wait always makes progress.
+			 */
 			wait_for_completion(&cur_channel->rescind_event);
+		}
 
 		mutex_lock(&vmbus_connection.channel_mutex);
-		if (vmbus_close_internal(cur_channel) == 0) {
+
+		ret = vmbus_close_internal(cur_channel);
+		if (ret == 0)
 			vmbus_free_ring(cur_channel);
 
-			if (cur_channel->rescind)
-				hv_process_channel_removal(cur_channel);
-		}
+		/*
+		 * Free a rescinded channel here, including one the close
+		 * refused because it was never open: the rescind handler left
+		 * the teardown to this thread, and missing it leaks the relid,
+		 * so the next hot-add of the device fails.
+		 */
+		if (cur_channel->rescind)
+			hv_process_channel_removal(cur_channel);
+
 		mutex_unlock(&vmbus_connection.channel_mutex);
 	}
 
+	/*
+	 * Release the claim on the sub channels still listed.  A rescind
+	 * arriving from here on has to be free to tear them down itself; one
+	 * that arrived while they were claimed only completed rescind_event,
+	 * so those are freed here.
+	 */
+	mutex_lock(&vmbus_connection.channel_mutex);
+	list_for_each_entry_safe(cur_channel, tmp, &channel->sc_list, sc_list) {
+		if (!cur_channel->closer_owns)
+			continue;
+
+		if (cur_channel->rescind ||
+		    (cur_channel->setup_failed && !cur_channel->rescind_ref))
+			hv_process_channel_removal(cur_channel);
+		else
+			cur_channel->closer_owns = false;
+	}
+	mutex_unlock(&vmbus_connection.channel_mutex);
+
 	/*
 	 * Now close the primary.
 	 */
diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
index 989eb0f58..1683707d9 100644
--- a/drivers/hv/channel_mgmt.c
+++ b/drivers/hv/channel_mgmt.c
@@ -456,8 +456,16 @@ static void vmbus_release_relid(u32 relid)
 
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
@@ -577,6 +585,7 @@ static void vmbus_add_channel_work(struct work_struct *work)
 
 err_deq_chan:
 	mutex_lock(&vmbus_connection.channel_mutex);
+	newchannel->setup_failed = true;
 
 	/*
 	 * We need to set the flag, otherwise
@@ -585,14 +594,15 @@ static void vmbus_add_channel_work(struct work_struct *work)
 	newchannel->probe_done = true;
 
 	/*
-	 * If vmbus_onoffer_rescind() has already claimed this channel it
-	 * removes and frees it once it observes probe_done above, so doing
-	 * that here as well would do both twice.  Only a sub channel can be
-	 * handed over: for a primary channel the rescind handler has nothing
-	 * to remove it with, because device_obj is either NULL or already
-	 * gone by this point.
+	 * If vmbus_onoffer_rescind() has claimed this channel it frees it once
+	 * it observes probe_done above, and if vmbus_disconnect_ring() has
+	 * claimed it, it tears it down itself; freeing it here would do it
+	 * twice, or leave the closer on freed memory.  Only a sub channel can
+	 * be handed over: for a primary channel the rescind handler has nothing
+	 * to remove it with.
 	 */
-	if (primary_channel != NULL && newchannel->rescind_ref) {
+	if (primary_channel != NULL &&
+	    (newchannel->rescind_ref || newchannel->closer_owns)) {
 		mutex_unlock(&vmbus_connection.channel_mutex);
 		return;
 	}
@@ -1304,7 +1314,14 @@ static void vmbus_onoffer_rescind(struct vmbus_channel_message_header *hdr)
 		 * 2. Then close the primary channel.
 		 */
 		mutex_lock(&vmbus_connection.channel_mutex);
-		if (channel->state == CHANNEL_OPEN_STATE) {
+		if (channel->closer_owns) {
+			/*
+			 * The closer has claimed this channel and tears it
+			 * down itself; freeing it here would leave it on freed
+			 * memory.  Publish the completion instead.
+			 */
+			complete(&channel->rescind_event);
+		} else if (channel->state == CHANNEL_OPEN_STATE) {
 			/*
 			 * The channel is currently not open;
 			 * it is safe for us to cleanup the channel.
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

