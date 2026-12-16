Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459294;
	b=JlbXokTKUkpc6YOh2+q6adDSdUAIFaNblg/WUvh7BnTPViNU4Wld8/cTSbDqr5bUVWCh
	 CNh7OKEqTbXcmfvTB9q07mDaHIAESU+mxdWcdENCd9acv8y9goMFXC2kptJMD8chZPnCb
	 dFxAKcNP1kIvdq/s6Dhug0wgY0eyerDH3+nA6FXYMm4busgjkgg4VBANusAQCpN12pYjJ
	 dZtSILSObSnJAy0RenHj0OK194kwZl+5E6Do4/7YWW7woT1M2Jz3VoRruKsY97mzDjFeN
	 CidzIa0QyG7doDSC6/krMwP+V52ej0jAcofcCGt6rcLy0cz4WIcSo8G8aVBiv5cOkuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459294;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=MqgIaLaOK8sPtJ6Mr4AuTGdNq+5BkCjxg3XKLYDeW+k=;
	b=MEfRWL0CTBucIYKZ0TCNUZAGS+PD3DwnNgYmhEvfYFzOg24cnTxRt8PZObPDMKmIRjpx
	 LU1yeXLDc20fU4RSYJuiDJHzJekGq3UlYso23Flxo2U9OtFllllkt56PVa+laAQa67ujT
	 FxhVFPDeOuJ5/peqHnFM1aIbyxGUmRAhjWu8X10vo+0qxIfuiRzegMKCsZ0zknO5b+UBl
	 Be2lqY3Xsq07Cy43mRGODWe3F9oKyndDOhfVVni2xEi1vBmE///y8BQQMqSHoZabXOWkL
	 ITwU6ZABuQM+QDQB6OwwiJgWCPKJ4wpJMvAwo5xaqmdQ/U3KS1rXxjdNIcBGc+mFhrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=cRncItoE;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F26C9606A322;
	Wed, 16 Dec 2026 22:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F26C9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=cRncItoE
Received: from mrdev.corp.microsoft.com (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id A1BB820B7189;
	Wed, 16 Dec 2026 14:14:52 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com A1BB820B7189
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797459292;
	bh=MqgIaLaOK8sPtJ6Mr4AuTGdNq+5BkCjxg3XKLYDeW+k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=cRncItoEeCKz+cNxnN4EUxBSA0OtfIB7xxxFXeJ2VQfXYGs+XcH6S66HEHG91qcts
	 KcYB/sm2T8ePtnr+1ElpcMSlZR6dbpdRa5Qox/7QFo73OctAi29Y1L6dEkA3mjMXvv
	 wsCKwqYvuzvxBrQ2J1Fh4Rw7L2E6F6NoNJq2c5c0=
From: Mukesh R <mrathor@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	mhkelley58@gmail.com,
	kameroncarr@linux.microsoft.com
Subject: [PATCH V1 1/3] Drivers: hv: Rename HV_STATUS_TIME_OUT
Date: Wed, 16 Dec 2026 14:14:41 -0800
Message-ID: <20261216221443.1983133-2-mrathor@linux.microsoft.com>
X-Mailer: git-send-email 2.51.2.vfs.0.1
In-Reply-To: <20261216221443.1983133-1-mrathor@linux.microsoft.com>
References: <20261216221443.1983133-1-mrathor@linux.microsoft.com>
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
Reviewed-by: Michael Kelley <mhklinux@outlook.com>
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
index 9d982accf05d..c7ab9e50ef6b 100644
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

