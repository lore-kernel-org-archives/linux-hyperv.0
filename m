Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289442;
	b=FEOun+LRhMVfBu9L0V/w3XWB8DN2iXsUzKwg7flVPoppXPCgOY9Dke7GoAQbATh72+pb
	 xdgdsZzY51ETKh4remAGGnzDUJoheuxFS08E5a0KGY2pQCiUIqTeJwSIQT0+oAJ03xXEz
	 97Lpv9cyOnV5K5fg/bAu1CScpohuoYnR2KXTTKwUnpMA+47JKlWpRHtYocjNKLIRyGVQ4
	 5Me6bGzwtjnY/A8tEJaREbi86yFSdAbE8ewSVKMdolXbM8at/ZIzXnG65wLiEQ4X4hAlS
	 0T8PQnCxXSHvvxpCh7xnWWl8g/AhAPb+mhbZIXa4Tq2N+ka4xxKZ5DtWq1QBR/eQ2Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289442;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Spam-Status:X-Spam-Checker-Version;
	bh=Ji1o1VoS4yP15YNTN7lnkLB0BEQARlG0qM16rpzVvTA=;
	b=lje8BfP2j5fPfktoBREjKZrnPV2vJwh0JfR8UYAlu+D0cdsIOkL+wrleEOWb/k9FGUq8
	 EGwq5OY+cK0vA5zrjlbsmlPtCMncJtR/5rOrEqY6DlTTz/pzBlJK+l/l71hY7OIllor+P
	 fASFGUYlkx4rZdZtcFJIsfKSGbkOgmd6Cm7KiZoINmFbHZ44XX21b/0tK9EdBTsif3Hkb
	 p0wvV4yC3qpz3eP4zvWoJKdrUjshohIiZPGYCgI+NijtUSL4DM7EF1hZrEP6C3wqR+D+6
	 sFpD4U109+gRCLU2YKNrVfEp7zwJWW+iZ9XtvjmBik77I87GUoFEtPXsiRuPTY3xung==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=QRrlBc9w;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37277606A31D;
	Mon, 14 Dec 2026 23:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37277606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=QRrlBc9w
Received: from tdc1963028431.internal.cloudapp.net (unknown [4.206.51.9])
	by linux.microsoft.com (Postfix) with ESMTPSA id DEAC220B716A;
	Mon, 14 Dec 2026 15:03:54 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com DEAC220B716A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797289435;
	bh=Ji1o1VoS4yP15YNTN7lnkLB0BEQARlG0qM16rpzVvTA=;
	h=From:Subject:Date:To:Cc:From;
	b=QRrlBc9wVyRSxz/tFnH71GjRWxJKwwRuVr0awwjAvtoKfZUs6nXJ1Fbc9fajtoGcP
	 cG9La3aXmLPClvoeuAKqyjE6WBqSNb1gSRNQWxbmagm1iXjbTr0GSFKZi2VWUDDK7J
	 IKUc6pjnaSYrZ9KQJNCNi6kfnl5sYkCTQEjWXkHA=
From: Kameron Carr <kameroncarr@linux.microsoft.com>
Subject: [PATCH 0/2] arm64: hyperv: Handle hypercall timeouts in CCA Realms
Date: Mon, 14 Dec 2026 23:03:12 +0000
Message-Id: <20261214-hv-rsi-hypercall-timeout-v1-0-28251500a552@linux.microsoft.com>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALB1IGsC/y2NQW7DIBBFr2KxLhYMwaZWVfUeURYYz9RUxqSAo
 0RR7l4Sd/mk/9+7s4zJY2ZDc2cJLz77uFaQbw1zs12/kfupMgMBnQQp+HzhKXs+386YnF0WXnz
 AuBUukZwhqw/vPbB6Pyckf32pj6ed8zb+oCtP3/8i4e9Wm2WfsYA521dzaD72pDgI0EZ1rTJaK
 wlc8pBsmWP6Wvy6XdvgXYo5UmldDJ9P72gz8grBl6EBkIbA2E5rQDKkrNSaFIl+7PUEVqKSJLq
 JnR6PPyDRF+AOAQAA
X-Change-ID: 20261210-hv-rsi-hypercall-timeout-1efc8fa54972
To: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>, Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Mukesh R <mrathor@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797289440; l=1354;
 i=kameroncarr@linux.microsoft.com; s=20260918; h=from:subject:message-id;
 bh=AY3luTpxMlIzujZRyhRjYhcbTEwcotv07b6KJ2vHuhc=;
 b=37In3kgsnHmstj4ACAFvnz04ErSd1RMqjREQ4EaIjr/ndE/MvWXmrCAzc13r9rc1UoQuTtyAt
 z+A+LNQxhi8DoaydtwScJ829RwiFI/Ru4TCKJh0YSfXuC+4IGd5XcVC
X-Developer-Key: i=kameroncarr@linux.microsoft.com; a=ed25519;
 pk=koyQZrf1YWnqoNpw6BC3YdQv4sDWYNgQ+5NFCk56aQk=

On a CoCo VM, Hyper-V cannot transparently restart a long-running
hypercall, so it returns HV_STATUS_TIMEOUT and the guest must reissue
the hypercall. Mukesh's series [1] handled this for SEV-SNP and TDX
guests without a paravisor. This series handles the same scenario for
Arm CCA Realms, building off Mukesh's series.

Patch 1 consolidates every Realm hypercall through a single helper, and
patch 2 implements the timeout handling.

This patch was tested by booting a Realm on Cobalt 200. However, I did
not do anything to force a hypercall timeout.

[1] https://lore.kernel.org/linux-hyperv/20261204025836.3855312-1-mrathor@linux.microsoft.com/

---
Kameron Carr (2):
      arm64: hyperv: Use a single helper for all hypercalls in CCA Realms
      arm64: hyperv: Handle hypercall timeouts in CCA Realms

 arch/arm64/hyperv/hv_core.c | 61 ++++++++++++++++++++++++++++++++++-----------
 1 file changed, 46 insertions(+), 15 deletions(-)
---
base-commit: 2218f28a6552ef8f3a155f3f07b75d2a1e31f06d
change-id: 20261210-hv-rsi-hypercall-timeout-1efc8fa54972
prerequisite-message-id: <20261204025836.3855312-1-mrathor@linux.microsoft.com>
prerequisite-patch-id: 8cfcb23f4e7560bea0e98b6ee6b32c4e62a46cea
prerequisite-patch-id: 3acbf47bb139104070b89d0db3e33124cf5252f2
prerequisite-patch-id: 0f8bcedc2907a48c928e5dca78b2100eb9c96694

