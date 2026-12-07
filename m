Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623518;
	b=rxHDaXr/D1/fkVA8fxXOxXR412fGZFCP5lZ1sWphhnEc/ZbWCrnMiXa2xR0BA+h32Moy
	 Hp6JGiyjmIbiysyvDOVEUZaOSMXm5DmBbfDFn2ZTPUFUkBYcYOBaYflKwf4icqD/4WXpA
	 Jla/IDOGISU9z4tBgsguqi4yLJ0nruKI6gdXCa9ld/SZ3iXNXXV8+uXHVbX5czU3CsNhp
	 tjo/4ukGLVV83LErr62n7py+6gavNmPj+xkFHGIoAySlCUnv1q8L5wLrFWRwj8p4gI3IL
	 4E+XNDGnoZ+Ca3dpDOHCm9XrFxDw7t2xtSEAMphr+fteDCfCh9TTk52optGtah5GlSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623518;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5eN2lrQM7crTkiYcfoAQAVR1xC26S9Siq4j1PT6AdCo=;
	b=xsC8+yNZvTD4x8LzO4R9MR4YRdJZNWJe91mSGQEVySi6hgtIvupMVQoOFizb+ivpdZ2c
	 sS3jIJHl6djOVsz8ES6IXkV5GQNraV9rZt+H1GcmXkF51/0JOyzcwjDmEfXgrGcF797iQ
	 RwssytvSWDoXTLajEIJRVcxJbqvuFh4F89HN/ZarbV8z/GnOv09jGtK36jIkhA66v1EAK
	 0GeRmVozTqLV+JZytfPMUJYIH5VrqMeLZGKm0L3O23norva8sK50i6ztiJZpOlm+oD5IO
	 HiNJIMcsgOgLi/azmOnk1HDiaKuX7DOp2FFMRLdQ4OSf+LtwUlCXn++BIM+UIW6hlLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=kQ7RZarG;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD174606A682;
	Mon,  7 Dec 2026 06:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD174606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=kQ7RZarG
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id D72E420B7186; Sun,  6 Dec 2026 22:05:14 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com D72E420B7186
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796623514;
	bh=5eN2lrQM7crTkiYcfoAQAVR1xC26S9Siq4j1PT6AdCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kQ7RZarGVQEfnujFy6aPoq0TaCvjj9ymHeUFzguD+eqdcmP8bVZmsuhLYD8iZsgoi
	 uyEq3Zcfyw9qUHY++gG1gEp4RuFF1+XgEhCav0ogpNwbB9lnAFI0oah3qvqWJTQIEP
	 lTCOr+7UCtMKz03ZpIwnmv4kPiTEf20PAbjpjIcY=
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
Subject: [PATCH 4/9] Drivers: hv: vmbus: allow rescind messages to be handled concurrently
Date: Sun,  6 Dec 2026 22:05:04 -0800
Message-ID: <20261207060510.511998-5-ernis@linux.microsoft.com>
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

A rescind worker can block on RTNL held by another NIC's probe. The
probe may be waiting for an OPEN response that will never arrive after
removal. If that NIC's rescind is queued behind the blocked worker on
the same CPU, neither path can progress.

Create the rescind queue with WQ_UNBOUND and the default concurrency
limit so these work items can run concurrently. Omit WQ_MEM_RECLAIM:
removal flushes driver queues that are not reclaim-safe, and the rescind
queue is not required for memory reclaim.

Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
 drivers/hv/connection.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/hv/connection.c b/drivers/hv/connection.c
index 818667ef9..ea6d74d34 100644
--- a/drivers/hv/connection.c
+++ b/drivers/hv/connection.c
@@ -199,8 +199,15 @@ int vmbus_connect(void)
 		goto cleanup;
 	}
 
+	/*
+	 * Rescind messages for different devices must be able to make
+	 * progress independently of each other, so this workqueue is
+	 * created with an unbounded concurrency level rather than with
+	 * create_workqueue(), which would limit it to one work item per
+	 * CPU.  vmbus_onoffer_rescind() is safe to run concurrently.
+	 */
 	vmbus_connection.rescind_work_queue =
-		create_workqueue("hv_vmbus_rescind");
+		alloc_workqueue("hv_vmbus_rescind", WQ_UNBOUND, 0);
 	if (!vmbus_connection.rescind_work_queue) {
 		ret = -ENOMEM;
 		goto cleanup;
-- 
2.34.1

