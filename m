Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452828;
	b=oSrYiUI3ZLFfMG40/f5QEM4rSZ1+dE3d/fP+liABQ4HmPokuKObuYQqhRVyHNsC02+sv
	 4jXmt1U6fhW/exqhOIuI2z03GnDEUTf9wnH4SZULIJWyLCXZAMXe70yPkgKFEcNd1bHln
	 hrGAFWzBCmi31fH+cXWWCVXZ1WwfSatJ3ylDBYqElJZUlSQ4FX7eKcOewJL8IPcu985/m
	 8lTcmN3624HROZFxNDbJDrAxCRaPTpSujNTv9CQtXHj3XI04WATgrKDXMl6kw/tZ3BvqR
	 NmS9NVA6OPOw2X5TXcgDOa7GNW+L141fCrVmQjq3LZ1qf86EceMimtAmnlV6snZFNcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452828;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=bA8vSBc6yOp0mPY4DVQ7rl3gtGFvwU2dkXHZ1/J0UG8=;
	b=CVmKs4bCuRoYmNYQZ9GHqO+bJUX7OVBKL+9yi0II2GpaLz3gPSgGBJt6iX56NF9axWn+
	 +se4v/ebFwUUmnDi/9kXOVT8JLhNb70GBlBeINHuzlM7HQYiCc+SPimD+XhLXrMs79D8o
	 +2v64ccDBsWuuyz7F5kvHVbDDBXPOgXKkACVB9LJL2zfCa+nQPpB9lP6yBSq5IxoMUOol
	 Bv4dagzeolNEmPwQobAp0dM9HJKtjhIxNF2iPWaQmT3O2gKHtTDcNak20TE8BWyLw/TVi
	 FaaS1RyDq5VeoJDBDQFMqe39g3FtTkAWbzcmp9RsgHImDsBc5hbQRVXoW/tI27OVJTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ULnOUyFp;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4556606A31F;
	Mon, 28 Dec 2026 10:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4556606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ULnOUyFp
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id EC71B20B7166;
	Mon, 28 Dec 2026 02:13:42 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com EC71B20B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798452823;
	bh=bA8vSBc6yOp0mPY4DVQ7rl3gtGFvwU2dkXHZ1/J0UG8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ULnOUyFpKz/Tm8/OK6b5NGVEn7q6XP1NxCUwpttzN9GHY6ruLzQ2gwH7JM3vxXRj5
	 ySisLYcKnMdIAGRLi4TrVNv8h1o+nu0pQkw0wSea7omtVpdhig5MC3jQIvymntd+mN
	 qB60cFiYbvPAAij1wU1KfEedbOmsSE0CgWinc0po=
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
Subject: [PATCH v9 00/13] mshv: add SEV-SNP support for MSHV root partitions
Date: Mon, 28 Dec 2026 10:13:22 +0000
Message-ID: <20261228101345.4087506-1-weh@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261026141512.2987985-1-weh@linux.microsoft.com>
References: <20261026141512.2987985-1-weh@linux.microsoft.com>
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

This series adds support for creating and managing AMD SEV-SNP
confidential virtual machines through the Microsoft Hypervisor root
partition driver.

The series adds fixed-size MSHV UAPI definitions, the required Microsoft
Hypervisor ABI definitions and hypercall helpers, per-page encrypted
host-access tracking, ordered encrypted-memory teardown with retired-
region reclamation, partition ioctls, capability discovery, SEV-SNP
processor-feature defaults, and nested-root SynIC handling.

Four prerequisite fixes lead the series. The first verifies that all
PTRS_PER_PMD entries of a candidate 2 MiB step in region->mreg_pages[]
are present and map consecutive PFNs before mshv_chunk_stride() returns
a 2 MiB stride, preventing large-page map or encrypted host-access
hypercalls from acting on the wrong physical pages after partial THP
unmaps or holes. The second makes memory-region unmap ownership
explicit, retains mappings, pinned pages, the partition, and the module
whenever checked hypervisor unmap cannot prove cleanup, quarantines VP
ioctls and tears down movable MMU interval notifiers on quarantine, and
avoids direct reclaim under region locks. The third publishes and
withdraws per-CPU SynIC pointers safely around MSR setup and teardown so
interrupt readers cannot observe mappings after initialization failure
or CPU teardown. The fourth rejects /dev/mshv opens until driver
initialization completes.

v9 is based on hyperv-next (Linux 7.4-rc1):

  0badbe57726d69c80f1b934556858c7466f27765

