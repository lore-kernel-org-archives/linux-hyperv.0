Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079642;
	b=I7ZtzW7PhJEraRZ6eXHGIDUpptcaH82ZZ4CkZ97f5/PuFU88YmapYJeDY1So/oH2oQ74
	 I2gWiGxkqy+FNB64V+nkx3UL4hyL7rCLip+aBAgTtIKwxf+42K6ciMMD2vQ1USaHvkIfZ
	 HQApMS4OpL1hRIvxmOH1Hzc9kYavBvubvIPK6jjGn4jmZ13n1QUqcK7IUABLuYsjf1Ygk
	 GmmOEeFya7eZkt0P2VwRCsPgJ52Q6di+A39C2+Sck3I0OF/fzn5gQieZE8YwzpT7W1SBR
	 5KmiKw3+rpJnbMyuAjo5ublJYBXkkPu0rNDyFURN60ReDouSSE+v4xzBwDfAbJNBr/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079642;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=GZj/+k5GyzFbyb4GnlsvoazPapnSbdZu8k4UwsC3XQo=;
	b=at/AnbTDvPO8kb/UBempUBygqgxktmFKOLDVkqLJZ4l5cqB23wttfSYH8yppY9Ylg/xl
	 4X8P+MwSw1DO2rmNCKTqllSckRYMjBPKAmcHVGLeae4GuJog0qwQTST3Wq4IqWTE7PxMD
	 GtJVSVk56uritHSEtsuH31aSlvEf1EXb9Xu1gMwz/oInamVIOd1NG+r5ysbamM8Jr08dt
	 CQQAXZTFbj2oJ5GGpgLoVa0quA1tLE4DZba03JOy6PyRL07hUf6aWJCrjiUg+qVhP05bR
	 q5e58TupXBQ0u4ijrRf+C1xPZv5XNEkWvwWHHgEC4YF3gKhkopOLUdfbw1gLK9TRNqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=tNFNuDRA;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53B67606A33C;
	Sat, 12 Dec 2026 12:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B67606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=tNFNuDRA
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 684D220B716D; Sat, 12 Dec 2026 04:47:17 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 684D220B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797079637;
	bh=GZj/+k5GyzFbyb4GnlsvoazPapnSbdZu8k4UwsC3XQo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=tNFNuDRAPwv5OhsxE1BvhSVutDRTaGPWI0rAGo4tDk46fn6fGnPuNEC9aBHYIDqkt
	 HNknbawti+SiXdYUuzzpnNrvlbL98WdwkOGdQvcl4lC9izY2og57ZAIsgl7FyU6p87
	 E4+zR+mU8u58wB+6Qqsh/m4REQKR3y2E4VfJhkt0=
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
Subject: [RFC PATCH 3/7] x86/mce: Set up the online hotplug state on several CPUs at once
Date: Sat, 12 Dec 2026 04:46:11 -0800
Message-ID: <20261212124607.1623011-12-ssengar@linux.microsoft.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3904; h=from:subject; bh=mA/Lgw8Ev9oNR/6bbgShaO8qtAJB7ThhFLY+BtuftFQ=; b=owGbwMvMwCEWLbPt5a+0zmWMp9WSGLJlncSn8FXdenStssT2wltjTn7t0NzX3T7vL7oejzYPuL73 /aSdHaUsDGIcDLJiiix9K7POdNT+Lw46NcsTZg4rE8gQBi5OAZjIDn2G/8lxG/krStKXJ3FtSzvPfj VyfniLddh21/ry5IXPNTQbahkZHjTOCxLX5EjfwJUUzHtqIuflaYzl3vYuCy4rPVZITvXmAwA=
X-Developer-Key: i=ssengar@linux.microsoft.com; a=openpgp; fpr=3F2932AC0DF7420672238910E09B0C5566708427
Content-Transfer-Encoding: 8bit

mcheck_init_device() sets up the hotplug state whose startup callback
creates the machinecheck device of a CPU and enables MCE thresholding
and the polling timer on it. While setting up the state, the callback
runs in the hotplug thread of each CPU in turn, which takes about 90 ms
in a VM with 640 vCPUs.

