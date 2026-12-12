Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079640;
	b=L0RMpeNFiNzfbvNBbMbmKfgrFgQ3KIQnp+TxjXo1QWNP6O0PvEH8g7QnaZwL2mANv+rL
	 RFYpQ7KqDNvkzgIhZMwhny3iTIPwdQWYbqoQM0Qv4OcAIkJlvP5SGNI68kG9giteBYYjS
	 N07S+b01oCfxnjk3hrpjKdQa6rnVidplEbm3ArC68N/9AUfm4pdpfTeR1IBkf7VHQhZXh
	 rd+jrwE0GpvwwdWNRVZyv6lfKTJ3U31Gcpl3v30Z/NW+JWi1Xd4cewr2cHKe5ASGSk8Fv
	 d6Gd6xa5M8QoA8L2GsOVJb3S9zxNJY8Hu7f1+w0o3V8pDysS4LgiuBP4+g04scCnDzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079640;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=n2C84K1nTK74hjhrTjKe9vvS4eCSQabNYqUVyQMYGfE=;
	b=Ke3Pxq4YxMJSRAL5BqHpsc0LrfcCJK2KZJr3179uT1h7ZrHgSkrDDiv6J23FHcNhvw1D
	 s5F9mOmcnnoX0xb8FOe5gqmMuSB4SrskxywhfQbJoU7nu4O73pgcQ6Tgu/oj5bZ9p0GW5
	 49yaq6sTx3tIFvbnHKkJEJ+V/YcJHPcmUXxav66np5I7G31UeicWdl1ddAHVHIRuZlmvn
	 74nNJSzET+cqmFWPaUgRoEq/FNrA61Hii4Qy3b5rugCYWrh3646d1df1qO1h/1zbchnf3
	 HBoEsCN7vEHOikFRWdgb/gPyvNZ5x0DTM7GeGZsgWeTu88jtAgbQDzuAZorrpefAvYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=pe7+DGJF;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F018606A31D;
	Sat, 12 Dec 2026 12:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F018606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=pe7+DGJF
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 2A4CF20B7167; Sat, 12 Dec 2026 04:47:15 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 2A4CF20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797079635;
	bh=n2C84K1nTK74hjhrTjKe9vvS4eCSQabNYqUVyQMYGfE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pe7+DGJFrMp+5kcHSlqnY47eAVeZZBBoUHaS1y8z9xKV3RUN/g/5j1mzVVbEkvrt4
	 zXW2nNadH0MjD3P5MYADsEJizN3TXNVWm6Gg7DORCi+F7EVzB+RBwb5khKXJh+xDFe
	 TX2UCsxkgL7lpa6a6JIo4KJnlya73cO8olcHrgPA=
From: Saurabh Sengar <ssengar@linux.microsoft.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
	Tony Luck <tony.luck@intel.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-edac@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	ssengar@microsoft.com,
	srivatsa@csail.mit.edu,
	jloeser@linux.microsoft.com,
	dwmw2@infradead.org,
	epetron@amazon.de,
	will@kernel.org,
	tatashin@kernel.org,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [RFC PATCH 1/7] cpu/hotplug: Add cpuhp_setup_state_parallel()
Date: Sat, 12 Dec 2026 04:46:09 -0800
Message-ID: <20261212124607.1623011-10-ssengar@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261212124607.1623011-9-ssengar@linux.microsoft.com>
References: <20261212124607.1623011-9-ssengar@linux.microsoft.com>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=18083; h=from:subject; bh=BtbZyeh6S+hm4NBK8LtIaXa09P7qx9ZG/KU2dVo2Ww4=; b=owGbwMvMwCEWLbPt5a+0zmWMp9WSGLJlnUQ3q8rNYJ7yXHVu/P+N7ipaB2w7ru0sbNu+9ccfdvUX rqEKHaUsDGIcDLJiiix9K7POdNT+Lw46NcsTZg4rE8gQBi5OAZjIJ3tGhrPH/vz++rXeq3LPyY1M/y 6ZmJjw6R57lKzZyX+9tfJY1XKGf8ofU5YbRoVOmDbXVPCZpkr+/X/q1p2OQgcs7kh7KBx7ygEA
X-Developer-Key: i=ssengar@linux.microsoft.com; a=openpgp; fpr=3F2932AC0DF7420672238910E09B0C5566708427
Content-Transfer-Encoding: 8bit

