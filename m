Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134961;
	b=Y0wTS8mjqfXxW2QdGmIJYG/Fkiexwhoz8KCFHVEtngaszz3tXxmJcLL9BFIGH7yGPtmy
	 pouRn1zbaahsT+yA8XKB9LsPRbH9p+KeRU1JP7V200LcFV6IU+8zVx0O/7df+B7OgnLHR
	 HrHzq6wD2l/OMVy97DQib3Wdpoi5Zrz199JlgWTdsi3/GdYmDiUlqcBIHtOZmuAEh9/5c
	 4MlqKx6YkpfM2CATrn/7HOx5mS6NLY3rRjrKZ1xpE5OdyJbhbNtRc/5CJDK4t9a2WL07O
	 8grKpUe455NAQxp463RBmb8Ckac+51ZB0IxRWpNmHfg+NR3qk/r6b16HI4JZodLwBuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SJHLtEK3tZTOgdRhpLCq1YlBnipduATKMV97uMDoIbs=;
	b=K8W+SGeq6yQE+9ENGTtYB0JIsrpLOLUDvoXQTmlBjLL/00G6WgmZjPd4L/MWR/lzahMP
	 IIstAxHC3hjyVFz+sDnlneay45q/q7utKIVs14EVUHkub0Ttwbxzbqm2pJvkUjL0NgxUe
	 eTkDBQO3qGeRj7ti1W5PU2K9St3OnnAtnEXbUQb3nZ9uH0tz58JhEkWNHpI4YE3+Lxc5Z
	 Jcpwg1lDzMGOVEsNxjWQrZ0V3971ojVatGYLMwnJP4hejKCyVkpTNHZhILcksWYu10Ip1
	 Y0KF9RUBWrR3stiwNzVMHHbWoSCeznpHu9fF7jnSuMDx8dCdzm1TsOVjgm9dBfurXJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4AfRizq;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C6E606A327
	for <linux-hyperv@vger.kernel.org>; Sun, 13 Dec 2026 04:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C6E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4AfRizq
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-716d052dc23so956490eaf.1
        for <linux-hyperv@vger.kernel.org>; Sat, 12 Dec 2026 20:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797134959; x=1797739759; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SJHLtEK3tZTOgdRhpLCq1YlBnipduATKMV97uMDoIbs=;
        b=F4AfRizqOl1qiaX3iF2otFtHov/Zk+9yWpHIC7VEz4SukZCH0i6xdtxuELsUs/ItDC
         ESsMA1OOWOoMBItCtFsNlvBXLNFWHjDpeuGknOJvekQqQuzkEY/Ui/66z0vYbg8agBhe
         u335e+EQFHnXRr6HKrf0u7M+ECbd9QrERBb94i5SW85xJggJnitovD5WcXkNUHUJC/ay
         QT7B4M4seXZhOih4jRx0LpB+0ioxmk2iqvbq7/dD2neUC5eg2JFodM2XyDbqkiDkAfRo
         1GlcPsh3dWj2Z6MZBgL231T+wqh3Hx322tNGn63bkTBM9YIIwcAviZYJFhtTFAs6Tvk9
         KIMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134959; x=1797739759;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SJHLtEK3tZTOgdRhpLCq1YlBnipduATKMV97uMDoIbs=;
        b=tERB7NhRt8N/wOuQSAOhy4SBIU65yL8n1dZaemu8n3KTwoVQtsm/DZ8YIBSB0EUfj2
         wTT+WTiO6puL0K4acUX8JveHOHcRaL0mouxyhbrhpEeacgRc3Mdf6DbfsXeRa2XLbX4P
         zkLNFmjtJl8GAaJHE5LVmGET94xNPi9671b4ZN+rNW46pzKmKp+1KhuSW03jt6pcgjiC
         SUD6XrEuZPMCAieiiBRvto5Kh43PqZTq9iihSUqCpSCOv1x+eFjEw8QUOyls+0Je+Yqw
         ov9O/nTXFqdwlUTtvitjeey4l20UUXkh51+IfeMx5ry+JEAAcRfnuumXdBk28j6EebmD
         pOiA==
X-Forwarded-Encrypted: i=1; AL+hErFuWj/OTZLn8S3ezIR4mY3WqvwkEEcfpG09vD/ApK6Z27FqwI/9vDMVdL4kQXrK6j1jNASWgwdH0mAuZXU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9X1iqiMH4H2EphB2JbWSB8HEL5A/woBB9QWPGD7ozawYinuisA
	VFHacFRh2nM/L8t7FaEVo0xANUL5vcjPngFaLwzMGPywweurlmfYgQDW
