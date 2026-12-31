Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699057;
	b=mylx1iocfxSvCKziRz3AOo1ra3ga9qUEv4Q5yXPoU60D7uWGCvrAeItmVCcBG1DU6P5O
	 onFTA5yXFO0UrPrLszkcYKeBtTVV64EmwhN1yyGHwiVrKDqd9xskuqQnGH4GMeDjHZmrO
	 tCR9zrlmOgadbeYSomqkWfTLxZJjoLRPzgU0jjR3iEXdq2huiTe/GKixTUGe9gHpbpVTi
	 ZrT6nnb7xc5gG4Zsb6VsE7yrqj/R+hunxHDRVdmoragqMepc4r7ksb2l4VGo/JJOjCBhO
	 2P74Jl61p8JWbSxB2DOXD/p9ASgetZQa4297VtTQYbPOttAAEXIbQ8xNZEhEhshDAog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699057;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=WtZc7kFssMFgl5X5ukmJltNi1jK/DDdV2IsPF6VTj+U=;
	b=joHPhGV/d+Gbkqr/AqwWaSEo8rHCLg+F/801p6AeBfx+UBL1zKn+znz+gnePaYB/fKce
	 VHID/sfqVDcbEVG5c8YBYxtsmPIcZyGWe4RrkCydS14qY5BRPNXeES3lLvkzUGFW0vrH7
	 3tFi0Uuc8aDfKvYFT/4B+XrYPXbNeAd8pSdFpNaS7YwmrTTbSXJZWoe2JmLOW6DmgEEtV
	 l4UYbY/CkXsBsvYQewf8dcVzsxWI1p7IAb0jiw9nZTJvAZvTAycR1EPQcBQ2q5lmmKsR7
	 25/z8Eu/pwKrl7i+c61AsaPMuMz7nZusgrwCO8BXdJWjLrZcb8WFShEcBQbQ+ZtaHdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Bde6zx7v;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42827606A683
	for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 06:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42827606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Bde6zx7v
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 9EF1220B7168;
	Wed, 30 Dec 2026 22:37:30 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 9EF1220B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798699050;
	bh=WtZc7kFssMFgl5X5ukmJltNi1jK/DDdV2IsPF6VTj+U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Bde6zx7vofQw8R4r3b4zlVCgdPdNGAw3X8UzdtFtjl6VOAEOzeiHqqJ5Pwuu549XX
	 L4yFde/cYzrdvtDwH2KlyZ+FGmt1ncQvwwudOaKE50gUQonAgSGmXWb5IgWieGhl8P
	 wKoVL8O8pZouUQkcpmw6TLJpjQzOrvirT6pO9l6Y=
From: Wei Hu <weh@linux.microsoft.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-hyperv@vger.kernel.org
Subject: Re: [PATCH v9 02/13] mshv: retain memory regions until unmap succeeds
Date: Thu, 31 Dec 2026 06:37:19 +0000
Message-ID: <mshv-snp-v10-reply-p02-weh@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-290232@kernel.org>
References: <20261026141512.2987985-1-weh@linux.microsoft.com> <20261228101345.4087506-1-weh@linux.microsoft.com> <20261228101345.4087506-3-weh@linux.microsoft.com> <sashiko-outbox-290232@kernel.org>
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

Thanks for the detailed review.

> - [Medium] mshv: 2M fallback in mshv_region_interval_invalidate() fails
>   on 1G SLAT entries
> - [Medium] mshv: incomplete quarantine for running VPs and
>   faults_blocked TOCTOU

The 2 MiB fallback is new in v9. The underlying problem is older: the
MSHV notifier can let a blockable invalidation proceed when revocation
fails. I'll keep the no-deposit fallback and the non-blockable rejection
in v10. Removing the fallback would lose a revocation attempt when the
split needs a deposit; allowing that deposit under the region locks would
reintroduce the reclaim issue. Quarantine blocks new ioctls; it does not
stop VPs that are already running or revoke their mappings. The remaining
failure needs a separate MSHV fix.

> - [Medium] mshv: TOCTOU race on faults_blocked in
>   mshv_region_range_fault()
> - [Medium] mshv: lost-update race on region->faults_blocked in
>   mshv_unmap_user_memory()

V10 rechecks faults_blocked under mreg_mutex before updating page records
or installing mappings. Explicit unmap also saves and sets the flag under
that mutex after draining in-flight faults, so rollback cannot overwrite a
permanent block recorded by the notifier.

> - [Medium] mshv: NULL deref in mshv_debugfs_partition_remove() after
>   init unwind failure

The debugfs remove helper now handles a missing stats entry. The driver
still leaves the partition initialized if rollback finalization failed,
so close can retry.

> - [Medium] mshv: hv_unmap_vp_state_page() frees overlay page on error
>   leaving dangling ptr

V10 is based on a tree containing 9af123660076, which preserves the VP
overlay backing after a failed unmap.

> - [Medium] mshv: -EAGAIN deposit retries discard partial progress in
>   movable regions

The fault retry intentionally revalidates the host pages and mappings
after dropping the region locks to allocate and deposit memory. An MMU
invalidation can run in between. The earlier completion count is not
enough to safely skip that prefix on retry.

> - [Medium] mshv: redundant GPA unmaps before finalization in
>   destroy_partition()

On close, v10 skips the preliminary unmap for initialized non-SNP pinned
RAM. It still checks finalization before releasing the backing and
retains the backing if finalization fails. SNP, movable, pre-init, and
MMIO handling are unchanged.

> - [Low] mshv: unchecked hv_call_withdraw_memory() in
>   mshv_partition_ioctl_initialize()

Init unwind now also logs a failed memory withdrawal without replacing
the original ioctl error.

Thanks,
Wei