cpuhp_setup_state() invokes the startup callback of an ONLINE state on
each online CPU in turn. For each CPU, it wakes up the CPU's hotplug
thread, which runs the callback, and waits for the thread to finish
before moving on to the next CPU. When the state is set up after SMP
bringup, e.g. from a device initcall, the CPUs are already online, so
the time taken is the sum of the time the callback takes on each CPU
plus the overhead of waking up the thread and waiting for it. On
systems with hundreds of CPUs this adds up quickly, even though the
callbacks for different CPUs are often independent of each other and
could just as well run at the same time.

Add cpuhp_setup_state_parallel(), which behaves like cpuhp_setup_state()
except that while setting up the state, the startup callback runs in the
hotplug threads of several CPUs at the same time instead of one CPU
after the other. The max_active argument limits how many CPUs run the
callback at the same time, for callbacks that would mostly contend on a
common lock, such as callbacks that create sysfs files. With max_active
set to 0, there is no limit, and the callback is started on all the
online CPUs before any of them is waited for. The callback still runs
on the target CPU, so it can keep using per-CPU data and CPU registers,
but it must cope with running concurrently for different CPUs.

If the startup callback fails on a CPU, no more CPUs are started once
the failure is seen, and the callbacks that are still running are
waited for. The teardown callback is then invoked, one CPU at a time,
on all the CPUs where the startup callback succeeded. Unlike with
cpuhp_setup_state(), these can include CPUs numbered higher than the one
that failed. The error from the lowest numbered CPU that failed is
returned. Once the state is set up, CPU hotplug invokes the callbacks
as for any other state.

To support this, split cpuhp_invoke_ap_callback() into a part that starts
the callback in the hotplug thread and a part that waits for it, and move
the body of __cpuhp_setup_state_cpuslocked() into a static helper that
also takes the max_active argument. Also document the new function in
cpu_hotplug.rst.

Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
---
 Documentation/core-api/cpu_hotplug.rst |  15 ++
 include/linux/cpuhotplug.h             |   4 +
 kernel/cpu.c                           | 282 +++++++++++++++++++++----
 3 files changed, 265 insertions(+), 36 deletions(-)

diff --git a/Documentation/core-api/cpu_hotplug.rst b/Documentation/core-api/cpu_hotplug.rst
index f8b3f59a3d5f..19980f48e19a 100644
--- a/Documentation/core-api/cpu_hotplug.rst
+++ b/Documentation/core-api/cpu_hotplug.rst
@@ -372,6 +372,7 @@ The core code provides the following functions to setup a state:
 * cpuhp_setup_state_nocalls(state, name, startup, teardown)
 * cpuhp_setup_state_cpuslocked(state, name, startup, teardown)
 * cpuhp_setup_state_nocalls_cpuslocked(state, name, startup, teardown)
+* cpuhp_setup_state_parallel(state, name, startup, teardown, max_active)
 
 For cases where a driver or a subsystem has multiple instances and the same
 CPU hotplug state callbacks need to be invoked for each instance, the CPU
@@ -441,6 +442,20 @@ The functions differ in the way how the installed callbacks are treated:
     the callbacks for the state are not installed and in case of dynamic
     allocation the allocated state is freed.
 
+  * cpuhp_setup_state_parallel() is a variant for single-instance states in
+    the ONLINE section whose @startup callback can run for several CPUs at
+    the same time. During state setup, @startup is invoked in the hotplug
+    threads of all online CPUs which have reached @state without waiting
+    for each CPU in turn, with up to @max_active CPUs at once, or without
+    a limit if @max_active is 0. @startup still runs on the target CPU. If
+    it fails for CPU N, no more CPUs are started once the failure is seen,
+    the callbacks which are still running are waited for, and @teardown is
+    invoked one CPU at a time for all CPUs on which @startup succeeded,
+    which can include CPUs above N. If @startup fails on more than one CPU,
+    the error of the lowest numbered one is returned. During subsequent
+    runtime CPU hotplug operations and state removal, the callbacks are
+    invoked as usual.
+
 The state setup and the callback invocations are serialized against CPU
 hotplug operations. If the setup function has to be called from a CPU
 hotplug read locked region, then the _cpuslocked() variants have to be
