Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578470;
	b=zLuueNWa8vQEBv7qaRRFmzW/RryZlYGbml1yvMvmgLjnc9Ef+4TaWxHn58V0HfJfOO6d
	 YP/L71etU6Wkqa5f+M+eMwdNBgD+EwJWHeHYm2RGOgaVAHt7GCDoNIh3hoXbQGwdc4kHl
	 fEw63Ip7P9zk1cImMl7Q7o9NLeHS9yFt7D9RGfANQdXEWewndWdSxNHspl/TJP2rWCE0K
	 Yv/zX1q+hrsfe8S+qpD13HjHvN2qDPaQWcAuou7YDdjN+LKGkGtRa36LBLndzEkQc8BAJ
	 nhzqIf/DOVB/exkqKoAWgo8hGRsCejCT1iQ+1XfFiEHFrI2DQB7j86qlgS7MFFfQtbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578470;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=m+G8253/Ez5xdMCjN2gdbi4aZ5k7FqnS17JsOdinDm8=;
	b=2dWnb/AsJLK+i9PdQ2vEXJnpr5nUUG+UX/LDxNik0p9RoAUcfQEe1b5AWXsh6ioXqJws
	 U+DnFy719Eou6i+TxrDj8T2Lk6goam1cM4kN3y39KX2wu1AFXsuVTTCwFNgoByrLGFKNS
	 CJ85UiQStDHEprdwV/ZzgRhr+4YLc+R5Vd10+uUKnDszWX7LUwKdIP/VISDeW6JBOPbIG
	 laaytheJZdYwFarrFyOs8AH3z+AQk+udEfnAY1FLlvNV8qHWMMZnZrGZggPWKaHPILoye
	 F9WbVwf5QDyVRWlcX00SL4vScEqb2yzRLQiYRh5r+/kcEfm9B4ipwzEBcvcrOojt9jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=syCwlX+6;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1C22606A32F;
	Fri, 18 Dec 2026 07:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C22606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=syCwlX+6
Received: from eahariha-devbox.internal.cloudapp.net (unknown [20.114.54.184])
	by linux.microsoft.com (Postfix) with ESMTPSA id 27A9320B716E;
	Thu, 17 Dec 2026 23:21:09 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 27A9320B716E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797578469;
	bh=m+G8253/Ez5xdMCjN2gdbi4aZ5k7FqnS17JsOdinDm8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=syCwlX+6EjA0I3TNrTrX+N5ADQx7fgYoL3+W9uLA3Ffpl8uEUr64t7vmGS2iRhKoy
	 cOpuC/80aHSnzwDw5AMULyt+97Xe6liP8ffIiTSTvHOjOWeirV/bPdkblKFDHIUWhh
	 3zbnr2YecyDetnoEirQQUijuWebNd+vvfpm4QCxE=
From: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
Date: Fri, 18 Dec 2026 07:20:38 +0000
Subject: [PATCH RFC 1/3] hyperv: Add Pasid hypercall definitions
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-hyperv-pviommu-gsva-v1-1-4e3501505ea1@linux.microsoft.com>
References: <20261218-hyperv-pviommu-gsva-v1-0-4e3501505ea1@linux.microsoft.com>
In-Reply-To: <20261218-hyperv-pviommu-gsva-v1-0-4e3501505ea1@linux.microsoft.com>
To: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 zhangyu1@linux.microsoft.com
Cc: jacob.pan@linux.microsoft.com, tgopinath@linux.microsoft.com, 
 mhklinux@outlook.com, wei.huang2@amd.com, nathan.lynch@amd.com, 
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, 
 iommu@lists.linux.dev, 
 Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
X-Mailer: b4 0.16.0

Import data structures and hypercall control values for Pasid support
from the Microsoft hypervisor. The hypercalls mostly match the expected
interfaces from the IOMMU subsystem:

set_dev_pasid(): HVCALL_SET_PASID_ADDRESS_SPACE combined with
HVCALL_ENABLE_PASID

flush_iotlb_all(): HVCALL_FLUSH_PASID_ADDRESS_SPACE

iotlb_sync(): HVCALL_FLUSH_PASID_ADDRESS_LIST

blocking domain attach: HVCALL_DISABLE_PASID

The Pasid space is a hypervisor data structure that approximately
corresponds to a combination of the IOMMU group and the global
Pasid array maintained in-kernel.

Devices join and leave Pasid spaces and every device in a Pasid space
sees the same page tables attached to any given Pasid in the Pasid space.
The HVCALL_CREATE_PASID_SPACE, HVCALL_DELETE_PASID_SPACE,
HVCALL_ATTACH_PASID_SPACE, and HVCALL_DETACH_PASID_SPACE hypercalls
enable the interaction described above for devices assigned to the guest.

