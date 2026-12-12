Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079643;
	b=z/5/T8BgIQ3VQoSktt51SDHQyTYPLRFjnSVoiZcvBzQVPvH6g7CCDsALQC+Rykca4prR
	 X4lUq6qAnG0H4w9wAxpIw/MKij0qeI9vSurzZfwbNro48puxW9j9ggPNJR6DHp/l24Iad
	 t3jw9+ag1K1CdrHGVZUlVaX7TZdhaGPiCFdEu19H8QzMOzmLO0cHRpLrRUk1n80oaYo8l
	 riZGFuTjX6KXENFcwxTmzd7U/hyDSkCqhuvgsxZQxYlikx7GEgivU11mFfWytJS2m8v5E
	 2TXotGk0TJlC66I9/TMDClycI35JE7XAkMWTVYky/uql3WJuvMqpOrGzUtYkYF1fLsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079643;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=gQSfkU2RTBptFwquMcOxVTbJxYZ6lJfAQ8kF6VAgY/4=;
	b=eTD9eWqiwCJ8FuG8JRsuRfP1TGKIXhVfr5SAhVi+CBY99FyXOPoUOH5Rkqgy7HtHSofU
	 n7JrlMd052SPEtgJXAGvkJddwHyT39rZVV0fkRYv0Lw7Z3XwoxPTSqq9ppnkI9VfEanb/
	 luZftyUxyhJcqGMF3Vg1GQopYivGLQLAyhsNIUdJ7ebU7IxcfKNsgzaAFKggScpKmJrPz
	 per7KFUhAXSaXBbGe0A+ywHiffpMGzP1p708/55aeWBeKvtoG1u95hqskckJsxPwz84OD
	 lftP61tl3gIYxKeJLwVxKC7eRpwTdYCCjgj6F5QrOEByBAV6S7VpLD0J/IhP6/h9s7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=fMqgA9ZD;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E01F606A6A6;
	Sat, 12 Dec 2026 12:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E01F606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=fMqgA9ZD
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 3E19820B716A; Sat, 12 Dec 2026 04:47:18 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 3E19820B716A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797079638;
	bh=gQSfkU2RTBptFwquMcOxVTbJxYZ6lJfAQ8kF6VAgY/4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fMqgA9ZDH8GbVpXdfMJKf37TGulLazUt/0D242B7CpIzPiKin0KmRVnXwMb3Mn9b8
	 pQYDhj20thK//h4DWyzZ2+6jb6f5R+rLLbWmu/PSM7UKZLZUotZXRB/GDiPKRfAJ1J
	 Tlh+ZTzYtlevC+FxkQKaJU9PTg+YS8oEM0oYdlcE=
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
Subject: [RFC PATCH 4/7] topology: Add the cpu_capacity attribute on all CPUs at once
Date: Sat, 12 Dec 2026 04:46:12 -0800
Message-ID: <20261212124607.1623011-13-ssengar@linux.microsoft.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1518; h=from:subject; bh=amqZ9OZPmrWSchqf/924bnvITf1Vus7tkLugOPxvrUg=; b=owGbwMvMwCEWLbPt5a+0zmWMp9WSGLJlnSQ+yh5dwbk64fipR/lvrBdOeXtfxnNF/1lhF+XKw7lM 93af6ChlYRDjYJAVU2TpW5l1pqP2f3HQqVmeMHNYmUCGMHBxCsBEePQYGbpW1l88uamHJSlz0Qyhf9 WtPT/Y3OfOX5JUyvOGS2eVpDcjwz/pGecv3Gy6wvl0zST3PqcWBc41V4JD3f8p3J+uHOdgxgQA
X-Developer-Key: i=ssengar@linux.microsoft.com; a=openpgp; fpr=3F2932AC0DF7420672238910E09B0C5566708427
Content-Transfer-Encoding: 8bit

register_cpu_capacity_sysctl() sets up a hotplug state whose startup
callback adds the cpu_capacity attribute to the device of a CPU. While
setting up the state, the callback runs in the hotplug thread of each
CPU in turn, which takes about 55 ms in a VM with 640 vCPUs.

The callback only adds a file to the device of the CPU it is invoked
for, so it can run for all CPUs at the same time. Use
cpuhp_setup_state_parallel() to do that. Adding the file takes
kernfs_rwsem, but it's a single file per CPU, and most of the time goes
into waking up the hotplug threads and waiting for them, so don't limit
the number of CPUs which run the callback at once. In the same VM,
register_cpu_capacity_sysctl() then takes less than 10 ms.

Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
---
 drivers/base/topology.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/base/topology.c b/drivers/base/topology.c
index c890e2a5b428..9c8ae979ceb7 100644
--- a/drivers/base/topology.c
+++ b/drivers/base/topology.c
@@ -254,8 +254,10 @@ static int cpu_capacity_sysctl_remove(unsigned int cpu)
 
 static int register_cpu_capacity_sysctl(void)
 {
-	cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "topology/cpu-capacity",
-			  cpu_capacity_sysctl_add, cpu_capacity_sysctl_remove);
+	cpuhp_setup_state_parallel(CPUHP_AP_ONLINE_DYN,
+				   "topology/cpu-capacity",
+				   cpu_capacity_sysctl_add,
+				   cpu_capacity_sysctl_remove, 0);
 
 	return 0;
 }
-- 
2.43.0

