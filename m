Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079588;
	b=lGoSQAy6ONRqH5IjLxBwLe5lbgvkTbvGVfzCqA4jsgSvaRl/6ytqx53ydIYVpJ92ipdf
	 mYNwBGb8x3xlX8Kb2X33W7GXFiKyxgtDvn06mBwpZ/yZ50JJQwMqL+11sQLh1bGiu5uG1
	 QyC7pAyJFIATgvjmCZIi8HBmeXx+wQUHLWILOqmip16HVjzFsBVkaRvYe4cJf532eIFvL
	 +8DfkeQH+85Taqj9zKmybViZUUBnbe86SJ5IXfBODAUHUeveWc1R8b5Z9tCvJUHyiZigO
	 StNMeW8p4XhL0Pb9FnyHE5PrnRbeRqlZ4iaefHYk+1kiO3L96ATJWRRUcJwD4ZYF6NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079588;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=bYvROxE/a6XqO+pCE7zBRjgAdzRPCIMudT1bsLurEUA=;
	b=JveNXiaf0S241KtWdeSHbUYyczJ5RYIUKvkozjuT5V2YACHNSTBcrhAyqp5DDjI10i/I
	 VL4yLb1dHdWKTsxd/TJSBJ9aKGafn0D+oXJy2r4kLhJwkaGIMJiGswavpiSTlJjG1EQF6
	 J5GFHbpnYQpmV8as0YdTZ13Q21+v8RL1UMFGn9EQdJW+ms+j9ymps6XSeD+OaruMinPL7
	 6lzvu5HXnArV0ENcNewFWuurXgS62J3QXkFQV3zyB0vgM6SeDPCpyIUz2lJIzwQqKEg5E
	 l61bHMkzMd+TThfujMrhcOkYKqt8MJekUdUEsQRfowJpo891homQG+/wYUpgl34qaMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=o0ob0Ex6;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98B16606A325;
	Sat, 12 Dec 2026 12:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98B16606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=o0ob0Ex6
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 780CE20B7167; Sat, 12 Dec 2026 04:46:22 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 780CE20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797079582;
	bh=bYvROxE/a6XqO+pCE7zBRjgAdzRPCIMudT1bsLurEUA=;
	h=From:To:Cc:Subject:Date:From;
	b=o0ob0Ex6VxFvIiLsDtOtfxpR35gowpH5U8QBknL7pUanKCz2RdCra1v3dWMFlzwh0
	 nvW+vT24KQzs6MI6FosFQpxjKoIRTYqeRdw1X0Q945EnNovQAupAVg+mdkPgOOi0MJ
	 6YKnii6mCv5rImdwzf5mNBzud4IVz9waMAD/+5EM=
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
Subject: [RFC PATCH 0/7] cpu/hotplug: Run ONLINE startup callbacks in parallel
Date: Sat, 12 Dec 2026 04:46:08 -0800
Message-ID: <20261212124607.1623011-9-ssengar@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7234; h=from:subject; bh=3K28tS1M85MedYMp80xeLumYASqhY1Nn3vr/c3C24zw=; b=owGbwMvMwCEWLbPt5a+0zmWMp9WSGLJlnQRMPCeFMRf9Smk04frWNOsiryCr988LHW/fbzVOvKPb 6eDfUcrCIMbBICumyNK3MutMR+3/4qBTszxh5rAygQxh4OIUgIlMPMDwv+jef94El1ibHzm/Jk4pDv bc8SdC75iTcvrFo2wHixlj9Rj+2VVdcbmpmJ3ENW/6/sOyMyZHqqmzcMh/m/GL/dqnEzIbmQA=
X-Developer-Key: i=ssengar@linux.microsoft.com; a=openpgp; fpr=3F2932AC0DF7420672238910E09B0C5566708427
Content-Transfer-Encoding: 8bit

When a state in the ONLINE section is set up with cpuhp_setup_state()
after SMP bringup, e.g. from an initcall, the startup callback is
invoked for one online CPU after the other, each time in the target
CPU's hotplug thread. On systems with hundreds of CPUs this can add up
to hundreds of milliseconds at boot, even though the invocations for
different CPUs are often independent of each other.

Drivers can avoid this on their own, and the Hyper-V VMBus driver does
so today: it runs hv_synic_init() on all online CPUs at once with its
own per-CPU work items, and then registers the hotplug state with
cpuhp_setup_state_nocalls_cpuslocked(). Doing this in the CPU hotplug
core instead has a few advantages. The callback runs in the hotplug
thread of the target CPU, the same as when a CPU comes online later,
rather than in a kworker. The number of CPUs running it at the same
time can be limited where that helps. And the error handling is done
in one place rather than in each driver.

Patch 1 adds cpuhp_setup_state_parallel(). While setting up the state,
it starts the startup callback in the hotplug threads of all online
CPUs that have reached the state, which are the CPUs cpuhp_setup_state()
would invoke it on, without waiting for each CPU in turn. A max_active
argument limits how many CPUs run the callback at the same time. If
the callback fails on a CPU, no more CPUs are started once the failure
is seen, the callbacks that are still running are waited for, the
teardown callback is invoked on the CPUs where the startup callback
succeeded, and the error from the lowest numbered CPU that failed is
returned. CPU hotplug operations and state removal are not changed.