Signed-off-by: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
---
 include/hyperv/hvgdk_mini.h | 10 +++++
 include/hyperv/hvhdk_mini.h | 89 +++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 99 insertions(+)

diff --git a/include/hyperv/hvgdk_mini.h b/include/hyperv/hvgdk_mini.h
index 966945f0504f9..5bdd9fcd64479 100644
--- a/include/hyperv/hvgdk_mini.h
+++ b/include/hyperv/hvgdk_mini.h
@@ -485,6 +485,16 @@ union hv_vp_assist_msr_contents {	 /* HV_REGISTER_VP_ASSIST_PAGE */
 #define HVCALL_CONNECT_PORT				0x0096
 #define HVCALL_START_VP					0x0099
 #define HVCALL_GET_VP_INDEX_FROM_APIC_ID		0x009a
+/* Pasid hypercalls */
+#define HVCALL_CREATE_PASID_SPACE			0x009d
+#define HVCALL_DELETE_PASID_SPACE			0x009e
+#define HVCALL_SET_PASID_ADDRESS_SPACE			0x009f
+#define HVCALL_FLUSH_PASID_ADDRESS_SPACE		0x00a0
+#define HVCALL_FLUSH_PASID_ADDRESS_LIST			0x00a1
+#define HVCALL_ATTACH_PASID_SPACE			0x00a2
+#define HVCALL_DETACH_PASID_SPACE			0x00a3
+#define HVCALL_ENABLE_PASID				0x00a4
+#define HVCALL_DISABLE_PASID				0x00a5
 #define HVCALL_FLUSH_GUEST_PHYSICAL_ADDRESS_SPACE	0x00af
 #define HVCALL_FLUSH_GUEST_PHYSICAL_ADDRESS_LIST	0x00b0
 #define HVCALL_CREATE_DEVICE_DOMAIN			0x00b1
diff --git a/include/hyperv/hvhdk_mini.h b/include/hyperv/hvhdk_mini.h
index 57b70efe60d47..7d3b0e1f05fe4 100644
--- a/include/hyperv/hvhdk_mini.h
+++ b/include/hyperv/hvhdk_mini.h
@@ -703,4 +703,93 @@ struct hv_input_flush_device_domain_list {
 	union hv_iommu_flush_va iova_list[];
 } __packed;
 
+/* SVM support */
+union hv_full_pasid {
+	struct {
+		u32 pasid;
+		u32 pasid_space_id;
+	} __packed;
+	u64 as_uint64;
+};
+
+#define HV_PASID_INVALID		((u32)-1)
+#define HV_PASID_SPACE_ID_INVALID	((u32)-1)
+#define HV_PASID_SPACE_ID_DEFAULT	0
+
+struct hv_device_address_space_x64 {
+	u64 present : 1;
+	u64 supervisor : 1;
+	u64 reserved : 10;
+	u64 page_table_root_pfn : 52;
+} __packed;
+
+union hv_device_address_space {
+	struct hv_device_address_space_x64 x64;
+	/* ARM64 TBD */
+	u64 as_uint64;
+} __packed;
+
+/* flags for hv_input_create_pasid_space.flags */
+#define HV_PASID_SPACE_LA57	0x1
+
+struct hv_input_create_pasid_space {
+	u64 partition_id;
+	u32 pasid_space_id;
+	u32 pasid_count;
+	u64 reservedpat;
+	u32 flags;
+	u32 reserved;
+} __packed;
+
+struct hv_input_delete_pasid_space {
+	u64 partition_id;
+	u32 pasid_space_id;
+	u32 reserved;
+} __packed;
+
+struct hv_input_set_pasid_address_space {
+	u64 partition_id;
+	union hv_full_pasid full_pasid;
+	union hv_device_address_space address_space;
+} __packed;
+
+struct hv_input_flush_pasid_address_space {
+	union hv_full_pasid full_pasid;
+	u32 flags;
+	u32 reserved;
+} __packed;
+
+struct hv_input_flush_pasid_address_list {
+	union hv_full_pasid full_pasid;
+	u32 flags;
+	u32 reserved;
+	u64 va_list[];
+} __packed;
+
+struct hv_input_attach_pasid_space {
+	u64 partition_id;
+	u64 logical_device_id;
+	u32 pasid_space_id;
+	u32 reserved;
+} __packed;
+
+struct hv_input_detach_pasid_space {
+	u64 partition_id;
+	u64 logical_device_id;
+} __packed;
+
+struct hv_input_enable_pasid {
+	u64 partition_id;
+	u64 logical_device_id;
+	u32 pasid;
+	u32 reserved;
+} __packed;
+
+struct hv_input_disable_pasid {
+	u64 partition_id;
+	u64 logical_device_id;
+	u32 pasid;
+	u32 reserved;
+} __packed;
+
 #endif /* _HV_HVHDK_MINI_H */

-- 
2.53.0

