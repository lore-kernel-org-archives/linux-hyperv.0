Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079645;
	b=f5PsRpP9YPkqJBKy1eQM6zCrf6maiv2SvdITBR7BVwFet4NFchUMRPkOYsZ/7i75L8zZ
	 z84PjohcCcIxikklyxOhNgiRPzcDY6bad41kVCtRoVYQICpHjK6iCvH560cWmZ8OIPdz9
	 sJ2caJgGhJwG8qkpc7S/lsyhVhmM42XyoJat2wRsmTOF6kicfFfpccaf+Bgc2r5eE8uSS
	 S/C9RyRVQYzg7uJqpb5fZnbc8aMyrEmCI5kCZNHKTGwO3WO+BXK63a8B/20dBfQ7Mytke
	 c2kG6+P/LidVmuxKCBmiEIr5RTIeyLS38oCoq/PwhNN/Wn8lGcU4x9TSrwcIoAcGS+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079645;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=vSXVaHPp3U1xpu1PUWLUFty98Rkdx7YxkC071S2feOE=;
	b=VWqxn32yrsl1Cj6a/djSHZiyysIE9kMet4x5rkpKSsdtTjjuc2LugK6aklfu8srSRJhG
	 yZlEPxwmpTtxjL9o0BoMFB0EGpA9fQc9oIr4ODbmVWhRxzDFXmaHqpjTjm9r8nbk/8jfu
	 3U+7UgO+VVoZ9+0/02dfFFW1ZJHIinHNP+S9GjxMMBs++Ftb/V3vN4piaNgrjrfV0sjxg
	 LT6tcgRho+j06zgW5XZl7Q1nT12lMISZVax4oxtngenTabhGb3c8uRsJVNKJFw7qz5Lrx
	 xgIVUzaeUEa8sHPzZo9IJZLUuPVKSuns9MRu776C2yUYrTFydrPeaQOU6g9dHBPD0Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="DF2vOy/Q";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11CB160A2600;
	Sat, 12 Dec 2026 12:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11CB160A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=DF2vOy/Q
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 52AEF20B7175; Sat, 12 Dec 2026 04:47:20 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 52AEF20B7175
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797079640;
	bh=vSXVaHPp3U1xpu1PUWLUFty98Rkdx7YxkC071S2feOE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DF2vOy/QX4rfItgkId7d9nLNlasTddMIYRGoxJTMh0yEwY53XtRPwJROc8S5zu3c9
	 r/j6F6HeeKvphL9PJHxmQZNjpLDWfhSZNuj8uOTOxONces5jh/zDsYStVhw5I07Zep
	 GjXF/YFDK/FOXRR8No5cRnYqOAvTdlagdzndWrHA=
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
Subject: [RFC PATCH 6/7] cacheinfo: Set up the online hotplug state on several CPUs at once
Date: Sat, 12 Dec 2026 04:46:14 -0800
Message-ID: <20261212124607.1623011-15-ssengar@linux.microsoft.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4887; h=from:subject; bh=ekbsdoiBlVDqISOSw6KLYcg/cAQpn7z4VFpYY6p/fVU=; b=owGbwMvMwCEWLbPt5a+0zmWMp9WSGLJlnaR0d39n5WMPCjfou+VcsOv1iQ2nDawEZM/OreVWOsH/ W022o5SFQYyDQVZMkaVvZdaZjtr/xUGnZnnCzGFlAhnCwMUpABP5GszIcKH99FzbhFI9P7tTEuZL1n zWVGyuXXE9snr+9QWKm24EX2D4X7CIK+zkWZ69G91/seVofjcx3/W69uu2hGCGqFWpb/3rGAA=
X-Developer-Key: i=ssengar@linux.microsoft.com; a=openpgp; fpr=3F2932AC0DF7420672238910E09B0C5566708427
Content-Transfer-Encoding: 8bit

cacheinfo_sysfs_init() sets up the hotplug state whose startup callback
detects the cache attributes of a CPU and creates the CPU's cache
devices in sysfs. While setting up the state, the callback runs in the
hotplug thread of each online CPU in turn, which takes about 300 ms in a
VM with 640 vCPUs.

Use cpuhp_setup_state_parallel() to run the callback for several CPUs
at the same time. Detecting the cache attributes still has to be done
one CPU at a time, though. cache_shared_cpu_map_setup() walks and
updates the cacheinfo of the other online CPUs, and
init_level_allocate_ci() may free and reallocate the cacheinfo of a CPU
while another CPU walks it. The architecture code can do the same. On
x86, for example, populate_cache_leaves() also sets up the
shared_cpu_maps of the other CPUs sharing a cache. So add a mutex that
serializes detecting the cache attributes, and freeing them when
creating the devices fails.

