Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699060;
	b=oxCEHC9w5mlEeKpbA7qeRA4QUA7wd7c8frnM1Ssme+Vh0Rfq9Amuc/Gu6TYIflmoAUW4
	 5LoVgKYJylN4St+i7OrGWVnvDtT251sBVRqTu3Ep9ySifE2gpV7NikR/ve8gbYU6zg2P4
	 ZoUN15rHEWK5DMlPY6zGGuapXkvI5/eHLWjvqOc3bn/aCTJRp/VTZMmDvCKHa8Oi6KgB5
	 ayJyeRCzQ0vV41Kq31FL3eNdw3B8JJ1CnsIbFNLMu6OqYQSpqf83kvOGDzJnEqVunvVQ/
	 MBnK8IC9IAFcnmUPG9KUJ3FR75N9AkBw/R9e7k0dnSJmNBPQiAd/AlUVUdYtOAjWkOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699060;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=Pe/Wpb6b5Os849tDimnJPKlAiG28ndcNa+nEHZ+BQjE=;
	b=FMepWulyv4ZZrocmXI4nlsvO01+TYCdq8zc0kqqPCWrRaqHACv75wIdlzxfsVKHcDEFC
	 GKpkSQp4ZRFBLaQgpHB4lp5woWEVK7Oah28SbbgbKNamXh24MqL2Pg7WaE0VXbCFbaSVy
	 gET+92KlfMw1pX1cjWeAXTruJLfiCCNJicbVp0aWy2CItMNPpboUkvuRLxWGqtDdqkmmq
	 gS//px1k1q6E6LbujdJ27xpl+MtTeP2WhS5WDP8IBE5TijkjBqWYNfzxGKdhSfWCjSgvQ
	 0wy+1Yg6TcQHFirb+zuPl6R1jznubBbmKd3wOF+8JOBki/mQB6UnkOFl0jEnCoRbxqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=jZJcEEjg;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB6AB606A685
	for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 06:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB6AB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=jZJcEEjg
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 3A4B820B716E;
	Wed, 30 Dec 2026 22:37:34 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 3A4B820B716E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798699054;
	bh=Pe/Wpb6b5Os849tDimnJPKlAiG28ndcNa+nEHZ+BQjE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jZJcEEjgFoWI5w1Yu/nTxIbg8L1T02O+tiufp0rH5wglWd0vguIGFslkP0dHqDfyO
	 MleMYDoAJ0wK/hAeIwCEl0qm2wph/GBOHoFHMMep8BSp0AScqmtcVaIShC/V7pYTqI
	 kkI+XxcIc7i0hCyja1PSvV4qrMdVDXPxAuYIbKU8=
From: Wei Hu <weh@linux.microsoft.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-hyperv@vger.kernel.org
Subject: Re: [PATCH v9 08/13] mshv: track per-page host access for encrypted regions
Date: Thu, 31 Dec 2026 06:37:22 +0000
Message-ID: <mshv-snp-v10-reply-p08-weh@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-290222@kernel.org>
References: <20261026141512.2987985-1-weh@linux.microsoft.com> <20261228101345.4087506-1-weh@linux.microsoft.com> <20261228101345.4087506-9-weh@linux.microsoft.com> <sashiko-outbox-290222@kernel.org>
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

Thanks for pointing out the cleanup and scan costs in the PFN audit.

> - [High] mshv: IRQ-off xa_destroy() stall and slab bloat in PFN
>   duplicate audit

For v10 I'll erase the successfully inserted PFNs one at a time and
reschedule periodically outside the XArray lock. xa_destroy() can
then handle any small remainder from a failed insertion rather than
walking the whole populated array with interrupts disabled. The alias
checks, including the checks against retired regions, stay in place.

> - [Medium] mshv: quadratic O(M * N) PFN rescan under pt_mutex on region
>   mapping

This doesn't reduce peak temporary slab usage or eliminate the scan of
existing pinned PFNs under pt_mutex. Rescheduling doesn't drop that
mutex. I'll defer changing the scan or adding a persistent PFN index
until measurements show that the cost justifies the extra bookkeeping.

> - [Medium] mshv: bitmap_fill() overflow in
>   mshv_region_host_access_init() near UINT_MAX

Thanks for catching the arithmetic wrap. I checked the allocation path
on the posted x86-64 base. Every affected page count requires exactly
2 GiB for the four bitmaps: BITS_TO_LONGS() rounds in 64-bit arithmetic.
That exceeds the kmalloc() size limit, and kvmalloc() rejects requests
above INT_MAX before trying vmalloc(). The allocation therefore cannot
succeed, so neither bitmap_fill() call is reached. The reported
incorrect host-access state cannot occur on this base.

> - [Medium] mshv: single-partition PFN audit allows cross-partition SPA
>   aliasing

The PFN audit is intentionally partition-local: it protects MSHV's
per-partition bookkeeping, not cross-partition isolation. Hyper-V is
responsible for enforcing backing-page ownership and permissions across
partitions. MSHV relies on Hyper-V to reject conflicting changes without
changing that page's state. I'll keep the audit partition-local in v10.

> - [Low] mshv: undocumented locking contract on new host-access fields
>   and helpers

For host-access state, v10 documents that pt_mutex serializes the live
ioctls. Final reclaim is exclusive after the last partition reference
and takes mreg_mutex. This documents the locking; it doesn't change it.

> - [Medium] mshv: per-4K-page atomic assign_bit() overhead in host-access
>   updates
> - [Medium] mshv: mshv_region_share() demotes 2M pages to 4K on unaligned
>   run ends

I ran three four-vCPU, 1 GiB Cloud Hypervisor SNP guests on each revision,
using the same VMM and images on Hyper-V 10.0.29708.1003. Median
v9/v10 launch-to-login time was 19.23/19.28 s, and API shutdown-to-exit
was 308/320 ms. The region bitmap-update loops used 21.49/21.87 ms of CPU
over the guest lifetime, including 10.72/10.96 ms in terminal reclaim.
The ioctl bitmap-update loops used another 4.17/3.77 ms. These are loop
costs including bookkeeping, not timings of the bitmap operations alone.

Terminal recovery used both page sizes and completed the full 1 GiB:
v9 submitted 207-252 batches of 4 KiB entries (32,256-33,280 entries)
and 2-3 batches of 2 MiB entries (447-449 entries). V10 submitted
242-268 and 2-3 batches (32,768-33,280 and 447-448 entries). These
are helper-level batches, not counts of internal hypercall retries.

This covers mixed-granularity recovery on normal shutdown, not an
injected live PSP failure. The Linux bases differ, so the elapsed times
don't isolate any one patch. I'll keep the bitmap updates, state-run
recovery, and 2 MiB checks unchanged for v10.

Thanks,
Wei
