Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452865;
	b=qfU2Y19s2vgaCuwhMw0SeTjo7e/M5EJid4FXdZp0B/g2ZOquaXZMyMPx0c8+F8amB0i/
	 J85Pkv2Oe1pe4NuLGdhlmB6etS4NojqgNkbtSyFTlEwRpSUSRWQXPZBmxn+lSV+e/V+Rt
	 6roKYBKUJvmG888DX5qM9VEe9++lELb5isAS4siqoOVNcwFiTdp77gfgLKV3qdiSnDMSu
	 9VFSXbl9iz0eTp6CnuhryvHCQmK+/2BpOlLNhas3Jijo1cV8bwrOzhHfYcBMPJ5G0MVgp
	 IDgr1iOsisa7fFRyMaaOeOBQnvmg+FN9h3M17tQ3/UWVtls5FBuCVsiVeUQVl/LR5/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452865;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=in62pb+g8vRcDRFa0mMCiE6EiASiWjlIse8afggZh74=;
	b=SP1lIZsv0C+OrGXN1M919MMVAMQg1U1WiFzOVMysLqyrJmOHr/nIN0o+bCXsOp7xr/gW
	 vH9q3WtiRUUBPKy3gzvAhpM10kr/vONxL83MKSSOmZF7h0YeBfYcXiZv2a07kaNbDY++o
	 gn7TQlCs3JzVPj5Lo2Yj961woPXI++KjnT3gifr3LTRN9Cl1VwT7/+w8X2BPga4u8Wm6f
	 nnJOfycAYZF04EXrgtkRYp+ZnXEUQcWORWU+2JaoR3x6oCuyA5Hu4fEQIMmd0ULRrT/KH
	 7P+ovtbB3GUQwlU+l1I5UCoTVsIBDR27r1wic0TKFJLG/pDqyynX8LDn+ez2UUdj6fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=hkbKDcSj;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C7E3606A683;
	Mon, 28 Dec 2026 10:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7E3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=hkbKDcSj
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id EC1EB20B71A2;
	Mon, 28 Dec 2026 02:14:14 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com EC1EB20B71A2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798452855;
	bh=in62pb+g8vRcDRFa0mMCiE6EiASiWjlIse8afggZh74=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hkbKDcSjsnTpyNaueLg0IFyOCtiAF+lA6qUZT8A1VYtUFuG4zJJOA8peNfKRZs0cC
	 a/PgFYNN2Cg0hdvVmR7ZFE+mJK9+/Dlh4ojqxpNdQIPACWRebV4TqYqSgJo1VQxgZj
	 O6ArCwCkxI/IHP5RF5iMJ66qvuNERM5uS055zdsc=
From: Wei Hu <weh@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	weh@microsoft.com,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [PATCH v9 11/13] mshv: detect and report SEV-SNP support at init
Date: Mon, 28 Dec 2026 10:13:33 +0000
Message-ID: <20261228101345.4087506-12-weh@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228101345.4087506-1-weh@linux.microsoft.com>
References: <20261026141512.2987985-1-weh@linux.microsoft.com>
 <20261228101345.4087506-1-weh@linux.microsoft.com>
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

From: Wei Liu <wei.liu@kernel.org>

Query MSHV dynamic processor features via hv_call_get_system_property()
during parent initialization and report SEV-SNP availability and the
maximum number of encrypted partitions.

L1VH parents reject the SNP property query, so treat query failures as
"not available" rather than failing MSHV initialization.

Use CONFIG_X86_64 for the x86-only SNP reporting code.

Signed-off-by: Wei Liu <wei.liu@kernel.org>
Signed-off-by: Wei Hu <weh@linux.microsoft.com>
---
 drivers/hv/mshv_root_main.c | 74 +++++++++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
index fbd71b82132e..89305e21ec48 100644
--- a/drivers/hv/mshv_root_main.c
+++ b/drivers/hv/mshv_root_main.c
@@ -3675,6 +3675,78 @@ static int mshv_root_scheduler_cleanup(unsigned int cpu)
 	return 0;
 }
 
+#ifdef CONFIG_X86_64
+static const char * __init hv_snp_status_to_string(u64 status)
+{
+	switch (status) {
+	case HV_SNP_STATUS_NONE:
+		return "not available";
+	case HV_SNP_STATUS_AVAILABLE:
+		return "available";
+	case HV_SNP_STATUS_INCOMPATIBLE:
+		return "incompatible";
+	case HV_SNP_STATUS_PSP_UNAVAILABLE:
+		return "PSP unavailable";
+	case HV_SNP_STATUS_PSP_INIT_FAILED:
+		return "PSP init failed";
+	case HV_SNP_STATUS_PSP_BAD_FW_VERSION:
+		return "bad PSP firmware version";
+	case HV_SNP_STATUS_BAD_CONFIGURATION:
+		return "bad configuration";
+	case HV_SNP_STATUS_PSP_FW_UPDATE_IN_PROGRESS:
+		return "PSP firmware update in progress";
+	case HV_SNP_STATUS_PSP_RB_INIT_FAILED:
+		return "PSP ring buffer init failed";
+	case HV_SNP_STATUS_PSP_PLATFORM_STATUS_FAILED:
+		return "PSP platform status failed";
+	case HV_SNP_STATUS_PSP_INIT_LATE_FAILED:
+		return "PSP late init failed";
+	default:
+		return "unknown";
+	}
+}
+
+static void __init mshv_print_max_sev_snp_partitions(struct device *dev)
+{
+	u64 prop = HV_X64_DYNAMIC_PROCESSOR_FEATURE_MAX_ENCRYPTED_PARTITIONS;
+	u64 snp_partition_count;
+	int ret;
+
+	ret = hv_call_get_system_property(HV_DYNAMIC_PROCESSOR_FEATURE_PROPERTY,
+					  prop, &snp_partition_count);
+	if (ret) {
+		dev_warn(dev, "Failed to get max SNP partitions: %d\n", ret);
+		return;
+	}
+
+	dev_info(dev, "Maximum supported SEV-SNP partitions are: %llu\n",
+		 snp_partition_count);
+}
+
+static void __init mshv_check_sev_snp_support(struct device *dev)
+{
+	u64 prop = HV_X64_DYNAMIC_PROCESSOR_FEATURE_SNP_STATUS;
+	u64 snp_status;
+	int ret;
+
+	ret = hv_call_get_system_property(HV_DYNAMIC_PROCESSOR_FEATURE_PROPERTY,
+					  prop, &snp_status);
+	if (ret) {
+		/* L1VH parents reject this property query. */
+		dev_info(dev, "SEV-SNP support is not available\n");
+		return;
+	}
+
+	dev_info(dev, "SEV-SNP support status: %s (%llu)\n",
+		 hv_snp_status_to_string(snp_status), snp_status);
+
+	if (snp_status == HV_SNP_STATUS_AVAILABLE)
+		mshv_print_max_sev_snp_partitions(dev);
+}
+#else
+static void __init mshv_check_sev_snp_support(struct device *dev) {}
+#endif
+
 /* Must be called after retrieving the scheduler type */
 static int
 root_scheduler_init(struct device *dev)
@@ -3779,6 +3851,8 @@ static int __init mshv_parent_partition_init(void)
 	if (ret)
 		goto synic_cleanup;
 
+	mshv_check_sev_snp_support(dev);
+
 	ret = root_scheduler_init(dev);
 	if (ret)
 		goto synic_cleanup;
-- 
2.43.0