X-Gm-Gg: AZFdTZfo8+DLFXRC/DiYcEnIQesA3uJ66lrbEx7H8cu+VW0a0VGcSuWSjko+WgcUdjb
	KBHokatzKAzZMCsn8Y48+3Xvhgbs/459tEcfQd0vzD+tyNEFfok1Ap/a0Y61vN5g7f7WyZ8oO4U
	Xj1LNUfQVNtb6RgSgKRkjCfFdkzhUfZAcgslj9KMPACr+eV5kvXvuPcXsXtALIPKaiZoeF+K11J
	hHPOyVzvWBdrd4QDL/rO1iadI+4Bcvq8M1dJ0bvJW4VrKZdKB3jXnyUpHPziauJ7z4QMozhN3oS
	+fD2EBreKnCWzgXO4cDdw0TBhjyQlmcNH96+wFMaWQB3bLVRmyMn3O9m93p8OXgQhay2yipq77k
	o8f2SnqOyo5u7mJ3h8IAWbbX2RTN2st8VxO+glTm8jT54x0OZuHmxH0j21qVslyHL1SawPh8YaW
	dVV/riK3KISqkMptWbcc9vOkULpwTULyC6trUa8Kk8J3XTKByYGAcccjz/BG+FncFrsayrcpQWh
	vnHpAXbnhALtF6vCUU6pxoWRDjE3mNxaYLQcJU0N2k5jA4ReP/rfgZOhF/Fe8Mc8vc8KkMINpOT
	N3QlZP1ZUyy2zp9VBsXNEc0MuvAUVV/oWRqw1pYV4oypxhQPiN8CiVrlFZO0W8BQIw47dsBAdmU
	tPuxEJFctiSDpjCQwpN+iq5l+0Z5UXicDS1udEPqdJNhZeIp1Eg1Qxajx9Z5Sk9t/vE8=
X-Received: by 2002:a05:6820:2915:b0:71a:e932:8688 with SMTP id 006d021491bc7-71c5fc03ea2mr3095329eaf.41.1797134959440;
        Sat, 12 Dec 2026 20:09:19 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca6a5sm2010895fac.8.2026.12.12.20.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 20:09:18 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Wei Liu <wei.liu@kernel.org>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Dexuan Cui <decui@microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>
Cc: Vitaly Kuznetsov <vkuznets@redhat.com>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] Drivers: hv: util: Deregister the misc device if cn_add_callback() fails
Date: Sun, 13 Dec 2026 04:09:13 +0000
Message-ID: <20261213040916.1352999-2-oss.patchbox@gmail.com>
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

hvutil_transport_init() registers the misc device embedded in hvt and
then adds the connector callback. If cn_add_callback() fails, hvt is
freed while the misc device is still registered. The freed device stays
on the misc list, and the next misc_open() that walks the list, such as
hv_kvp_daemon opening /dev/vmbus/hv_kvp, reads freed memory.

Deregister the misc device on that error path.

Fixes: 14b50f80c32d ("Drivers: hv: util: introduce hv_utils_transport abstraction")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run the reproduction test.

Tested in QEMU/KVM (x86_64 defconfig + kvm_guest.config + KASAN,
HYPERV_UTILS=y) on hyperv-fixes 35c5d5ba4410. QEMU has no Hyper-V util
devices, so a test-only initcall registers the KVP connector id first and
then calls hvutil_transport_init() with the arguments hv_kvp_init() uses,
which makes cn_add_callback() fail with -EINVAL. Opening /dev/vmbus/hv_kvp
afterwards gives, without this patch:

  BUG: KASAN: slab-use-after-free in misc_open+0x266/0x2c0
  Read of size 4 at addr ffff888003c24520 by task busybox/73
  ...
  Freed by task 1:
   kfree+0x127/0x3b0
   hvutil_transport_init+0x53d/0x680

With this patch, /dev/vmbus/hv_kvp is removed on the failure, other misc
devices open normally, and there is no KASAN report.

 drivers/hv/hv_utils_transport.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/hv/hv_utils_transport.c b/drivers/hv/hv_utils_transport.c
index c3be5c570263..6804f5e302da 100644
--- a/drivers/hv/hv_utils_transport.c
+++ b/drivers/hv/hv_utils_transport.c
@@ -310,10 +310,12 @@ struct hvutil_transport *hvutil_transport_init(const char *name,
 	/* Use cn_id.idx/cn_id.val to determine if we need to setup netlink */
 	if (hvt->cn_id.idx > 0 && hvt->cn_id.val > 0 &&
 	    cn_add_callback(&hvt->cn_id, name, hvt_cn_callback))
-		goto err_free_hvt;
+		goto err_misc_deregister;
 
 	return hvt;
 
+err_misc_deregister:
+	misc_deregister(&hvt->mdev);
 err_free_hvt:
 	spin_lock(&hvt_list_lock);
 	list_del(&hvt->list);

base-commit: 35c5d5ba4410fcd61abc05df2103451822a79800
-- 
2.56.1

