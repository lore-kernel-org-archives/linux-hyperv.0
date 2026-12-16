Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406691;
	b=MZKZ39yMGz/MTrnK55k/qBmtvjZqjo14vgs5ZzD2/qFIJ8dHNMKU8xXXFbzzPH0VHpvi
	 o1hEmiGp0+8tpCoe3ywvaU/h0g07oNiGtvKFQl7edOAna7GOes+TcfD6NBk+HYWsBDE/b
	 oqlxXiK7eZd0n6b3gWiM4+CHFIWD6osqrsYPJddU2qAQhSiOuIpO4MH4cRDyCz7xIKlrr
	 3pMCPpKQTyFn5CkycVaipnC0bPHoTDVtrwX8kSDbF+wqEa0EiTMy89ph2j+SZIEwAsdpR
	 xV8giOzQsk6/xIXl3HqgitSxjE35AKMc3rycwPGDbuZbnh8PVF5rWkXHLM3DQyWyloA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406691;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=k/LlEIhfseGgl3V4UmE8keCl3kZLxDJqAJcRPOqjTrc=;
	b=ke/3519s2dEv4GebxnXC7QHwpHJvOTboTdTiBWjIxAYF8zgQoJ7uM37eIP0oGH08Siga
	 0oOrJwL4lU3cDuT5JKRxVWdyG82UTYmHKB/GL3z8J2z2SpTnkg1mYCsfuYLUTAtyKYvZA
	 864DzlLdZQPYqAfwIePGcycY/BuqxANfyhDx4mdlnowIk5P340R4gWnWaPBnjh9O1wWQJ
	 V+uUyHZ+ENuZkSiuu1+9yvqFCDHId35gP5aXVhnAX0jt5uBQHhgMw5+xIB/PsWPBq1kX+
	 3wMZ64Ymof3UCltze4pTWQGembPvkrAIHeO9P83SBPk/aJROQvo/KyaIGobEcr91Lqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KY8tqwlW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCA0606A31D;
	Wed, 16 Dec 2026 07:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KY8tqwlW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A61DC1F00936;
	Wed, 16 Dec 2026 07:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797406690;
	bh=k/LlEIhfseGgl3V4UmE8keCl3kZLxDJqAJcRPOqjTrc=;
	h=Date:From:To:Cc:Subject;
	b=KY8tqwlWX9VbyRn2wXHWP1lFtTI82H5vXGPY2jpf96A03ERPKi6IfkHNoMDIKaX5a
	 n4g+3N7Rc2+i3FP/Ru7jxGrTBIPgzReeUyD1ADtOraYVK6U4r4XrvTOFwrirEpdGe3
	 d3pEuAp60+yhCsgG5PBXm90ZW5KT8S64Bxt3YwmB/YvRwjwB03DAg2JrN5xit74khK
	 tNuBB6AoV6Ngbmm1Id5epaNpvzXLbWYJ3LfOSSS0+d0zqBIRlJcA8N9fnCVVUPmEYb
	 2b5QVqqEbCobqFs6PmvgwfE+YoCgYDa8/FhDLNQq+FVr+i3O0ymLpBKzBAUl59v4g4
	 TiCQb6zt2q3OA==
Date: Tue, 15 Dec 2026 23:38:09 -0800
From: Wei Liu <wei.liu@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Wei Liu <wei.liu@kernel.org>,
	Linux on Hyper-V List <linux-hyperv@vger.kernel.org>,
	Linux Kernel List <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] Hyper-V fixes for 7.4-rc8
Message-ID: <20261216073809.GA3482128@liuwe-devbox-debian-v2.local>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/hyperv/linux.git tags/hyperv-fixes-signed-20261215

for you to fetch changes up to 93a045ac0282ae8ad66f6d8c17858cc489bea762:

  PCI: hv: Hardwire PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN to 0 (2026-12-14 16:33:27 -0800)

----------------------------------------------------------------
Hyper-V fixes for v7.4-rc8
  - Bug fixes in Hyper-V / MSHV IRQ chip and drivers
----------------------------------------------------------------
Andrey Misiurov (1):
      Drivers: hv: util: Fix transport teardown on util_probe() failure

Hamza Mahfooz (2):
      drm/hyperv: wait for flip_done instead of vblanks in commit tail
      PCI: hv: Hardwire PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN to 0

Jiale Yao (2):
      Drivers: hv: vmbus: prevent duplicate dynamic IDs
      Drivers: hv: vmbus: copy dynamic IDs before dropping the lock

Mohammad Shahid (1):
      x86/hyperv: use pointed-to type size for page table offsets

Naman Jain (5):
      x86/hyperv: Set irq_retrigger for root partition PCI/MSI irqchip
      x86/irq: Use irq_chip_retrigger_hierarchy() in fixup_irqs()
      x86/irq: Use irq_chip_retrigger_hierarchy() in msi_set_affinity()
      x86/irq, iommu/amd, x86/hyperv, PCI: Drop redundant irq_retrigger inits
      mshv_vtl: Recheck pending work with interrupts disabled

Shradha Gupta (1):
      tools: hv: Zero unused bytes in KVP pool records

Yuho Choi (1):
      mshv: Don't free overlay pages after a failed unmap

 arch/x86/hyperv/hv_crash.c                  |  8 ++---
 arch/x86/kernel/apic/io_apic.c              |  2 --
 arch/x86/kernel/apic/msi.c                  |  4 +--
 arch/x86/kernel/hpet.c                      |  1 -
 arch/x86/kernel/irq.c                       | 18 +++++-----
 drivers/gpu/drm/hyperv/hyperv_drm_modeset.c | 24 +++++++++++++
 drivers/hv/hv_kvp.c                         |  5 ++-
 drivers/hv/hv_snapshot.c                    |  5 ++-
 drivers/hv/mshv_root_hv_call.c              | 28 +++++++++++++---
 drivers/hv/mshv_vtl_main.c                  |  4 +++
 drivers/hv/vmbus_drv.c                      | 52 +++++++++++++++++------------
 drivers/iommu/amd/init.c                    |  1 -
 drivers/pci/controller/pci-hyperv.c         | 12 +++++--
 include/linux/hyperv.h                      |  1 +
 tools/hv/hv_kvp_daemon.c                    | 15 +++++++--
 15 files changed, 127 insertions(+), 53 deletions(-)
