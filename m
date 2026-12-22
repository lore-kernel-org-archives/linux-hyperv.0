Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797912442;
	b=qfp5Ei66wGrTQoNRCvfcujW9LIAVwN+XqVrgSv4tfGBp+gTOMqlpMaVgpsOFyb8mTJz3
	 4wvpBoUQIvdJQytgXvbAAoA8JtK9xxJ2FlBbCFqVsiosqXS29SdxSqIzlI9rrX/dOKsTb
	 kY+ykcOV5XOEuOBmPqm1rH/EDIUDfmSJL5iUZ8MLD5yB8qqv9oiFNLfcVDfqtGKH5v58K
	 tBU20uYx8v3zeBbpW2eXPr8va0m4dYpd8gGo5jyi2RgJEkIa7IgivgDBJlkHD4om67Rcf
	 8HvxsvdV17qMVVCitS55T7u7NyNvXqj0/r5TnamQS3d3K7ZWuqdSPDdMnW+lb3Cu3cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FxAw85yg5gs5uI08/NrPhuG3kIY6BQawzE1hv0DkgKg=;
	b=NKm1yH5Teoxml3+rb8rTheMgOAJbPynF0B+IJ4mpA8Khp1xlovG8yxTlFtIV2TEHpiBK
	 0zAhWDNJ0HwHz2DE87MspahN7TpaXDLqjYRg0NgK4jh0HPUxdIemdGmpenXPm5/SkrqGn
	 NDWC0XQ1Ct5EOJruz1OyePoetRv8ngfo4Ubx0PZpNNw428aTkUHvwEb1up0O8JREXzFz1
	 oHwta7QyG7oUyHKaOwfzoFbtpwpCfW17HL14I8A5fN4VWumgqWdpf9HTAYhBiA04ksSoV
	 wJCgC/FUYyJbztrJaY7SDbMZ20ydYwIHxCp2KfCQE/fTv67/dgoILbtasGIcNk8ucZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPXBppnx;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7C7606A333
	for <linux-hyperv@vger.kernel.org>; Tue, 22 Dec 2026 04:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F7C7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPXBppnx
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-48eee44b908so219710fac.1
        for <linux-hyperv@vger.kernel.org>; Mon, 21 Dec 2026 20:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797912439; x=1798517239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FxAw85yg5gs5uI08/NrPhuG3kIY6BQawzE1hv0DkgKg=;
        b=zPXBppnx2vLbLEsOpTSEkKt5nrnPAPgC0HvQgXTKF5oOpfs780/cyi40coolPeStwg
         yPDbkQ9ruY6bNldn5ZSf1Kn8qhRyIj2lilGbDq1hUb7++tMiV1MkgwWjHjKcO6SxyO1m
         AT7T9be+6FYG0nb+Goo5Xg1VFkniy6FS+kryZp1XBjdqfmINvEwq1U3uQvh8gJhP60Bj
         svwbf/qragkXpZA6ugtjNnfU+otaR++YC3uIXgh4ZkWXBXfD98Ay7EvWMq6NXdJN4D7R
         AUzQKqf5S4kBrFQrUwWlYtqUJNT7DPckHgtnSOSArVCFrDLY4dAjcj1s+gn72O/pgpYC
         0SfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912439; x=1798517239;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxAw85yg5gs5uI08/NrPhuG3kIY6BQawzE1hv0DkgKg=;
        b=W2Rxf+0c064dIaYqWA2Lpok8so3T4A+MeaAyjr3owhznG7g9OCrwcduC0oxALq0Lg7
         seGVdWW5M/b4XgfqaJ6Tzi9vKXuqfeoz8gnVXlNAOhODD95rPRgq+rLbjSOVN2sox0jR
         IpX+OaBMw118vuT25xkCWUMPpqaWlAy1lORJm+3MHiou23A92PlMz/8cLfbOGbpRCvVz
         /sJ0xMBtTdw7YLkWGKQtEDoO7J4oRSmjVLXWOPGW7QkWJsStu/WWc4d2KYXI26bNKJH/
         H7apn2ktfpIkc9pkJLekcrIwhHBuxZ5pTOJ6X/V1l66AN2gvEixOl9EmCWNfJ/jpwGt6
         6mUg==
