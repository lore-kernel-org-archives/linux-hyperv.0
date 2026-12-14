Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265606;
	b=WwTZwhlURhRI5jSAyt+DFN9Zmj0asfaxDaEPwx+z7Gc0SPlBXGXQcKpUtBUl6f0b/n9u
	 VlRGBuMDqXg6KyOpFUDSIfCcW59/U72dQEGzNBgLqN+HSMLQib+ehJnF3S5hk01tnrzgY
	 zn9ptzpo6dXjj1vpPic1RmkSZfx3DQSmXZReV70jhaPIvSfGFq0PXQ3oeZuOeZMNE55Zd
	 /wUGO49so870CcdA8Fm1k6A4BoruECajGxFGxgZtSqvgFG4Y9NDkrrJN9VDdUMiQ81ZLF
	 Gw7zFzJs7G6M/lw9+XhdGn1rzoRE45q34/oVMIfj9QMN5azX0D0p98/lc6Z0yKX/4Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265606;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=p5Y13Pa006bQ47Guo41XvqLU0u+nof9eINfwpJdsN/8=;
	b=cxW/fohQxpNJ7h6s670OCUMMqiujeogQ6AthMsF59XCQJAjqANKE2Ih+Gw+eDxz+CQvr
	 IOFznvzS5s01g+9KE/AyEbmcI/ztknyRv8xdIOHFJTdVHNLxK49kY5bBGRL8e4HJblvEb
	 AOXlZiRvzXrS+SI3Z6jeR9jBxIGUlA8XBsjzU7SDygjn+u71SCoesg89p80ogwo7GY91N
	 IwpfKQtNdFQRus0yvqGPNKmrdFhsyhOfrpRzfOySnuNPND0aXPQE//tFY9f830hYjA2kT
	 pEX2FghKM+pBCoRDSfYC5asd5Ik/YH+0jjl05p0/D2JUip3tHyiEm3zkvnpdNFF8itg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzgnEVHT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D19606A336
	for <linux-hyperv@vger.kernel.org>; Mon, 14 Dec 2026 16:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzgnEVHT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCED11F01567;
	Mon, 14 Dec 2026 16:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797265606;
	bh=p5Y13Pa006bQ47Guo41XvqLU0u+nof9eINfwpJdsN/8=;
	h=From:To:Cc:Subject:Date;
	b=FzgnEVHTzMkmPdwECxGyQDdfRn5pNT50BimDqVOipeMaG4Gy68ndKXc4HVdzD9v+u
	 q3iVF5fdQ7Wlb9Q+0a7mrRrLZht1fcUZVZ2toMsgKjsbKbUCGTI5V3iZcf4V6GCvV8
	 3xeONYpE8poHdwkie1QkvRGQXe0rNxV2MFv21rO8i+fEgnDJO/JYI5gTVpadv4mylp
	 uSxQ6Kc29GJMlgjAudv5cvKSYHmZ5i5WdwPQ0OIPlZ/P5dPBvcMXWAYFKsLEitREtj
	 7yebCVvd7UzueGOR9aIGUrofH0QkcyX4NECCdofJtK45PMnRR+q4axrBr1VxRbCTZd
	 SWDQnVlkGMGKA==
From: Hamza Mahfooz <hamza@kernel.org>
To: linux-hyperv@vger.kernel.org
Cc: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Muminul Islam <muislam@microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Anatol Belski <anbelski@linux.microsoft.com>,
	John Starks <jostarks@microsoft.com>,
	=?UTF-8?q?Doru=20Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>,
	Mukesh R <mrathor@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>
Subject: [PATCH v2] mshv: add an ioctl to scrub partition state
Date: Mon, 14 Dec 2026 11:26:30 -0500
Message-ID: <20261214162630.852508-1-hamza@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: John Starks <jostarks@microsoft.com>

VMMs need to reset a child partition's hypervisor-managed state
without destroying its VPs or rebuilding its memory and eventfd
registrations. Exposing HvCallScrubPartition through generic hypercall
passthrough would bypass the synchronization and cached-state updates
needed by the driver.

Add MSHV_SCRUB_PARTITION as a no-argument partition-fd ioctl. Hold the
partition mutex and try-lock each populated VP mutex in index order,
using the partition mutex as the lockdep nesting lock. Return -EBUSY
without issuing the hypercall if a VP is busy. This excludes VP ioctls
without waiting indefinitely for a running VP; userspace must stop its
run threads before requesting scrub.

After a successful scrub, clear cached intercept suspend so the next run
clears explicit suspend rather than trying to consume a stale intercept.
Preserve deferred blocked waits and notification accounting: a VP
becoming dispatchable does not imply its host notification has already
arrived. Keep the locks through this update and unwind them on every
exit.

Scrub is nonallocating, so issue one fast hypercall, trace its status
and return the existing errno translation. Let the hypervisor determine
which partition configurations support scrub. Device quiescing and
restoring guest execution state remain userspace responsibilities.

