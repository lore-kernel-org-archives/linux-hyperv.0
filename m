Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699061;
	b=oEEXLcSmKEsmiYawuu5bzd94KUlTUkIr81kr8JavTzK7YS2Ld2A8A6r0N3hBSjYfPy5G
	 waeb5gZV6MRhVDXY4DeJX5EkQmCqVRzw3OAmuezJV8XhI0oZjY1YGUgQoAC0tNmLKh4vJ
	 X37iiWkVrBFWwefuYJXAOzFkCK+5SJQCpANQqNlsT2BSHjZxR5jv+7Hd+/uA3EgV/zPj3
	 lGzlBhcVP/FxOGSUu4JzDuckmEPBXc+9gv/VDC/YYwT6TtNs3RGMHF6OpCdsuZwnpvQQn
	 CxmHpJ/aZ1DnmQEdw70Oo+OFkIG0+4xCCMGDYjWy7/nsirPWSeMqbs9uUu+O56XBGVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699061;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=mpzI2pGXtD+M349Kg6Yo4ZcMdf8orSk46b0Te+7nFN0=;
	b=4EBzaDH6RwR8x1NNLa7DHwtrRGGFJbvkw07G6GoBIeEUV+Flq5F28S03N0C44nddbru6
	 B9uDcbYkPbU0VdMABGdjdEgYD/n/ykeN1mEMgGIRj9nplpG7PQwOxlnBt5j6ZdCe5hlEy
	 4GjhPqyTJfC0UkdiGuHMrzTiV9Ai9qBliB5LzkfY9f6PQH5QUaRnLvOFJzQddxg8Gx3jg
	 kxWJBTvJgsobHzPJ8XiD3OCziowaymA4EzmUhBTZWWUJWC+AQ2vUBNDWRA+yf6WRAgog/
	 jn/CVrKolsbmjSciCSf/llWK/xTCOCt5IzBCXL8VwvV1Z9HdKoXdUPboANRPhj/MARA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=a5QU1b8j;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96419606A685
	for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 06:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96419606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=a5QU1b8j
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id C85A620B716A;
	Wed, 30 Dec 2026 22:37:34 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com C85A620B716A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798699054;
	bh=mpzI2pGXtD+M349Kg6Yo4ZcMdf8orSk46b0Te+7nFN0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=a5QU1b8jAzfZN6zgN++vQ8Tli5btaiLDlb3Tmxg7UtINFVzDuPKRh1aqNRxNq8kpX
	 tvDXAM3jVvrXU/7aQckmpLCOES5Uw/ZJgTA2fCHYda8mJcYeSLcC7MmnZXwU6t52ot
	 24jNVgRIG5qc4aA+rJ4Vs4CHf5UbRP4llAVA5KdI=
From: Wei Hu <weh@linux.microsoft.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-hyperv@vger.kernel.org
Subject: Re: [PATCH v9 09/13] mshv: add ordered SEV-SNP teardown and retired-region reclamation
Date: Thu, 31 Dec 2026 06:37:23 +0000
Message-ID: <mshv-snp-v10-reply-p09-weh@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-290227@kernel.org>
References: <20261026141512.2987985-1-weh@linux.microsoft.com> <20261228101345.4087506-1-weh@linux.microsoft.com> <20261228101345.4087506-10-weh@linux.microsoft.com> <sashiko-outbox-290227@kernel.org>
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

Thanks for the review.

> - [Medium] mshv: NULL deref in partition_debugfs_remove() on failed init
>   rollback

This is the same missing stats entry noted on patch 02. V10 checks for
the entry before removal and still lets close retry finalization.

> - [Medium] mshv: hv_call_set_partition_property_raw() misses
>   hv_deposit_memory() retry

The two teardown property writes don't use the userspace passthrough
deposit-and-retry path. That's also how the 6.6 and 6.18 Dom0 teardown
paths worked before the raw-status helper was introduced. A failure of
either write doesn't skip the checked finalization, and we still retain
the backing if finalization fails.

I traced the final raw statuses after any async completion on Hyper-V
10.0.29708.1003. For three normal v10 SNP guest shutdowns, clear-control
returned 0x0 and INSECURE_DIRTY returned 0x100000000 (success in the
low 16 bits). Incomplete cases that reached the writes returned 0x7
or 0x1005 for clear-control, and 0x7 or 0x100000000 for INSECURE_DIRTY.
The created-only case did not reach either write. None of the observed
statuses matched hv_result_needs_memory(), and the partition and pin
counts returned to baseline. I'll leave the retry policy unchanged in
v10; this does not rule out a memory-needed result on another setup.

> - [Medium] mshv: unbounded pt_retired_regions scan under spinlock on
>   region creation
> - [Medium] mshv: missing cond_resched() across small regions in
>   mshv_check_dup_pfns_list()

For the scheduling points, v10 checks retired overlaps under pt_mutex
after dropping the active-list spinlock. It also reschedules between
regions in the duplicate-PFN scan so the inner-loop check isn't the
only opportunity to yield.

> - [Medium] mshv: redundant mshv_region_invalidate() pass in
>   mshv_region_destroy()

The second invalidation scans the already-cleared array; it doesn't
unpin the pages again. On the 1 GiB SNP guests I matched the destroy
scan to the earlier reclaim of the same partition's 262,144-page
region. The median wall time for that second pass was 0.255 ms on v9
and 0.257 ms on v10 (three runs each). I'll keep it for now rather than
change the per-region reclaim ordering or add a skip without tracking
that invalidation completed.

Thanks,
Wei