diff --git a/include/linux/cpuhotplug.h b/include/linux/cpuhotplug.h
index 1b6dba159bb2..786ff9234ff8 100644
--- a/include/linux/cpuhotplug.h
+++ b/include/linux/cpuhotplug.h
@@ -249,6 +249,10 @@ int __cpuhp_setup_state_cpuslocked(enum cpuhp_state state, const char *name,
 				   int (*startup)(unsigned int cpu),
 				   int (*teardown)(unsigned int cpu),
 				   bool multi_instance);
+int cpuhp_setup_state_parallel(enum cpuhp_state state, const char *name,
+			       int (*startup)(unsigned int cpu),
+			       int (*teardown)(unsigned int cpu),
+			       unsigned int max_active);
 /**
  * cpuhp_setup_state - Setup hotplug state callbacks with calling the @startup
  *                     callback
diff --git a/kernel/cpu.c b/kernel/cpu.c
index e39245d9bffe..5d3a51874bcf 100644
--- a/kernel/cpu.c
+++ b/kernel/cpu.c
@@ -762,11 +762,11 @@ cpuhp_reset_state(int cpu, struct cpuhp_cpu_state *st,
 		set_cpu_dying(cpu, !bringup);
 }
 
-/* Regular hotplug invocation of the AP hotplug thread */
-static void __cpuhp_kick_ap(struct cpuhp_cpu_state *st)
+/* Wake the AP hotplug thread, returns false if there is nothing to do */
+static bool cpuhp_kick_ap_nowait(struct cpuhp_cpu_state *st)
 {
 	if (!st->single && st->state == st->target)
-		return;
+		return false;
 
 	st->result = 0;
 	/*
@@ -776,7 +776,14 @@ static void __cpuhp_kick_ap(struct cpuhp_cpu_state *st)
 	smp_mb();
 	st->should_run = true;
 	wake_up_process(st->thread);
-	wait_for_ap_thread(st, st->bringup);
+	return true;
+}
+
+/* Regular hotplug invocation of the AP hotplug thread */
+static void __cpuhp_kick_ap(struct cpuhp_cpu_state *st)
+{
+	if (cpuhp_kick_ap_nowait(st))
+		wait_for_ap_thread(st, st->bringup);
 }
 
 static int cpuhp_kick_ap(int cpu, struct cpuhp_cpu_state *st,
@@ -1127,30 +1134,14 @@ static void cpuhp_thread_fun(unsigned int cpu)
 		complete_ap_thread(st, bringup);
 }
 
-/* Invoke a single callback on a remote cpu */
-static int
-cpuhp_invoke_ap_callback(int cpu, enum cpuhp_state state, bool bringup,
-			 struct hlist_node *node)
+/*
+ * Start a single callback in the hotplug thread of a CPU, without waiting
+ * for it. Has to be followed by cpuhp_invoke_ap_callback_finish().
+ */
+static void cpuhp_invoke_ap_callback_start(struct cpuhp_cpu_state *st,
+					   enum cpuhp_state state, bool bringup,
+					   struct hlist_node *node)
 {
-	struct cpuhp_cpu_state *st = per_cpu_ptr(&cpuhp_state, cpu);
-	int ret;
-
-	if (!cpu_online(cpu))
-		return 0;
-
-	cpuhp_lock_acquire(false);
-	cpuhp_lock_release(false);
-
-	cpuhp_lock_acquire(true);
-	cpuhp_lock_release(true);
-
-	/*
-	 * If we are up and running, use the hotplug thread. For early calls
-	 * we invoke the thread function directly.
-	 */
-	if (!st->thread)
-		return cpuhp_invoke_callback(cpu, state, bringup, node, NULL);
-
 	st->rollback = false;
 	st->last = NULL;
 
@@ -1159,14 +1150,23 @@ cpuhp_invoke_ap_callback(int cpu, enum cpuhp_state state, bool bringup,
 	st->cb_state = state;
 	st->single = true;
 
-	__cpuhp_kick_ap(st);
+	cpuhp_kick_ap_nowait(st);
+}
+
+/* Wait for a callback started by cpuhp_invoke_ap_callback_start() */
+static int cpuhp_invoke_ap_callback_finish(struct cpuhp_cpu_state *st)
+{
+	int ret;
+
+	wait_for_ap_thread(st, st->bringup);
 
 	/*
 	 * If we failed and did a partial, do a rollback.
 	 */
-	if ((ret = st->result) && st->last) {
+	ret = st->result;
+	if (ret && st->last) {
 		st->rollback = true;
-		st->bringup = !bringup;
+		st->bringup = !st->bringup;
 
 		__cpuhp_kick_ap(st);
 	}
@@ -1179,6 +1179,33 @@ cpuhp_invoke_ap_callback(int cpu, enum cpuhp_state state, bool bringup,
 	return ret;
 }
 
+/* Invoke a single callback on a remote cpu */
+static int
+cpuhp_invoke_ap_callback(int cpu, enum cpuhp_state state, bool bringup,
+			 struct hlist_node *node)
+{
+	struct cpuhp_cpu_state *st = per_cpu_ptr(&cpuhp_state, cpu);
+
+	if (!cpu_online(cpu))
+		return 0;
+
+	cpuhp_lock_acquire(false);
+	cpuhp_lock_release(false);
+
+	cpuhp_lock_acquire(true);
+	cpuhp_lock_release(true);
+
+	/*
+	 * If we are up and running, use the hotplug thread. For early calls
+	 * we invoke the thread function directly.
+	 */
+	if (!st->thread)
+		return cpuhp_invoke_callback(cpu, state, bringup, node, NULL);
+
+	cpuhp_invoke_ap_callback_start(st, state, bringup, node);
+	return cpuhp_invoke_ap_callback_finish(st);
+}
+
 static int cpuhp_kick_ap_work(unsigned int cpu)
 {
 	struct cpuhp_cpu_state *st = per_cpu_ptr(&cpuhp_state, cpu);
@@ -2389,6 +2416,110 @@ static void cpuhp_rollback_install(int failedcpu, enum cpuhp_state state,
 	}
 }
 
+#ifdef CONFIG_SMP
+/* Return the next online CPU after @cpu which has reached @state */
+static int cpuhp_next_cpu(int cpu, enum cpuhp_state state)
+{
+	while ((cpu = cpumask_next(cpu, cpu_online_mask)) < nr_cpu_ids) {
+		if (per_cpu_ptr(&cpuhp_state, cpu)->state >= state)
+			break;
+	}
+	return cpu;
+}
+
+#define for_each_cpuhp_cpu(cpu, state)					\
+	for ((cpu) = cpuhp_next_cpu(-1, (state)); (cpu) < nr_cpu_ids;	\
+	     (cpu) = cpuhp_next_cpu((cpu), (state)))
+
+/*
+ * The startup callback of @state can be invoked in parallel if more than
+ * one CPU has reached @state and all of them have their hotplug thread.
+ */
+static bool cpuhp_can_invoke_parallel(enum cpuhp_state state)
+{
+	unsigned int nr = 0;
+	int cpu;
+
+	for_each_cpuhp_cpu(cpu, state) {
+		if (!per_cpu_ptr(&cpuhp_state, cpu)->thread)
+			return false;
+		nr++;
+	}
+	return nr > 1;
+}
+
+/*
+ * Invoke the startup callback of @state in the hotplug threads of all CPUs
+ * which have reached @state, with up to @max_active of them in flight. The
+ * callbacks are started and reaped in CPU order. Once one is found to have
+ * failed, no further ones are started and the CPUs on which the callback
+ * succeeded are torn down again. Returns the error of the lowest numbered
+ * CPU which failed.
+ *
+ * The state is single-instance, so there is no partial rollback on the
+ * AP and st->result keeps the result of the startup callback.
+ */
+static int cpuhp_invoke_parallel(enum cpuhp_state state,
+				 unsigned int max_active)
+{
+	int cpu, wait_cpu, last_cpu = -1, ret = 0, err;
+	unsigned int active = 0;
+	struct cpuhp_cpu_state *st;
+
+	cpuhp_lock_acquire(false);
+	cpuhp_lock_release(false);
+
+	cpuhp_lock_acquire(true);
+	cpuhp_lock_release(true);
+
+	wait_cpu = cpuhp_next_cpu(-1, state);
+	for_each_cpuhp_cpu(cpu, state) {
+		if (active == max_active) {
+			st = per_cpu_ptr(&cpuhp_state, wait_cpu);
+			ret = cpuhp_invoke_ap_callback_finish(st);
+			wait_cpu = cpuhp_next_cpu(wait_cpu, state);
+			active--;
+			if (ret)
+				break;
+		}
+		st = per_cpu_ptr(&cpuhp_state, cpu);
+		cpuhp_invoke_ap_callback_start(st, state, true, NULL);
+		last_cpu = cpu;
+		active++;
+	}
+
+	for (; active; active--) {
+		st = per_cpu_ptr(&cpuhp_state, wait_cpu);
+		err = cpuhp_invoke_ap_callback_finish(st);
+		if (!ret)
+			ret = err;
+		wait_cpu = cpuhp_next_cpu(wait_cpu, state);
+	}
+
+	if (!ret || !cpuhp_get_teardown_cb(state))
+		return ret;
+
+	for_each_cpuhp_cpu(cpu, state) {
+		if (cpu > last_cpu)
+			break;
+		if (!per_cpu_ptr(&cpuhp_state, cpu)->result)
+			cpuhp_issue_call(cpu, state, false, NULL);
+	}
+	return ret;
+}
+#else
+static inline bool cpuhp_can_invoke_parallel(enum cpuhp_state state)
+{
+	return false;
+}
+
+static inline int cpuhp_invoke_parallel(enum cpuhp_state state,
+					unsigned int max_active)
+{
+	return 0;
+}
+#endif
+
 int __cpuhp_state_add_instance_cpuslocked(enum cpuhp_state state,
 					  struct hlist_node *node,
 					  bool invoke)
@@ -2447,7 +2578,7 @@ int __cpuhp_state_add_instance(enum cpuhp_state state, struct hlist_node *node,
 EXPORT_SYMBOL_GPL(__cpuhp_state_add_instance);
 
 /**
- * __cpuhp_setup_state_cpuslocked - Setup the callbacks for an hotplug machine state
+ * __cpuhp_setup_state_mode_cpuslocked - Setup the callbacks for an hotplug machine state
  * @state:		The state to setup
  * @name:		Name of the step
  * @invoke:		If true, the startup function is invoked for cpus where
@@ -2456,6 +2587,8 @@ EXPORT_SYMBOL_GPL(__cpuhp_state_add_instance);
  * @teardown:		teardown callback function
  * @multi_instance:	State is set up for multiple instances which get
  *			added afterwards.
+ * @max_active:		If not 0, invoke the startup callback of an ONLINE state
+ *			in the hotplug threads of up to @max_active CPUs at once
  *
  * The caller needs to hold cpus read locked while calling this function.
  * Return:
@@ -2464,11 +2597,13 @@ EXPORT_SYMBOL_GPL(__cpuhp_state_add_instance);
  *      0 for all other states
  *   On failure: proper (negative) error code
  */
-int __cpuhp_setup_state_cpuslocked(enum cpuhp_state state,
-				   const char *name, bool invoke,
-				   int (*startup)(unsigned int cpu),
-				   int (*teardown)(unsigned int cpu),
-				   bool multi_instance)
+static int
+__cpuhp_setup_state_mode_cpuslocked(enum cpuhp_state state, const char *name,
+				    bool invoke,
+				    int (*startup)(unsigned int cpu),
+				    int (*teardown)(unsigned int cpu),
+				    bool multi_instance,
+				    unsigned int max_active)
 {
 	int cpu, ret = 0;
 	bool dynstate;
@@ -2478,6 +2613,9 @@ int __cpuhp_setup_state_cpuslocked(enum cpuhp_state state,
 	if (cpuhp_cb_check(state) || !name)
 		return -EINVAL;
 
+	if (max_active && (multi_instance || state <= CPUHP_AP_ONLINE))
+		return -EINVAL;
+
 	mutex_lock(&cpuhp_state_mutex);
 
 	ret = cpuhp_store_callbacks(state, name, startup, teardown,
@@ -2492,6 +2630,13 @@ int __cpuhp_setup_state_cpuslocked(enum cpuhp_state state,
 	if (ret || !invoke || !startup)
 		goto out;
 
+	if (max_active && cpuhp_can_invoke_parallel(state)) {
+		ret = cpuhp_invoke_parallel(state, max_active);
+		if (ret)
+			cpuhp_store_callbacks(state, NULL, NULL, NULL, false);
+		goto out;
+	}
+
 	/*
 	 * Try to call the startup callback for each present cpu
 	 * depending on the hotplug state of the cpu.
@@ -2521,6 +2666,16 @@ int __cpuhp_setup_state_cpuslocked(enum cpuhp_state state,
 		return state;
 	return ret;
 }
+
+int __cpuhp_setup_state_cpuslocked(enum cpuhp_state state,
+				   const char *name, bool invoke,
+				   int (*startup)(unsigned int cpu),
+				   int (*teardown)(unsigned int cpu),
+				   bool multi_instance)
+{
+	return __cpuhp_setup_state_mode_cpuslocked(state, name, invoke, startup,
+						   teardown, multi_instance, 0);
+}
 EXPORT_SYMBOL(__cpuhp_setup_state_cpuslocked);
 
 int __cpuhp_setup_state(enum cpuhp_state state,
@@ -2539,6 +2694,61 @@ int __cpuhp_setup_state(enum cpuhp_state state,
 }
 EXPORT_SYMBOL(__cpuhp_setup_state);
 
+/**
+ * cpuhp_setup_state_parallel - Setup ONLINE hotplug state callbacks and invoke
+ *				@startup on the online CPUs in parallel
+ * @state:	The ONLINE state for which the calls are installed
+ * @name:	Name of the callback (will be used in debug output)
+ * @startup:	startup callback function or NULL if not required
+ * @teardown:	teardown callback function or NULL if not required
+ * @max_active:	Maximum number of CPUs running @startup at the same time,
+ *		0 for no limit
+ *
+ * Like cpuhp_setup_state(), but while the state is set up, @startup runs
+ * at the same time in the hotplug threads of several of the online CPUs
+ * which have reached @state, instead of one CPU after the other. @startup
+ * still runs on the target CPU, but it has to cope with running
+ * concurrently for other CPUs. @max_active limits the concurrency for
+ * callbacks which contend on a common lock, e.g. when they create sysfs
+ * files.
+ *
+ * If @startup fails on a CPU, no more CPUs are started once the failure is
+ * seen, and the callbacks which are still running are waited for. Then
+ * @teardown is invoked, one CPU at a time, for all the CPUs on which
+ * @startup succeeded. Unlike with cpuhp_setup_state(), these can include
+ * CPUs numbered higher than the one which failed. The error of the lowest
+ * numbered CPU which failed is returned. As usual, a failing @startup has
+ * to clean up after itself.
+ *
+ * If fewer than two CPUs have reached @state, or before the hotplug threads
+ * are running, @startup is invoked one CPU after the other. Subsequent CPU
+ * hotplug operations and the removal of the state invoke the callbacks as
+ * usual.
+ *
+ * Only for single-instance states.
+ *
+ * Context: Process context. The caller must not hold cpu_hotplug_lock.
+ * Return:
+ *   On success: Positive state number if @state is CPUHP_AP_ONLINE_DYN;
+ *               0 for all other ONLINE states
+ *   On failure: proper (negative) error code
+ */
+int cpuhp_setup_state_parallel(enum cpuhp_state state, const char *name,
+			       int (*startup)(unsigned int cpu),
+			       int (*teardown)(unsigned int cpu),
+			       unsigned int max_active)
+{
+	int ret;
+
+	cpus_read_lock();
+	ret = __cpuhp_setup_state_mode_cpuslocked(state, name, true, startup,
+						  teardown, false,
+						  max_active ?: UINT_MAX);
+	cpus_read_unlock();
+	return ret;
+}
+EXPORT_SYMBOL_GPL(cpuhp_setup_state_parallel);
+
 int __cpuhp_state_remove_instance(enum cpuhp_state state,
 				  struct hlist_node *node, bool invoke)
 {
-- 
2.43.0

