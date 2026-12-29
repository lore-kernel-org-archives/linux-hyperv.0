Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521460;
	b=HZ3PLtiLzjDyNbLDfCfsCPOC/CWizrpeDG85mvkLDW0lkiBOAAQjNeZOhTA7vTT9CQMT
	 aLlY1UKCujiqt9MixO96jdhinANLcCVIeqc4movxKZJ4yuGL9sVlSit+FveUOSsFtxwrg
	 JNDF6PHWC8caHbN8+vxdGr9K9e5OZnDQi81cS1cu+mJ4mBj7mXtwZVytJIytYHHDlm98b
	 aCBTCCXuEAJpUyYrF76BpNiFDM6D3K67MyD7IUSz7vl/qtMkVcLSya0XZ1HM6TyhU9ygx
	 k8SnArKPaB0Ahzu/R3c+f6/sdBUA0YVBqWw44ZNJ/NMd14wQH0Q2jax07ZYiFlJdyoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lB9tvqG4YN+JD3LemvT292xXmk/Q4tpujc6B+rnao1k=;
	b=rPr/AXoiySeju5pVLdeQ9U/baxzL2kfOG31ClwQS8lVQufqG4CCqhI4t6no0DfFxXOz6
	 bR1uTiTyGAnqOWbNbiJqPb+ObWtqPnD+gkkVL39+fzP6Ac5ekWozCNzaUr60sC4cZXVN4
	 FQHXVVpFz2jQ9aLgtB51gpKOWgmiTWf2QQxI/wMEkA/YkCTrgY1rlUPp/jdRz5+zesKPo
	 qlxprvRlQCA7azcsiFw/BwQ/lUnRkr7VSSaGHBqlb37y4gCE+/mwwZv2LXjLQ4G4O1xMe
	 xUVfYh2BL/qzLSYBiqPftx5g+piGVmEkYAWtDUU74OrUPCEmwmxb0sXQGjhJL4UFidA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Of7WPyIa;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30A3606A31F
	for <linux-hyperv@vger.kernel.org>; Tue, 29 Dec 2026 05:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Of7WPyIa
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce466812626so243088a12.0
        for <linux-hyperv@vger.kernel.org>; Mon, 28 Dec 2026 21:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798521459; x=1799126259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lB9tvqG4YN+JD3LemvT292xXmk/Q4tpujc6B+rnao1k=;
        b=Of7WPyIa+tL2g/Htg++EJ+j7iWDBD1nNAsnF6wNmhCcBQTx66+3Z2EHLlkyX2M6ssB
         bvRL8OhVGeBh6KS4FbmJvqcHX3D2FVoSZULwxjB0NTZedzbGQu1BlcY7xzUVwxBzqMLE
         c8d08RxKmclftU1JlE7KK4iqgmttUPO/Pkat46zZEMW0vcZnhPDzUtOkULvBnMcI5VIB
         JTrO+ooDN5sKeDr2aiFj6pJSBImFaDdE5jqgZHlWEalFodSV5i5lC/9Bygh0w02SZdND
         HAdbBIUSJZTRus/++y8NJ5OV531VrQ7S2XWnyfdNt3T0hDh2nOUYO6zyGgWCXeEMEJyb
         1dQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798521459; x=1799126259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lB9tvqG4YN+JD3LemvT292xXmk/Q4tpujc6B+rnao1k=;
        b=Ew7k6tpC3YHAxvSrGbaScsyNzlt+M6yoauHpEC3m0t9XFosQ3Lvq/JS1OYBorL/YuS
         puwKzKKXvT+88PrFPdd52vqCvnYmzAvPHFdt54bmhiBbVgiLTZoWJUFE+vpSMhVAF9T/
         WIb0+WiEXqXXlF5g2c9Kan07We1EVOVLY41dbMoA3c1Fciu8qaoVfSSs54R8tlwatqEi
         VHpkRWn+QT2cXPmJ5lVFFKU0FDPEeLuXUDlYPkv/lQBCZSNwm0WctvZAcz2Ke3/nAvMa
         mX2kt+MLhlpbydIvZh9GQ9KREqvDm3ChQwn85FZXlwvmhaSu/KGNfsZsl9PM8RJtbMum
         PxRQ==
