Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290729;
	b=oKpr8cdUDZKQQ85qGP759+u6gP4eihWImmcUKsjGAWI8j5MyNaT0heEDzfe4TVFxpbJ0
	 BSMkLLsSPpfApOzjIKSUJrZYA/+vN/idZiD+qYHyz6nStsNe+q8QuU6671pzuVBpqxSRD
	 Ma0uzHLi2XZqhLAV/LTVA1qdpM7S7gCde93CP4vcWVLVvc/Su2pc2FT7s7R2LOl8hDm3d
	 jpsR+5XkWRnCJ7Pe9087t7wyI0eDJ/6xjx7h8QGGoe246Tl996wwk3N0cMLpfYYKTHyA7
	 t3+tPKbSapgH4IltouVNktQdrNncoXPjD65LyTDQ6cg0e6o1QhXxwdtz4P3wCZwRjMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290729;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Spam-Status:X-Spam-Checker-Version;
	bh=cKWnrP+BW4eaHbm9PPCnOOLEcYcPTWYCDGXWEwi9CWU=;
	b=PcBPgXAwCkyOUCt7S+Oo5g6I8I/P6ISjOfJGZAXq0EvsmAZGST1C6VllbjwgyGgPy4IP
	 boq1FUOAHJHDKoI4korms/c9Qk5n4NBWCWrX3ra3IYbPKnOz3nZeNdNfhIsVAT0waTmBB
	 o94kv7+E74cW/W+8cWrZgQ9MCAs5GpkGrvWFgd5mUSkE4kAFbpi37z6IhNVo7ueVhxwAy
	 JI5XXpyzXFnNo9wFJgpTYNfvYS0EAztce4u9ahYfEoR8hvy0ZQ0IU8n+FQ5LvZzWGNwJM
	 FM/rLBfzgxM0yuleF9OKuDXTP68Bri7ZnVucW55OepRnUjUu9ToYD7n4n3KW0AyviDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=MHPpAQC8;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75204606A31D;
	Mon, 14 Dec 2026 23:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75204606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=MHPpAQC8
Received: from tdc1963028431.internal.cloudapp.net (unknown [4.206.51.9])
	by linux.microsoft.com (Postfix) with ESMTPSA id 207C320B716A;
	Mon, 14 Dec 2026 15:25:22 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 207C320B716A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797290722;
	bh=cKWnrP+BW4eaHbm9PPCnOOLEcYcPTWYCDGXWEwi9CWU=;
	h=From:Subject:Date:To:Cc:From;
	b=MHPpAQC8p3q4jEWhSzVKmVN1EmaiHYnANFlm9anAjOgrbNySDxT3ruq6ysOehNzoS
	 KZmeEAC3mxJVrk1MdGZ4Jlz1SD87M+p2f1jw8HZlrY58PMi/MVmBQLiq8UZvZXwvAA
	 DKBdRxCCC+ny30YQkAwI1QC4cbwA7S4WFv+7sXGg=
From: Kameron Carr <kameroncarr@linux.microsoft.com>
Subject: [PATCH v2 0/2] arm64: hyperv: Handle hypercall timeouts in CCA
 Realms
Date: Mon, 14 Dec 2026 23:25:17 +0000
Message-Id: <20261214-hv-rsi-hypercall-timeout-v2-0-872d382a3fe4@linux.microsoft.com>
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
X-B4-Tracking: v=1; b=H4sIAN16IGsC/3WQTW7DIBCFrxKxLhYMxqZRVfUeVRYYDzWVMSlgK
 1HkuxfbWbbLT3rzfuZBEkaHiZxPDxJxccmFqQC8nIgZ9PSF1PWFCTBoOHBGh4XG5Ohwv2I0ehx
 pdh7DnClHa5TVsn5tgZTza0Trbrv15+XgNHffaPLm91RE/JlLZj5kxGNKes88n96OSFYzkEo0l
 VBSCg6UUx91HkL8GN003yrvTAwp2FyZ4N83304npAW8y2UJcGVB6UZKQKus0FxKKyxru1b2oDk
 KblnTk63j4FIO8b5/Y+F7pefw+v/hC6eMggLJJWO6xPxVjFzWdf0Fq6IxX24BAAA=
X-Change-ID: 20261210-hv-rsi-hypercall-timeout-1efc8fa54972
To: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>, Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Mukesh R <mrathor@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Kameron Carr <kameroncarr@linux.microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797290727; l=1510;
 i=kameroncarr@linux.microsoft.com; s=20260918; h=from:subject:message-id;
 bh=bMxS4Zu519Tk6a2gx7BXMOyCALbMf3SsAH98ybLIphQ=;
 b=R546r79BBRUvKPnMdj1yzgtbsW3D0GoaMRpzTpNspeu7fvtT3diacMWtZF8b4tASg6WouyOYC
 8Yfrnca4EQxBB1cRgaa/+QQJlnkLZISxfYE+g6yiBjc7IaY+l4DIAzb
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
Changes in v2:
- Add Signed-off-by
- Link to v1: https://patch.msgid.link/20261214-hv-rsi-hypercall-timeout-v1-0-28251500a552@linux.microsoft.com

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