cache_get_priv_group() may set up the private attribute group the first
time it's called, as x86 does for the AMD L3 cache, so take the mutex in
cache_get_attribute_groups() as well.

When a CPU comes online, cacheinfo_cpu_online() also updates the per-CPU
data slice size and the scheduler's LLC size of all the CPUs that share
its LLC. That reads the cacheinfo of those CPUs, and some of them may be
detecting their cache attributes at the same time, so do the update
under the mutex too.

That leaves creating the cache devices as the only part that really runs
in parallel. Creating the sysfs files takes kernfs_rwsem for writing, so
running the callback on many CPUs at once mostly adds contention on that
lock. Limit it to four CPUs at a time, which is meant as a conservative
value rather than one tuned for a particular machine.

Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
---
 drivers/base/cacheinfo.c | 45 +++++++++++++++++++++++++++++-----------
 1 file changed, 33 insertions(+), 12 deletions(-)

diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
index eb8a907f6d50..6a7b8b209732 100644
--- a/drivers/base/cacheinfo.c
+++ b/drivers/base/cacheinfo.c
@@ -681,6 +681,16 @@ static DEFINE_PER_CPU(struct device *, ci_cache_dev);
 
 static cpumask_t cache_dev_map;
 
+/*
+ * cacheinfo_sysfs_init() sets up the CPUs online at boot in parallel.
+ * Detecting or freeing the cache attributes of a CPU, and updating the
+ * per-CPU LLC data of the CPUs sharing its LLC, walk and update the
+ * cacheinfo of other CPUs, so cacheinfo_cpu_online() does those under
+ * this lock. It also serializes cache_get_priv_group(), which may set up
+ * the private attribute group the first time it's called.
+ */
+static DEFINE_MUTEX(cacheinfo_lock);
+
 /* pointer to array of devices for cpuX/cache/indexY */
 static DEFINE_PER_CPU(struct device **, ci_index_dev);
 #define per_cpu_index_dev(cpu)	(per_cpu(ci_index_dev, cpu))
@@ -880,9 +890,10 @@ __weak cache_get_priv_group(struct cacheinfo *this_leaf)
 static const struct attribute_group **
 cache_get_attribute_groups(struct cacheinfo *this_leaf)
 {
-	const struct attribute_group *priv_group =
-			cache_get_priv_group(this_leaf);
+	const struct attribute_group *priv_group;
 
+	guard(mutex)(&cacheinfo_lock);
+	priv_group = cache_get_priv_group(this_leaf);
 	if (!priv_group)
 		return cache_default_groups;
 
@@ -1049,21 +1060,25 @@ static void update_per_cpu_data_slice_size(bool cpu_online, unsigned int cpu,
 
 static int cacheinfo_cpu_online(unsigned int cpu)
 {
-	int rc = detect_cache_attributes(cpu);
+	int rc;
 	cpumask_t *cpu_map;
 
+	mutex_lock(&cacheinfo_lock);
+	rc = detect_cache_attributes(cpu);
+	mutex_unlock(&cacheinfo_lock);
 	if (rc)
 		return rc;
+
 	rc = cache_add_dev(cpu);
-	if (rc)
-		goto err;
-	if (cpu_map_shared_cache(true, cpu, &cpu_map)) {
+
+	mutex_lock(&cacheinfo_lock);
+	if (rc) {
+		free_cache_attributes(cpu);
+	} else if (cpu_map_shared_cache(true, cpu, &cpu_map)) {
 		update_per_cpu_data_slice_size(true, cpu, cpu_map);
 		sched_update_llc_bytes(cpu_map);
 	}
-	return 0;
-err:
-	free_cache_attributes(cpu);
+	mutex_unlock(&cacheinfo_lock);
 	return rc;
 }
 
@@ -1087,8 +1102,14 @@ static int cacheinfo_cpu_pre_down(unsigned int cpu)
 
 static int __init cacheinfo_sysfs_init(void)
 {
-	return cpuhp_setup_state(CPUHP_AP_BASE_CACHEINFO_ONLINE,
-				 "base/cacheinfo:online",
-				 cacheinfo_cpu_online, cacheinfo_cpu_pre_down);
+	/*
+	 * Only creating the cache devices really runs in parallel, and that
+	 * takes kernfs_rwsem, so more than a few CPUs at once mostly add
+	 * contention.
+	 */
+	return cpuhp_setup_state_parallel(CPUHP_AP_BASE_CACHEINFO_ONLINE,
+					  "base/cacheinfo:online",
+					  cacheinfo_cpu_online,
+					  cacheinfo_cpu_pre_down, 4);
 }
 device_initcall(cacheinfo_sysfs_init);
-- 
2.43.0