X-Forwarded-Encrypted: i=1; AL+hErHATe+CPBXkVWCkJLe2pqzkt1Ji/2OEval1BMARQBnA1DlUqGoA80TmdLL5x32BZ8LO2yXSU6exUCveks8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXsMpM5ah/J4c+g3CE2+V0/eUHVoKutobZVyUX2RpKv4SAux0L
	gZGOIex18kmigAYONIDglBtpjPfyhFSRJAOVoG2Z0kje7vzkAdXHgawY
X-Gm-Gg: AZFdTZf5E1Ck8vLkyxVDqriiG4eHMv40S/Uu+KgiYw4Ngjh6D4TlqNozN019KNN4Gg0
	7vm6Eg1jGuYjb5b8oJzqZJHDinIFRZD8lf0lz4FIgE2MN69ItOmY2WSEZU/Z2FIU8BVY2qGZtQ8
	b2qzQ0MpWHYd7RmXvmYGNor2pMKUJHWuTnaKL/a9dfAkeocqE557AfHGJice92Z4htLvGa2zdLy
	kQO+uXnzUEOKDXonyr8dCUb9E3yLSzWpBSD/4xkpaUFOcgvYk6GetYd8lsGVVTXqGDQwVBRjGOe
	oWkSrYs7twFVuVwmpX28lz0Bx3RAobLoTn63LZnHgaXCT6Gks5bYMBD4KJUCh8MEDYhR+1vJRA8
	6N1Hp3jiWb+Q0w52MXAK0CzHH3qvRSx02sobhvfhQXWLSa0R5297+zyrnYJjUFOlFQ8ih3mT/ji
	QTe626/TOob/j6XXKjhTgyTT6uiCS4vUn3W0dK7c/DU0gSKT8uD2bqau6QuZFelVndtk9GIMmUA
	6apNTOWkl6DuUnA0MmoriNuBaC3Tt8uRiwfU0lobAP14p1fjnHHUZRVoIDEJIrZPhXFThJ2lJNM
	Rbkz/qndvdQffbSNJ8CO+jHh91YMfQ5PJxIDTK3yrUgpTUP6o4La/GY8WknDWA==
X-Received: by 2002:a17:90b:1b0e:b0:3bb:c9da:5225 with SMTP id 98e67ed59e1d1-3bbc9da546cmr29042256a91.5.1798521459068;
        Mon, 28 Dec 2026 21:17:39 -0800 (PST)