Patches 3 and 6 limit the concurrency to four CPUs. In a test module
that created a similar sysfs layout for 640 CPUs, four threads were
about 1.7 to 1.9 times faster than one, eight were no faster than four,
and 32 were about as slow as one. Most of the extra time was spent
waiting for kernfs_rwsem. Four is meant as a conservative limit rather
than a tuned one, and I'm happy to change it if there is a better way
to choose it. Patches 2, 4 and 7 don't set a limit, as their callbacks
create at most one sysfs file per CPU.

Patch 5 makes sure that the AMD L3 attribute group of the cache devices
no longer changes once it is handed out, which patch 6 relies on.

Patch 7 converts the VMBus driver to the new function. This replaces
the open-coded version and avoids leaving the SynIC enabled when
registering the hotplug state fails, but doesn't change the boot time.

Results on a 640 vCPU Hyper-V guest (AMD EPYC 9965, SMT2, 10 NUMA
nodes) with a v7.3 based kernel, mean of 3 boots each. The
instrumentation used only reports initcalls that take 10 ms or
more:

                                    before     after
  amd_postcore_init()               ~38 ms    <10 ms
  register_cpu_capacity_sysctl()    ~56 ms    <10 ms
  mcheck_init_device()              ~91 ms    ~40 ms
  cacheinfo_sysfs_init()           ~303 ms   ~228 ms
  do_initcalls()                  ~1689 ms  ~1494 ms

Overall, the series reduces the time spent in do_initcalls() by
~195 ms, or about 11.5%.

An earlier version of patch 6 deferred updating the per-CPU data slice
size and the scheduler's LLC size until all the CPUs were set up, which
made cacheinfo_sysfs_init() about additional 54 ms faster than this
version in my tests, but I went with the simpler locking for now.

On the same guest, the series was boot tested on top of tip/master
with CONFIG_PROVE_LOCKING=y, CONFIG_PROVE_RAW_LOCK_NESTING=y,
CONFIG_PROVE_RCU=y and CONFIG_DEBUG_ATOMIC_SLEEP=y, and with the VMBus
driver built in for patch 7. The cacheinfo in sysfs was the same as
with the v7.3 based kernel without the patches, also after taking a
few CPUs offline and back online. Nothing was reported, and lockdep
was still active at the end.

With the same debug options, a test module, not part of this series,
was run on a v7.3 based kernel with an earlier version of the series
that has the same patch 1. The module sets up a dynamic ONLINE state
with cpuhp_setup_state_parallel() on all 640 CPUs, with startup
callbacks that sleep for up to 300 ms and fail on selected CPUs:

  - Each startup callback ran once, in the hotplug thread of its CPU,
    and no more than max_active of them ran at the same time. Taking a
    CPU offline and back online afterwards invoked the teardown and
    startup callbacks once each.
  - The startup callback on CPU 320 failed while those on 319 other
    CPUs were still running. The error was returned, all the other
    startup callbacks returned before the first teardown callback was
    invoked, and the teardown callback was invoked exactly on the 639
    CPUs where the startup callback had succeeded.
  - With max_active set to 4, no more CPUs were started once the
    failure was seen, also when it was the first CPU that failed. The
    teardown callback was again invoked only where the startup
    callback had succeeded.
  - With the startup callback failing on two CPUs, the error from the
    lower numbered CPU was returned, even though the other one failed
    first.
  - After a failed setup, taking a CPU offline and back online didn't
    invoke the callbacks.
  - With a startup callback that only sleeps for 1 ms, setting up the
    state took 895 ms with cpuhp_setup_state(), 230 ms with
    cpuhp_setup_state_parallel() and max_active set to 4, and 5 ms
    without a limit.

Nothing was reported there either, and lockdep was still active at
the end.

The guest has no MCA threshold banks and no AMD northbridges, so the
threshold bank setup in patch 3 and the AMD L3 attribute group
handling in patches 5 and 6 have not been tested.

The series is based on tip/master and also applies to v7.4-rc6.

I'm sending this as an RFC to get feedback on the approach, mainly on
whether a parallel variant of cpuhp_setup_state() is acceptable, and
whether max_active is the right way to limit the concurrency.

Saurabh Sengar (7):
  cpu/hotplug: Add cpuhp_setup_state_parallel()
  x86/PCI: Enable IO ECS on all CPUs in parallel
  x86/mce: Set up the online hotplug state on several CPUs at once
  topology: Add the cpu_capacity attribute on all CPUs at once
  x86/cacheinfo: Don't return the AMD L3 attribute group before it is
    set up
  cacheinfo: Set up the online hotplug state on several CPUs at once
  Drivers: hv: vmbus: Use cpuhp_setup_state_parallel()

 Documentation/core-api/cpu_hotplug.rst  |  15 ++
 arch/x86/kernel/cpu/amd_cache_disable.c |   3 +
 arch/x86/kernel/cpu/mce/amd.c           |  12 +
 arch/x86/kernel/cpu/mce/core.c          |   8 +-
 arch/x86/pci/amd_bus.c                  |   5 +-
 drivers/base/cacheinfo.c                |  45 +++-
 drivers/base/topology.c                 |   6 +-
 drivers/hv/vmbus_drv.c                  |  39 +---
 include/linux/cpuhotplug.h              |   4 +
 kernel/cpu.c                            | 282 +++++++++++++++++++++---
 10 files changed, 331 insertions(+), 88 deletions(-)


base-commit: 0a6b0352b5e3c35c4267b7956f044decbb47647a
-- 
2.43.0