X-Forwarded-Encrypted: i=1; AL+hErGa4OdZG9AtZ/3T2d4rkSa6Tj0REjQ59dUvUpIEjzmbYvDLrT+7CgOMXoERYjKmw7ft0X+csr5g/tIjg9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh0wdfK4xb5FLIWb95jS9327xXxjK8URONYO3cnyu8ekoVy3YO
	zvD5B836PHa8VY0ciBiVGU2eUfL7xDmQNiOUVGzQjiZWsVKoeyJVxxY/
X-Gm-Gg: AZFdTZf3GE5UuncNguyisCy9Q6hiKVhpkExyA7NqiP+HMUyQ8+nRQAN6EoLCZUdHal9
	RYs/Ul9xlwg+ctalU9gxzjlnkIhE4ulYWGuaxap4W13b6rsVpg+v9d/rCGTvRcqt7teHPcv8H72
	aYY8ENErBRBcmgL57ylTbY+ia5va6IvsYyaeJlWhivZWaay8D/B39SKTc0xmtLewWaqwfPk4yTc
	hWJDRF7WQixZYchISkyJkUpvJtiOX9WY1ky+WbKBgdqoCIUXsgGkWE9gAY/O9aLGaIPkwNY1L4U
	sTStANThbkdq1XyAioYcGrdpBEyfPJ7BCVp9FsIU0DFwjFIYh3GMuRaGtujWoCOL0U7Jgh4Qq2K
	fM1u8D19I5rId4f+7jYlFyo638VxlBFt9WShBWi4dENruAdkdKXF+gutS/LlLl+oKETQXaYOjFh
	9+7U2qd94yH8lUZsLRLotiq9X+CccfM5o8tI9Wh+4lZ+K3y1XyqE84fxR2UDtbujFCfq5gKBwXV
	CqHm952deHA8xMJEiYI2q5CTQ3MLIWYa8OiwVRbHSO5PD9uLentIUj8Yax3euBDuosofgjkRuhr
	+O2jhzmMrGCs1K6SNVnHSYtDGbERmPwSkaeRChasAeSZW8SOqbsile00qXmvzfoUv9EnqxE2fk9
	Vei2552nohtazJq8H3fpVrLsEAWIfcLD5vtuLZwAxuDXWbOhGhj1vGhYJr/MBJ6g6zjV3C1gV3A
	O5E5bwm0DfIED1
X-Received: by 2002:a05:6808:2387:b0:571:b166:3d77 with SMTP id 5614622812f47-5899cabb9b2mr854221b6e.27.1797912439309;
        Mon, 21 Dec 2026 20:07:19 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm2795919b6e.16.2026.12.21.20.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:07:18 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	linux-scsi@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] scsi: storvsc: Destroy the error workqueue after closing the channel
Date: Tue, 22 Dec 2026 04:07:11 +0000
Message-ID: <20261222040714.1229230-2-oss.patchbox@gmail.com>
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
Content-Transfer-Encoding: 8bit

storvsc_remove() destroys handle_error_wq before storvsc_dev_remove()
closes the VMBus channel, and the channel callback queues work on it
until then: a host ENUMERATE_BUS or REMOVE_DEVICE packet, or a failed
I/O completed during scsi_remove_host(), makes it call queue_work() on
the freed workqueue.

Destroy the workqueue after the channel is closed.

Fixes: 436ad9413353 ("scsi: storvsc: Allow only one remove lun work item to be issued per lun")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
There is no reproduction test. The race needs host packets during remove,
and QEMU has no VMBus storage device.

Late work cannot send I/O on the closing channel: scsi_remove_host()
has left the host in SHOST_DEL, so scans are refused, scsi_host_get()
fails and no devices are left to look up.

Compile-tested only: make W=1 drivers/scsi/storvsc_drv.o on mkp
7.5/scsi-queue 60a37fefc2cf (x86_64), no new warnings.

 drivers/scsi/storvsc_drv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/storvsc_drv.c b/drivers/scsi/storvsc_drv.c
index 625db97d1a03..52a10ff42ad0 100644
--- a/drivers/scsi/storvsc_drv.c
+++ b/drivers/scsi/storvsc_drv.c
@@ -2157,9 +2157,9 @@ static void storvsc_remove(struct hv_device *dev)
 		fc_remove_host(host);
 	}
 #endif
-	destroy_workqueue(host_dev->handle_error_wq);
 	scsi_remove_host(host);
 	storvsc_dev_remove(dev);
+	destroy_workqueue(host_dev->handle_error_wq);
 	scsi_host_put(host);
 }
 

base-commit: 60a37fefc2cf68f68b03a02f3e49d0b4a08e5e8e
-- 
2.56.1

