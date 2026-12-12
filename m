Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079644;
	b=p6/iP8+0Bv5Ovs68vFyNHtwSPmJHoFuM3cjimdQoG9HLCpSzmcXjrAnx5r7jhTQWZ2h4
	 FeIDAtfx6JwXd1PktVBBI7NpTQBCqKCItB46ukMsZAmYi5LXEeJXkHmLR5ZDprNhIpNao
	 BvX3ynE5DDczJCzxrZb4Oou78+XPUhcfV2SdY4Pre1TMgq4rEE8tpfGKn3R5Xw2BKd4Nk
	 a8xvnc23e6nap6C3WLGNzo3qGNDXdL1wVUhAOvqfHXyuxpUzHFVBwAzwfDS+xNYpV9O2R
	 CL9NLZklxb/sb4on3T9lfI93LuxydgcpPUFSmFMQn+P+vAxQkyEU504+AvdHmgFU+4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079644;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=gW0yS1F1dA+f4OEnvRkDkKe5W8BIebbTQvlStx20Zrg=;
	b=WRfZuGWdMaXvqR9na1tUM4ItJStn/yybr0Aoa3aym7kVnNUb+A+5NObrWdVaM0sHDNtf
	 x9glbnH++7hcGhVQnsv4QWRSmy0/hc8/nSwBbdEn8OQ4cJE9Q22OEyU5VLxZqOdILFcfE
	 KoK4bno9qa0ChC66CO12kELXyq9FFj8F3LIy1nNT6Pblzy5CodNG+8rgGdS+KOSjEM6el
	 +iTbP37TY2JIP8qJj0aDKcvFzgrff3XGjOdvzaj93vl0DD41fJi9l6YlT1EmgGFptxJSn
	 zQ+m7UzaJ7zl5Hwof8UQtjEMU7m3JHiorjemR0iQVSb2ZTgCJhUNEIDGqX1Num3wSgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=gZ7VzWn7;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D014A606A6B1;
	Sat, 12 Dec 2026 12:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D014A606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=gZ7VzWn7
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 1CD2F20B716B; Sat, 12 Dec 2026 04:47:19 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 1CD2F20B716B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797079639;
	bh=gW0yS1F1dA+f4OEnvRkDkKe5W8BIebbTQvlStx20Zrg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gZ7VzWn7goMPIKft9Jv+mIkysrNxodnbkwJ1mqeldzL8YcKtIrLr+VaSOhDm2VYHE
	 ATF6m5PUSsEPvYMyTdi44+8ab+1NRTgfBgsxgmSlBONeqlDxEJ4S/oyDdnK7oQ4wRb
	 /0AqJFS77hgKVynJU+aiCjVPkhSE0CrGd2JVX6A8=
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
Subject: [RFC PATCH 5/7] x86/cacheinfo: Don't return the AMD L3 attribute group before it is set up
Date: Sat, 12 Dec 2026 04:46:13 -0800
Message-ID: <20261212124607.1623011-14-ssengar@linux.microsoft.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1442; h=from:subject; bh=aaunSrX05btJ/dYI+QT7/OPWVQIZABfgo0AG9CoNUnQ=; b=owGbwMvMwCEWLbPt5a+0zmWMp9WSGLJlnSSf2Z1uuX7ocGktB8vF9Xt3nVm9vag86rTa2g8Pcre9 Kppxp6OUhUGMg0FWTJGlb2XWmY7a/8VBp2Z5wsxhZQIZwsDFKQATSRZh+CvJ/Ce0znbJmsBduj/yjk 1Rdn784O2pZR9aNKItf91kzzdjZDj2/lCPZ+u6bX53t2ou5fQ35F8YXvisQFthY3fg02xlOy4A
X-Developer-Key: i=ssengar@linux.microsoft.com; a=openpgp; fpr=3F2932AC0DF7420672238910E09B0C5566708427
Content-Transfer-Encoding: 8bit

cache_get_priv_group() returns cache_private_group for the L3 caches
with an AMD northbridge. The attributes of the group are allocated by
init_amd_l3_attrs() the first time it is called. If that allocation
fails, the group is still returned, without attributes, and the next
call tries to allocate them again. When that succeeds, the group
changes while sysfs may still be reading it for the cache device that
got it before.

That doesn't matter while the cache devices of the CPUs are created one
after the other, but the next patch changes cacheinfo to create them for
several CPUs at once.

Return NULL until the attributes are set up, so that the group doesn't
change once it has been handed out. A cache device which doesn't get
the group has no files from it either way.

Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
---
 arch/x86/kernel/cpu/amd_cache_disable.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/x86/kernel/cpu/amd_cache_disable.c b/arch/x86/kernel/cpu/amd_cache_disable.c
index 9ab460bc11a2..df4c3689febc 100644
--- a/arch/x86/kernel/cpu/amd_cache_disable.c
+++ b/arch/x86/kernel/cpu/amd_cache_disable.c
@@ -280,6 +280,9 @@ const struct attribute_group *cache_get_priv_group(struct cacheinfo *ci)
 	if (nb && nb->l3_cache.indices)
 		init_amd_l3_attrs();
 
+	if (!cache_private_group.attrs)
+		return NULL;
+
 	return &cache_private_group;
 }
 
-- 
2.43.0

