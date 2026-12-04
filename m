Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353129;
	b=pNdqXm3HTvfNoEZxuG1U3frfrorjXi3QyF9MAzuRXDaYKm1NCbwISbEfHQJUz0OX9SOD
	 O2dF/CnhRrsFGBu3mI5fxXF0nnwbZ3kqt/FjpZz3+hp1gq/HOpjfAxIEfAYsebQ3gXnty
	 CBYCckXeXSqbnEO/WHKPGBfMNRiJixVbX+5SuWY1Caaajxw6UXrb/JbU1+6ChnWE/zQKv
	 15Ek2TlrPrDRijCeW+OAb+whSujEfJkivzww13ggz1fSwwXA0ioSkxH5xOgLKHLQZgrqQ
	 uBN0wXEYykU7IXxiJNshYr/Ny4w/vUBZ55be+E1knpDfnmgpf9F3mbNfTJGMOoFdS6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353129;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=pouGSFJ2AfCvi1Vjnyc1N0z7L3acKFEFhIiicha4FT8=;
	b=FyuNQiFWDt8twLMNOiiAlfEccZhDIe0R0A911X1p39Y2KK73RVrRzPodzoiWMGCyrmo1
	 mHi+TM7nQm4k6wih1OOpT18z4h6w9EETGwiiPnGqix4E5LeMK24fc0vUM7ByyKc18Igwg
	 mNLv0MJ4QFCYEAg1MLbQ8YuL/+8lf8T9KnoWc26liQOS41QvwrmAtX24GsUFwGkKPNbsE
	 dCv8fd4hlUnMHg4T8kjKN2JEPoIzskk0qZsAfr98TKq+CKGDlni8SNf6qzMdQDkDHrh/9
	 wnVkNOgplagyaoS5vvqoc4a+AZrYDkkSV4E58LF+xjFOGU8KVNVzvaqAMzNZBg4RKqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="W/OWWVo/";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D07B606A32C;
	Fri,  4 Dec 2026 02:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D07B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=W/OWWVo/
Received: from mrdev.corp.microsoft.com (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id 3CF7B20B7168;
	Thu,  3 Dec 2026 18:58:47 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 3CF7B20B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796353127;
	bh=pouGSFJ2AfCvi1Vjnyc1N0z7L3acKFEFhIiicha4FT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=W/OWWVo/KJk92SpCV0caNBGUnhaRAExdbFNLfBYnahmOECW0m5TYeIjS7ybKJ9YRi
	 Kvogtr7ChXL6+ZIRSDJcq7+J7pPy+0o7VLzdrhHIgi5bWKiVAsYdibopQYzaENmtsP
	 /bBBAVRCb34gq9WKamPG4Dt/v7AylyLucQXn+UaQ=
From: Mukesh R <mrathor@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	mhkelley58@gmail.com,
	kameroncarr@linux.microsoft.com
Subject: [PATCH 1/3] Drivers: hv: Rename HV_STATUS_TIME_OUT
Date: Thu,  3 Dec 2026 18:58:34 -0800
Message-ID: <20261204025836.3855312-2-mrathor@linux.microsoft.com>
X-Mailer: git-send-email 2.51.2.vfs.0.1
In-Reply-To: <20261204025836.3855312-1-mrathor@linux.microsoft.com>
References: <20261204025836.3855312-1-mrathor@linux.microsoft.com>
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

Rename HV_STATUS_TIME_OUT to HV_STATUS_TIMEOUT to match the hypervisor
public header files. There is really no reason for it to be different.

Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
---
 arch/x86/hyperv/ivm.c       | 2 +-
 drivers/hv/hv_common.c      | 2 +-
 include/hyperv/hvgdk_mini.h | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/x86/hyperv/ivm.c b/arch/x86/hyperv/ivm.c
index 2ce4dfe53472..87857b2b2fdb 100644
--- a/arch/x86/hyperv/ivm.c
+++ b/arch/x86/hyperv/ivm.c
@@ -365,7 +365,7 @@ int hv_snp_boot_ap(u32 apic_id, unsigned long start_ip, unsigned int cpu)
 	do {
 		ret = hv_do_hypercall(HVCALL_START_VP,
 				      start_vp_input, NULL);
-	} while (hv_result(ret) == HV_STATUS_TIME_OUT && retry--);
+	} while (hv_result(ret) == HV_STATUS_TIMEOUT && retry--);
 
 	local_irq_restore(flags);
 
diff --git a/drivers/hv/hv_common.c b/drivers/hv/hv_common.c
index 80981bd948cb..0e7332f4191c 100644
--- a/drivers/hv/hv_common.c
+++ b/drivers/hv/hv_common.c
@@ -839,7 +839,7 @@ static const struct hv_status_info hv_status_infos[] = {
 	_STATUS_INFO(HV_STATUS_INVALID_REGISTER_VALUE,		-EINVAL),
 	_STATUS_INFO(HV_STATUS_DEVICE_ALREADY_IN_DOMAIN,	-EEXIST),
 	_STATUS_INFO(HV_STATUS_OPERATION_FAILED,		-EIO),
-	_STATUS_INFO(HV_STATUS_TIME_OUT,			-EIO),
+	_STATUS_INFO(HV_STATUS_TIMEOUT,				-EIO),
 	_STATUS_INFO(HV_STATUS_CALL_PENDING,			-EIO),
 	_STATUS_INFO(HV_STATUS_VTL_ALREADY_ENABLED,		-EIO),
 #undef _STATUS_INFO
diff --git a/include/hyperv/hvgdk_mini.h b/include/hyperv/hvgdk_mini.h
index 966945f0504f..bec4e633e381 100644
--- a/include/hyperv/hvgdk_mini.h
+++ b/include/hyperv/hvgdk_mini.h
@@ -41,7 +41,7 @@ struct hv_u128 {
 #define HV_STATUS_OPERATION_FAILED			0x71
 #define HV_STATUS_INSUFFICIENT_ROOT_MEMORY		0x73
 #define HV_STATUS_INSUFFICIENT_CONTIGUOUS_MEMORY	0x75
-#define HV_STATUS_TIME_OUT				0x78
+#define HV_STATUS_TIMEOUT				0x78
 #define HV_STATUS_CALL_PENDING				0x79
 #define HV_STATUS_INSUFFICIENT_CONTIGUOUS_ROOT_MEMORY	0x83
 #define HV_STATUS_VTL_ALREADY_ENABLED			0x86
-- 
2.51.2.vfs.0.1