Received: from gmail.com ([219.142.237.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm41223602a91.4.2026.12.28.21.17.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 21:17:38 -0800 (PST)
From: Ziyu Zhang <ziyuzhang201@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"K . Y . Srinivasan" <kys@microsoft.com>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com,
	Ziyu Zhang <ziyuzhang201@gmail.com>
Subject: [PATCH] Drivers: hv: vmbus: Avoid channel_mutex deadlock during GPADL teardown
Date: Tue, 29 Dec 2026 13:17:22 +0800
Message-Id: <20261229051722.47042-1-ziyuzhang201@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

vmbus_disconnect_ring() holds channel_mutex while waiting for
CHANNELMSG_GPADL_TORNDOWN. If the host rescinds the channel instead,
vmbus_rescind_cleanup() must wake the waiter, but the rescind handler
first needs channel_mutex, resulting in a deadlock:

  vmbus_disconnect_ring           vmbus_onoffer_rescind
  ---------------------           ---------------------
  mutex_lock(&channel_mutex)
  vmbus_close_internal()
    vmbus_teardown_gpadl()
      wait_for_completion(
          &info->waitevent)
                                  mutex_lock(&channel_mutex) /* blocks */
                                  ...
                                  vmbus_rescind_cleanup()    /* never */

send_modifychannel_with_ack() already drops channel_mutex across its
wait on info->waitevent for the same reason.

Add CHANNEL_CLOSING_STATE and set channel->state to it before sending
Drop channel_mutex around vmbus_teardown_gpadl(). Introduce
CHANNEL_CLOSING_STATE to prevent CPU reassignment and concurrent
sub-channel removal while the mutex is dropped. Wait for any
in-progress sub-channel rescind before finishing close, and use
complete_all() to allow repeated waits on rescind_event.

Fixes: 192b2d78722f ("Drivers: hv: vmbus: Fix bugs in rescind handling")
Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
---
 drivers/hv/channel.c      | 22 +++++++++++++++++++++-
 drivers/hv/channel_mgmt.c |  2 +-
 include/linux/hyperv.h    |  1 +
 3 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
index 997e78182f8d..2abbddf7a1f9 100644
--- a/drivers/hv/channel.c
+++ b/drivers/hv/channel.c
@@ -1119,7 +1119,7 @@ static int vmbus_close_internal(struct vmbus_channel *channel)
 	if (channel->state != CHANNEL_OPENED_STATE)
 		return -EINVAL;
 
-	channel->state = CHANNEL_OPEN_STATE;
+	channel->state = CHANNEL_CLOSING_STATE;
 
 	/* Send a closing message */
 
@@ -1143,7 +1143,14 @@ static int vmbus_close_internal(struct vmbus_channel *channel)
 
 	/* Tear down the gpadl for the channel's ring buffer */
 	else if (channel->ringbuffer_gpadlhandle.gpadl_handle) {
+		/*
+		 * Release channel_mutex while waiting for GPADL_TORNDOWN;
+		 * otherwise vmbus_onoffer_rescind() could block on it and
+		 * fail to signal the completion if the channel is rescinded.
+		 */
+		mutex_unlock(&vmbus_connection.channel_mutex);
 		ret = vmbus_teardown_gpadl(channel, &channel->ringbuffer_gpadlhandle);
+		mutex_lock(&vmbus_connection.channel_mutex);
 		if (ret) {
 			pr_err("Close failed: teardown gpadl return %d\n", ret);
 			/*
@@ -1153,9 +1160,22 @@ static int vmbus_close_internal(struct vmbus_channel *channel)
 		}
 	}
 
+	/*
+	 * If a rescind for a sub-channel is in progress, wait for
+	 * vmbus_onoffer_rescind() to finish before transitioning to
+	 * CHANNEL_OPEN_STATE and letting vmbus_disconnect_ring() free it.
+	 */
+	if (channel->primary_channel && channel->rescind_ref) {
+		mutex_unlock(&vmbus_connection.channel_mutex);
+		wait_for_completion(&channel->rescind_event);
+		mutex_lock(&vmbus_connection.channel_mutex);
+	}
+
 	if (!ret)
 		vmbus_free_requestor(&channel->requestor);
 
+	channel->state = CHANNEL_OPEN_STATE;
+
 	return ret;
 }
 
diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
index c42def04ac41..ab61a60352b1 100644
--- a/drivers/hv/channel_mgmt.c
+++ b/drivers/hv/channel_mgmt.c
@@ -1291,7 +1291,7 @@ static void vmbus_onoffer_rescind(struct vmbus_channel_message_header *hdr)
 			 */
 			hv_process_channel_removal(channel);
 		} else {
-			complete(&channel->rescind_event);
+			complete_all(&channel->rescind_event);
 		}
 		mutex_unlock(&vmbus_connection.channel_mutex);
 	}
diff --git a/include/linux/hyperv.h b/include/linux/hyperv.h
index 2c1cbd56fbcb..29d262503246 100644
--- a/include/linux/hyperv.h
+++ b/include/linux/hyperv.h
@@ -723,6 +723,7 @@ enum vmbus_channel_state {
 	CHANNEL_OPENING_STATE,
 	CHANNEL_OPEN_STATE,
 	CHANNEL_OPENED_STATE,
+	CHANNEL_CLOSING_STATE,
 };
 
 /*
-- 
2.34.1