Tested-by: Doru Blânzeanu <dblanzeanu@linux.microsoft.com> (v1)
Reviewed-by: Mukesh R <mrathor@linux.microsoft.com> (v1)
Signed-off-by: John Starks <jostarks@microsoft.com>
Signed-off-by: Wei Liu <wei.liu@kernel.org>
Co-developed-by: Hamza Mahfooz <hamza@kernel.org>
Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
---
v2:
- fix a false WARN_ONCE() on the first MSHV_RUN_VP after a scrub, by
  marking explicit suspend as expected on VP creation and scrub, and
  warning based on that instead of vp_signaled_count. (Sashiko)
- fix issues pointed out by checkpatch.
---
 drivers/hv/mshv_root.h         |  1 +
 drivers/hv/mshv_root_hv_call.c | 11 ++++++++
 drivers/hv/mshv_root_main.c    | 50 ++++++++++++++++++++++++++++++++++
 drivers/hv/mshv_trace.h        | 29 +++++++++++++++-----
 include/hyperv/hvgdk_mini.h    |  1 +
 include/hyperv/hvhdk.h         |  4 +++
 include/uapi/linux/mshv.h      | 11 ++++++++
 7 files changed, 100 insertions(+), 7 deletions(-)

diff --git a/drivers/hv/mshv_root.h b/drivers/hv/mshv_root.h
index 1f086dcb7aa1..0c89d47c3ab5 100644
--- a/drivers/hv/mshv_root.h
+++ b/drivers/hv/mshv_root.h
@@ -279,6 +279,7 @@ int hv_call_create_partition(u64 flags,
 			     union hv_partition_isolation_properties isolation_properties,
 			     u64 *partition_id);
 int hv_call_initialize_partition(u64 partition_id);
+int hv_call_scrub_partition(u64 partition_id);
 int hv_call_finalize_partition(u64 partition_id);
 int hv_call_delete_partition(u64 partition_id);
 int hv_call_map_mmio_pages(u64 partition_id, u64 gfn, u64 mmio_spa, u64 numpgs);
diff --git a/drivers/hv/mshv_root_hv_call.c b/drivers/hv/mshv_root_hv_call.c
index e761addda50e..3889915f8c14 100644
--- a/drivers/hv/mshv_root_hv_call.c
+++ b/drivers/hv/mshv_root_hv_call.c
@@ -154,6 +154,17 @@ int hv_call_initialize_partition(u64 partition_id)
 	return ret;
 }
 
+int hv_call_scrub_partition(u64 partition_id)
+{
+	u64 status;
+
+	status = hv_do_fast_hypercall8(HVCALL_SCRUB_PARTITION, partition_id);
+
+	trace_mshv_hvcall_scrub_partition(partition_id, status);
+
+	return hv_result_to_errno(status);
+}
+
 int hv_call_finalize_partition(u64 partition_id)
 {
 	struct hv_input_finalize_partition input;
diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
index cc2cfce2aefd..7fd0d5e2f65d 100644
--- a/drivers/hv/mshv_root_main.c
+++ b/drivers/hv/mshv_root_main.c
@@ -1648,6 +1648,53 @@ mshv_partition_ioctl_initialize(struct mshv_partition *partition)
 	return ret;
 }
 