The complete series also applies cleanly to hyperv-next~1
(ff787614e073) and to hyperv-next merged with hyperv-fixes
(93a045ac0282ae8ad66f6d8c17858cc489bea762). Note that hyperv-fixes commit
9af123660076 ("mshv: Don't free overlay pages after a failed unmap") is
not yet an ancestor of hyperv-next; patch 2 leaves
hv_unmap_vp_state_page() and hv_unmap_stats_page() untouched so this
series merges cleanly alongside 9af123660076 without conflicts.

Changes since v8:

  - Rebase onto hyperv-next (0badbe57726d69c80f1b934556858c7466f27765)
    and reuse upstream hv_call_get_system_property() in patch 11 instead
    of duplicating inline HVCALL_GET_SYSTEM_PROPERTY calls.
  - Address v8 review feedback and hardened edge cases across the four
    prerequisite fixes (patches 1-4):
    * Patch 1: pass &region->mreg_pages[page_offset] into
      mshv_chunk_stride(), guard against NULL entries and page_count
      smaller than PTRS_PER_PMD, and verify full 2 MiB PFN contiguity
      before returning a large-page stride so split THPs or holes fall
      back to 4 KiB traversal cleanly while preserving 2 MiB and 1 GiB
      large-page mapping.
    * Patch 2: issue initial movable NO_ACCESS mapping outside
      mreg_mutex, add hv_call_map_gpa_pages_nodeposit() for movable GPA
      faults so hypervisor memory deposit happens after releasing
      mreg_mutex and mreg_fault_lock, wrap MMU interval notifier
      NO_ACCESS remapping in memalloc_noreclaim_save()/restore() without
      depositing inside the notifier, return true for blockable notifier
      ranges, guard GPA range addition against u64 overflow, reject VP
      ioctls on quarantined partitions, and unregister movable interval
      notifiers when quarantining a partition.
    * Patch 3: check SynIC page PFN != 0 before enabling SIMP/SIEFP MSRs
      and withdraw per-CPU spages pointers and SINTs before disabling
      overlay MSRs on teardown.
    * Patch 4: split out the orthogonal /dev/mshv open-readiness gate
      (mshv_ready) into its own prerequisite fix.
  - Split v8 patch 6 into three stacked patches (patches 8, 9, and 10)
    for reviewability:
    * Patch 8: per-page host-access tracking bitmaps, hardened
      hv_call_modify_spa_host_access()/mshv_modify_host_access() with
      strict permission/direction flag validation and contradictory
      completion-on-error normalization, backing PFN alias auditing, and
      mshv_region_reclaim().
    * Patch 9: ordered SEV-SNP partition teardown and retired-region
      reclamation (incorporating design work originally developed by
      Chris Oo):
      - Add non-logging hv_call_set_partition_property_raw() returning
        raw hypercall status so expected state rejections for never-
        runnable or never-imported SNP partitions are handled cleanly.
      - Retire unmapped or partially-failed SNP pinned regions onto
        pt_retired_regions while the partition is initialized, allowing
        early userspace UNMAP (e.g., OpenVMM drop) while retaining
        backing PFN-alias protection until post-finalization reclamation
        and checking u64 overflow on retired-region overlap checks.
      - Order SNP partition teardown cleanly: best-effort active +
        retired unmap -> best-effort VP suspend/SEV-control clear,
        isolation-control clear, and INSECURE_DIRTY transition ->
        hard-gated VP cleanup and partition finalization -> hard-gated
        active + retired host-access restoration and unpinning,
        quarantining the partition (and finishing movable notifiers) on
        failure. Ensure initialize-error unwind leaves teardown state
        consistent.
    * Patch 10: wire the five SEV-SNP partition ioctls, enable
      MSHV_PT_ISOLATION_SNP with explicit non-SNP -EOPNOTSUPP vs unknown
      -EINVAL validation, serialize SEV-SNP AP creation under
      partition->pt_mutex (avoiding vp->vp_mutex, which secondary vCPUs
      already hold while blocked in MSHV_RUN_VP waiting for AP_CREATE)
      with HV_X64_REGISTER_SEV_CONTROL rollback on error, and address
      the v8 review on NULL vp_register_page dereference in
      trace_mshv_hvcall_dispatch_vp() via mshv_vp_interrupt_pending(vp).
  - Restrict safe default processor-feature initialization in patch 12 to
    SEV-SNP partitions so legacy v1 MSHV_CREATE_PARTITION callers preserve
    their existing default CPU features; fix BIT_ULL() usage, single-copy
    v2 UAPI handling, and MBZ validation for unused pt_cpu_fbanks entries.
  - Gate MEMREMAP_DEC in patch 13 (mshv_synic_map_shared_page()) on
    ms_hyperv.paravisor_present && ms_hyperv.shared_gpa_boundary to match
    drivers/hv/hv.c and avoid failing L1VH root init under CC_ATTR_MEM_ENCRYPT.
  - Keep strict 80-column formatting across all thirteen patches (0 errors,
    0 CHECKs, 2 remaining 99-column long-identifier lines in patch 7).

