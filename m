Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452835;
	b=o9ZH+pY0jZphfLm+2k1ObIjADTQrD/XbmLRpIHWSgRb/ud1j2IlzjrW5r8VV31lohkQb
	 gwLyjMGjGv1uyfvHaHEZ95nptYTQb/xy1JgwiBR0OsYCNAYnr3jH8LtPubnosEzu/Al+c
	 21rbr8Sd5eROxWL5MvUxuTGImkq4aBgXXpNVqbRP/Gyrx/tFey032At02/GoxBBPufNe4
	 yHpULEi6PI2cWQRymCRcQ27JcJLt38jJ2ic2QKCmyEYDJSCjpkpk8p7Yv17YI+www1FVm
	 XpXcWkXcEHIoDwznHytbnTzE+8u7d2W4YQ0w+c36nrBBv4At6HeZ3tUHSz8GOnCUsEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452835;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=mUyGOssI/c9+uFlxSa8wtafuwOOKkepLBe0sZUkPEzo=;
	b=CEQ58ZbUnaUgcFZNjqxZJyZPE+wOQ4QyX6gAlbvrjt3v05eHOJE/ke19Vyy3ptrD4DIT
	 DsO14ouSue0npLysznXcDgsgHF4hKwayZ1j/WQyLgCrFCZhV6hwtsWc3EeQ4aZ36k3tzV
	 0wXtbB1U0rldYWyz5mATeKn7xregq0ePUUbW3DkmweZ2gygEwTxIegodwC0EQQ/LjeRvI
	 K0ZVRkNu6CDfqsT1PgkSq95xoiyybm6eEEaW4ko9p0nJQKXPVN2ECX9NADa+AKfhiE014
	 kxREDS/rDZKfNjfKgzBIJMBE3RxZSLj/aFWt2e3UHLyMk+TDPlwRpgTYvj78xxiJmJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=IUF5Ehln;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FD7F606A6AE;
	Mon, 28 Dec 2026 10:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD7F606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=IUF5Ehln
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 69EF820B7166;
	Mon, 28 Dec 2026 02:13:50 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 69EF820B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798452831;
	bh=mUyGOssI/c9+uFlxSa8wtafuwOOKkepLBe0sZUkPEzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=IUF5EhlnW0M8JYGu+vXvG1P5HkkKw3btHz5LsOQWk/4DRZpTz5k/OOObNmnWGXpyx
	 5jjdj5XKy3Bz5Ep4QzmmfhcHCjIj7bMa5B+oYoy0C8zF4nN8MzeHkUmL4Nd6fDJk6B
	 sDzNxp43gFgXs25feSTcukFzC7VPX5QXod2gmaGI=
From: Wei Hu <weh@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	weh@microsoft.com,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Anirudh Rayabharam <anrayabh@linux.microsoft.com>,
	Mukesh Rathor <mrathor@linux.microsoft.com>,
	Praveen K Paladugu <prapal@linux.microsoft.com>,
	Stanislav Kinsburskii <skinsburskii@linux.microsoft.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [PATCH v9 04/13] mshv: reject /dev/mshv opens until initialization completes
Date: Mon, 28 Dec 2026 10:13:26 +0000
Message-ID: <20261228101345.4087506-5-weh@linux.microsoft.com>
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

mshv_parent_partition_init() registers the /dev/mshv miscdevice early so
its struct device can be used by subsequent SynIC, scheduler, and
debugfs initialization steps. Because the device node is already
visible to userspace during that window, an early open() and ioctl() can
race with incomplete module initialization.

Gate mshv_dev_open() on a release/acquire readiness flag published only
after initialization completes, returning -EAGAIN while initialization
is in progress or during teardown.

Fixes: 621191d709b1 ("Drivers: hv: Introduce mshv_root module to expose /dev/mshv to VMMs")
Signed-off-by: Wei Hu <weh@linux.microsoft.com>
---
 drivers/hv/mshv_root_main.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
index 5230f517d8f0..f7ee3097d9e0 100644
--- a/drivers/hv/mshv_root_main.c
+++ b/drivers/hv/mshv_root_main.c
@@ -99,6 +99,8 @@ static const struct file_operations mshv_dev_fops = {
 	.llseek = noop_llseek,
 };
 
+static bool mshv_ready;
+
 static struct miscdevice mshv_dev = {
 	.minor = MISC_DYNAMIC_MINOR,
 	.name = "mshv",
@@ -2472,7 +2474,8 @@ static long mshv_dev_ioctl(struct file *filp, unsigned int ioctl,
 static int
 mshv_dev_open(struct inode *inode, struct file *filp)
 {
-	return 0;
+	/* Pairs with init's release after all device state is ready. */
+	return smp_load_acquire(&mshv_ready) ? 0 : -EAGAIN;
 }
 
 static int
@@ -2737,6 +2740,8 @@ static int __init mshv_parent_partition_init(void)
 	hash_init(mshv_root.pt_htable);
 
 	hv_setup_mshv_handler(mshv_isr);
+	/* Publish all initialized state before accepting device opens. */
+	smp_store_release(&mshv_ready, true);
 
 	return 0;
 
@@ -2753,6 +2758,7 @@ static int __init mshv_parent_partition_init(void)
 
 static void __exit mshv_parent_partition_exit(void)
 {
+	WRITE_ONCE(mshv_ready, false);
 	hv_setup_mshv_handler(NULL);
 	mshv_port_table_fini();
 	mshv_debugfs_exit();
-- 
2.43.0