+static int mshv_partition_ioctl_scrub(struct mshv_partition *partition)
+{
+	unsigned int i, vps_locked = 0;
+	int ret;
+
+	lockdep_assert_held(&partition->pt_mutex);
+
+	/*
+	 * Run ioctls may wait indefinitely. Userspace must stop its run
+	 * threads; never wait for a VP while holding the others. The
+	 * partition mutex stabilizes even a sparse VP array.
+	 */
+	for (; vps_locked < MSHV_MAX_VPS; vps_locked++) {
+		struct mshv_vp *vp = partition->pt_vp_array[vps_locked];
+
+		if (vp && !mutex_trylock_nest_lock(&vp->vp_mutex,
+						   &partition->pt_mutex)) {
+			ret = -EBUSY;
+			goto unlock;
+		}
+	}
+
+	ret = hv_call_scrub_partition(partition->pt_id);
+	if (ret)
+		goto unlock;
+
+	/*
+	 * Scrub clears intercept suspend and sets explicit suspend.
+	 * Retain deferred waits and lifetime notification accounting.
+	 */
+	for (i = 0; i < MSHV_MAX_VPS; i++) {
+		struct mshv_vp *vp = partition->pt_vp_array[i];
+
+		if (vp)
+			vp->run.flags.intercept_suspend = 0;
+	}
+
+unlock:
+	while (vps_locked) {
+		struct mshv_vp *vp = partition->pt_vp_array[--vps_locked];
+
+		if (vp)
+			mutex_unlock(&vp->vp_mutex);
+	}
+	return ret;
+}
+
 static long
 mshv_partition_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
 {
@@ -1662,6 +1709,9 @@ mshv_partition_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
 	case MSHV_INITIALIZE_PARTITION:
 		ret = mshv_partition_ioctl_initialize(partition);
 		break;
+	case MSHV_SCRUB_PARTITION:
+		ret = mshv_partition_ioctl_scrub(partition);
+		break;
 	case MSHV_SET_GUEST_MEMORY:
 		ret = mshv_partition_ioctl_set_memory(partition, uarg);
 		break;
diff --git a/drivers/hv/mshv_trace.h b/drivers/hv/mshv_trace.h
index e7280c47e579..98b15778b483 100644
--- a/drivers/hv/mshv_trace.h
+++ b/drivers/hv/mshv_trace.h
@@ -40,21 +40,36 @@ TRACE_EVENT(mshv_create_partition,
 TRACE_EVENT(mshv_hvcall_create_partition,
 	    TP_PROTO(u64 flags, s64 partition_id),
 	    TP_ARGS(flags, partition_id),
+	    TP_STRUCT__entry(__field(u64, flags)
+			     __field(s64, partition_id)
+	    ),
+	    TP_fast_assign(__entry->flags = flags;
+			   __entry->partition_id = partition_id;
+	    ),
+	    TP_printk("flags=%#llx partition_id=%lld",
+		      __entry->flags,
+		      __entry->partition_id
+	    )
+);
+
+TRACE_EVENT(mshv_hvcall_initialize_partition,
+	    TP_PROTO(u64 partition_id, u64 status),
+	    TP_ARGS(partition_id, status),
 	    TP_STRUCT__entry(
-		    __field(u64, flags)
-		    __field(s64, partition_id)
+		    __field(u64, partition_id)
+		    __field(u64, status)
 	    ),
 	    TP_fast_assign(
-		    __entry->flags = flags;
 		    __entry->partition_id = partition_id;
+		    __entry->status = status;
 	    ),
-	    TP_printk("flags=%#llx partition_id=%lld",
-		    __entry->flags,
-		    __entry->partition_id
+	    TP_printk("partition_id=%llu status=%#llx",
+		      __entry->partition_id,
+		      __entry->status
 	    )
 );
 
-TRACE_EVENT(mshv_hvcall_initialize_partition,
+TRACE_EVENT(mshv_hvcall_scrub_partition,
 	    TP_PROTO(u64 partition_id, u64 status),
 	    TP_ARGS(partition_id, status),
 	    TP_STRUCT__entry(
diff --git a/include/hyperv/hvgdk_mini.h b/include/hyperv/hvgdk_mini.h
index 966945f0504f..9d982accf05d 100644
--- a/include/hyperv/hvgdk_mini.h
+++ b/include/hyperv/hvgdk_mini.h
@@ -479,6 +479,7 @@ union hv_vp_assist_msr_contents {	 /* HV_REGISTER_VP_ASSIST_PAGE */
 #define HVCALL_NOTIFY_PARTITION_EVENT                   0x0087
 #define HVCALL_ENTER_SLEEP_STATE			0x0084
 #define HVCALL_NOTIFY_PORT_RING_EMPTY			0x008b
+#define HVCALL_SCRUB_PARTITION				0x008d
 #define HVCALL_REGISTER_INTERCEPT_RESULT		0x0091
 #define HVCALL_ASSERT_VIRTUAL_INTERRUPT			0x0094
 #define HVCALL_CREATE_PORT				0x0095
diff --git a/include/hyperv/hvhdk.h b/include/hyperv/hvhdk.h
index 0c89c62c9706..d0043860693c 100644
--- a/include/hyperv/hvhdk.h
+++ b/include/hyperv/hvhdk.h
@@ -369,6 +369,10 @@ struct hv_input_delete_partition {
 	u64 partition_id;
 } __packed;
 
+struct hv_input_scrub_partition {
+	u64 partition_id;
+} __packed;
+
 struct hv_input_get_partition_property {
 	u64 partition_id;
 	u32 property_code; /* enum hv_partition_property_code */
diff --git a/include/uapi/linux/mshv.h b/include/uapi/linux/mshv.h
index 32ff92b6342b..7681e3c73a7a 100644
--- a/include/uapi/linux/mshv.h
+++ b/include/uapi/linux/mshv.h
@@ -255,6 +255,17 @@ struct mshv_root_hvcall {
 /* Generic hypercall */
 #define MSHV_ROOT_HVCALL		_IOWR(MSHV_IOCTL, 0x07, struct mshv_root_hvcall)
 
+/*
+ * Scrub a partition's guest state; takes no arguments.
+ * Stop all VP run threads first: a busy VP causes -EBUSY without issuing
+ * the hypercall. On success, the VPs are explicitly suspended.
+ *
+ * Kernel resource registrations and VP fd/mmap lifetimes are preserved.
+ * Userspace must quiesce its devices and restore guest execution state.
+ * Failure does not imply successful reset or guaranteed rollback.
+ */
+#define MSHV_SCRUB_PARTITION	_IO(MSHV_IOCTL, 0x0B)
+
 /*
  ********************************
  * VP APIs for child partitions *
-- 
2.56.1