Apart from creating sysfs files, the callback only works on the CPU it
runs on, so it can run for several CPUs at the same time. Use
cpuhp_setup_state_parallel() to do that. Creating the sysfs files takes
kernfs_rwsem for writing, so running the callback on many CPUs at once
mostly adds contention on that lock. Limit it to four CPUs at a time,
which is meant as a conservative value rather than one tuned for a
particular machine.

On AMD, mce_threshold_create_device() also creates the sysfs files of
the threshold banks. It formats their names in the static buf_mcatype[]
and sets up the shared default_attrs[] for each block before adding its
kobject. Add a mutex so that CPUs doing that at the same time don't step
on each other. Removing the kobject of a block walks default_attrs[] as
well, so also hold the mutex while removing the banks already created
when creating one fails. At the end, the function may also set the
global mce_threshold_vector, so only drop the mutex after that.

In the same VM, mcheck_init_device() then takes about 40 ms.

Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
---
 arch/x86/kernel/cpu/mce/amd.c  | 12 ++++++++++++
 arch/x86/kernel/cpu/mce/core.c |  8 +++++---
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kernel/cpu/mce/amd.c b/arch/x86/kernel/cpu/mce/amd.c
index 35c6fe425112..e46ce1edff26 100644
--- a/arch/x86/kernel/cpu/mce/amd.c
+++ b/arch/x86/kernel/cpu/mce/amd.c
@@ -230,6 +230,15 @@ static const struct smca_hwid smca_hwid_mcatypes[] = {
 #define MAX_MCATYPE_NAME_LEN	30
 static char buf_mcatype[MAX_MCATYPE_NAME_LEN];
 
+/*
+ * Creating the sysfs files of the threshold banks uses buf_mcatype[] and
+ * default_attrs[], which are shared by all CPUs. Removing the banks again
+ * when that fails walks default_attrs[] as well, and setting up a CPU
+ * may also set the global mce_threshold_vector. Serialize all of this, as
+ * mcheck_init_device() sets up the CPUs online at boot in parallel.
+ */
+static DEFINE_MUTEX(threshold_mutex);
+
 struct threshold_block {
 	/* This block's number within its bank. */
 	unsigned int		block;
@@ -1273,11 +1282,13 @@ void mce_threshold_create_device(unsigned int cpu)
 	if (!bp)
 		return;
 
+	mutex_lock(&threshold_mutex);
 	for (bank = 0; bank < numbanks; ++bank) {
 		if (!(this_cpu_read(bank_map) & BIT_ULL(bank)))
 			continue;
 		if (threshold_create_bank(bp, cpu, bank)) {
 			__threshold_remove_device(bp);
+			mutex_unlock(&threshold_mutex);
 			return;
 		}
 	}
@@ -1285,5 +1296,6 @@ void mce_threshold_create_device(unsigned int cpu)
 
 	if (thresholding_irq_en)
 		mce_threshold_vector = amd_threshold_interrupt;
+	mutex_unlock(&threshold_mutex);
 	return;
 }
diff --git a/arch/x86/kernel/cpu/mce/core.c b/arch/x86/kernel/cpu/mce/core.c
index 875099790ea9..be3680aea3b4 100644
--- a/arch/x86/kernel/cpu/mce/core.c
+++ b/arch/x86/kernel/cpu/mce/core.c
@@ -2829,10 +2829,12 @@ static __init int mcheck_init_device(void)
 
 	/*
 	 * Invokes mce_cpu_online() on all CPUs which are online when
-	 * the state is installed.
+	 * the state is installed. Do that on up to four CPUs at once.
+	 * Creating the sysfs files takes kernfs_rwsem, so more CPUs
+	 * mostly add contention.
 	 */
-	err = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "x86/mce:online",
-				mce_cpu_online, mce_cpu_pre_down);
+	err = cpuhp_setup_state_parallel(CPUHP_AP_ONLINE_DYN, "x86/mce:online",
+					 mce_cpu_online, mce_cpu_pre_down, 4);
 	if (err < 0)
 		goto err_out_online;
 
-- 
2.43.0

