Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267023;
	b=X5e51FYG/uPGX83+8Fg+w1Ivtf6QFqJuu1ZYnmpyQ+ajqO8/InfTZkZKYI3zX86+Wc3z
	 C0tEmRncbnR8+CSL2Xw/9slaTllB07bPPye5vwfYy1UN53pja9yAdcQNEp5ZpbFh8Q6Zk
	 A4WLVPKWmHgOaAoMemkVWu+rkjrDpnsx1c5rpqG1BPCDX2PbZHvawASFpsGYWQMmbp9tk
	 qvAPEQIb4rd1R4KWih8FVGJPTpTJ4fR/9C3XrLl1dKjO78KroRLFX42NfP1Ct91ENqckx
	 WlCjZc5uYLQ1mp0O4wnPlGccr3xjjTWsqAxuHLk6xiIUlWDI6WJinzjW5doqT3putAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PUALzmvAGAUZml/3IOoAuZPBP7ns+BAhUcnU8Aq2LU0=;
	b=OWf/Yz8L5F1JMF6wi+RmQP7v9xsBqBW4To4yKWN7na7+0oG28xkFCjzoJy3ODADbBGPF
	 h40Q8fsfqkXQhQ52Wo4++Y1pxT/6+i+jOBu4YYmpUxGle2NlfV5m42Wp3QfxuhE5/Yv5K
	 zj4IThgKdhNT3vvQlouu13ueikfrIN1oePCD0Dz7hQRMBKkDaoQ992vTHu0KFBmb+GbJa
	 5MEQXJ9FVBVjlKvIN3x0AS70NwnaMvtidJHsvFlkXNZPpI9HjTo5uTnAtNfs8wUzYB+RN
	 6YHhcmrSuVVa3+Wbimq7vhErJJpCz79m3PPYx68vVjVFq62ZUq7F8AB46oFidBEo9qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKtSThPb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB74606A32C
	for <linux-hyperv@vger.kernel.org>; Mon, 14 Dec 2026 16:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKtSThPb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D958E1F01564;
	Mon, 14 Dec 2026 16:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267022;
	bh=PUALzmvAGAUZml/3IOoAuZPBP7ns+BAhUcnU8Aq2LU0=;
	h=From:To:Cc:Subject:Date;
	b=iKtSThPbHYp416U/l5WF4807YmM8m+nyQJgfbenS8/pwb+7aM86HPuxdHG6X2kUmT
	 kcW7fAamD4DsjJdbu/MWZhMu9sx6thS1Bd000bu3+uJnSQ6q2yPwPsM1uwBRNSiuIr
	 m2kOkp8iQBq9iI4AwyVI9s8lWKJd5QO1TcO7tOUltea/rPaBZxb+9BsOt7FfWo1uK5
	 0uVS1bdofMvO58JPdt3cRaSyrzyGCO0XOq9u3GVOErg5p3syrBq8FHm6N2oQx4vup7
	 vXnCtAqi0zn9yyub9p+AaF8yIesIRqa2NUKOT0sdRL10fyG5JENXSLsXISbxUjZhFn
	 wH+7xpE2a1CjQ==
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
Subject: [PATCH RESEND v2] mshv: add an ioctl to scrub partition state
Date: Mon, 14 Dec 2026 11:48:58 -0500
Message-ID: <20261214164858.861149-1-hamza@kernel.org>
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
 drivers/hv/mshv_root.h         |  4 ++-
 drivers/hv/mshv_root_hv_call.c | 11 ++++++
 drivers/hv/mshv_root_main.c    | 61 ++++++++++++++++++++++++++++++++--
 drivers/hv/mshv_trace.h        | 29 ++++++++++++----
 include/hyperv/hvgdk_mini.h    |  1 +
 include/hyperv/hvhdk.h         |  4 +++
 include/uapi/linux/mshv.h      | 11 ++++++
 7 files changed, 111 insertions(+), 10 deletions(-)

diff --git a/drivers/hv/mshv_root.h b/drivers/hv/mshv_root.h
index 1f086dcb7aa1..1ebd733b5be9 100644
--- a/drivers/hv/mshv_root.h
+++ b/drivers/hv/mshv_root.h
@@ -46,9 +46,10 @@ struct mshv_vp {
 		atomic64_t vp_signaled_count;
 		struct {
 			u64 intercept_suspend: 1;
+			u64 explicit_suspend: 1;
 			u64 root_sched_blocked: 1; /* root scheduler only */
 			u64 root_sched_dispatched: 1; /* root scheduler only */
-			u64 reserved: 61;
+			u64 reserved: 60;
 		} flags;
 		unsigned int kicked_by_hv;
 		wait_queue_head_t vp_suspend_queue;
@@ -279,6 +280,7 @@ int hv_call_create_partition(u64 flags,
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
index cc2cfce2aefd..21419bca2d53 100644
--- a/drivers/hv/mshv_root_main.c
+++ b/drivers/hv/mshv_root_main.c
@@ -570,14 +570,14 @@ static long mshv_run_vp_with_root_scheduler(struct mshv_vp *vp)
 				 * TODO: remove the warning once VP canceling
 				 *	 is supported
 				 */
-				WARN_ONCE(atomic64_read(&vp->run.vp_signaled_count),
+				WARN_ONCE(!vp->run.flags.explicit_suspend,
 					  "%s: vp#%d: unexpected explicit suspend\n",
 					  __func__, vp->vp_index);
 				/*
 				 * Need to clear explicit suspend before
 				 * dispatching.
 				 * Explicit suspend is either:
-				 * - set right after the first VP dispatch or
+				 * - set on VP creation or partition scrub, or
 				 * - set explicitly via hypercall
 				 * Since the latter case is not yet supported,
 				 * simply clear it here.
@@ -586,10 +586,13 @@ static long mshv_run_vp_with_root_scheduler(struct mshv_vp *vp)
 				if (ret)
 					break;
 
+				vp->run.flags.explicit_suspend = 0;
+
 				ret = mshv_vp_wait_for_hv_kick(vp);
 				if (ret)
 					break;
 			} else {
+				vp->run.flags.explicit_suspend = 0;
 				vp->run.flags.root_sched_blocked = 1;
 				ret = mshv_vp_wait_for_hv_kick(vp);
 				if (ret)
@@ -597,6 +600,7 @@ static long mshv_run_vp_with_root_scheduler(struct mshv_vp *vp)
 			}
 		} else {
 			/* HV_VP_DISPATCH_STATE_READY */
+			vp->run.flags.explicit_suspend = 0;
 			if (output.dispatch_event ==
 						HV_VP_DISPATCH_EVENT_INTERCEPT)
 				vp->run.flags.intercept_suspend = 1;
@@ -1133,6 +1137,7 @@ mshv_partition_ioctl_create_vp(struct mshv_partition *partition,
 	mutex_init(&vp->vp_mutex);
 	init_waitqueue_head(&vp->run.vp_suspend_queue);
 	atomic64_set(&vp->run.vp_signaled_count, 0);
+	vp->run.flags.explicit_suspend = 1;
 
 	vp->vp_index = args.vp_index;
 	vp->vp_intercept_msg_page = page_to_virt(intercept_msg_page);
@@ -1648,6 +1653,55 @@ mshv_partition_ioctl_initialize(struct mshv_partition *partition)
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
+		if (vp) {
+			vp->run.flags.intercept_suspend = 0;
+			vp->run.flags.explicit_suspend = 1;
+		}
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
@@ -1662,6 +1716,9 @@ mshv_partition_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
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