Verification:

  - Full x86-64 W=1 kernel and modules build (tree d696c5508268): PASS
    (0 warnings in all 9 changed files).
  - Per-patch x86-64 (CONFIG_MSHV_ROOT=m) and ARM64 (CONFIG_MSHV_ROOT=y)
    W=1 affected-object builds (26 builds across patches 1..13): PASS
    (0 warnings, 0 errors).
  - Strict checkpatch at 80 columns on all 13 patches: 0 errors,
    0 CHECKs, 2 long-identifier warnings in patch 7 (0 warnings at 100
    columns); git diff --check PASS on every patch.
  - Exported headers_install and UAPI layout assertions for x86-64,
    x86-32, and ARM64, plus x86-64 and ARM64 Rust bindgen: PASS.
  - 13-case MSHV host-access, reclamation, and 2 MiB chunk-stride KUnit
    suite under QEMU TCG (including real PMD_ORDER folio contiguity,
    replaced-subpage, NULL-hole, and mixed 2M/4K chunk-transition
    cases): 13/13 PASS.
  - Exact 13-patch git-am replay on hyperv-next (0badbe57726d),
    hyperv-next~1 (ff787614e073), and hyperv-next merged with
    hyperv-fixes: PASS (all 13 intermediate trees match on hyperv-next).
  - Nested-host SEV-SNP hardware runtime validation on Azure Linux Dom0
    (tree cc5a66c4dc3c -- executable-identical to final tree d696c5508268,
    which only relocates a 12-line kernel-doc comment in patch 2 -- with
    separate local nested-root boot prerequisites excluded from this
    submission, and a local runtime-only revert of upstream 0badbe57726d
    "mshv: remove deposited pages from direct map", which currently
    faults on Dom0 root partitions when hv_call_map_vp_state_page()
    returns a previously deposited PFN removed from the direct map):
    * 13/13 single-stage lifecycle checks (7 SNP + 6 non-SNP) plus 110
      consecutive SNP teardown/reclamation stress cycles (65 mixed-
      stress, 35 retired-region, 10 map-before-secure): PASS (0 dmesg
      diff, 0 hypervisor page leak).
    * 4-vCPU / 1-GiB SEV-SNP boot-to-login with mshv_hvcall_dispatch_vp
      tracing: PASS (13.7s, 133,922 events on NULL vp_register_page,
      host dmesg unchanged, clean finalize/withdraw/delete).
    * Cloud Hypervisor common_cvm::test_focal_simple_launch: PASS
      (344.3s, 1/1 passed, clean finalize/withdraw/delete, 0 non-docker
      host dmesg lines).
    * 2-vCPU / 512-MiB non-SNP boot-to-login smoke: PASS (19.8s,
      217,604 dispatch events, 904 nonzero IRQ vectors).
    * Exact baseline HvPartitions=1 / HvVirtualProcessors=16 /
      HvTotalPages=150786 preserved after every test.

Link: https://lore.kernel.org/linux-hyperv/20261026141512.2987985-1-weh@linux.microsoft.com/

Wei Hu (5):
  mshv: verify 2M physical contiguity before using large-page stride
  mshv: retain memory regions until unmap succeeds
  mshv: clear SynIC mappings before freeing them
  mshv: reject /dev/mshv opens until initialization completes
  mshv: set up own SynIC registers on a nested root partition

Wei Liu (8):
  mshv: add SEV-SNP UAPI definitions
  mshv: add SEV-SNP PSP request hypercall
  mshv: add SEV-SNP isolated page hypercalls
  mshv: track per-page host access for encrypted regions
  mshv: add ordered SEV-SNP teardown and retired-region reclamation
  mshv: wire SEV-SNP partition ioctls
  mshv: detect and report SEV-SNP support at init
  mshv: use safe SEV-SNP partition CPU feature defaults

 drivers/hv/mshv_regions.c      |  854 +++++++++++++---
 drivers/hv/mshv_root.h         |  109 +-
 drivers/hv/mshv_root_hv_call.c |  421 +++++++-
 drivers/hv/mshv_root_main.c    | 1954 +++++++++++++++++++++++++++++++-----
 drivers/hv/mshv_synic.c        |  208 ++--
 include/hyperv/hvgdk_mini.h    |   31 +
 include/hyperv/hvhdk.h         |  124 ++-
 include/hyperv/hvhdk_mini.h    |   53 +
 include/uapi/linux/mshv.h      |  130 ++-
 9 files changed, 3349 insertions(+), 535 deletions(-)


base-commit: 0badbe57726d69c80f1b934556858c7466f27765
-- 
2.43.0
