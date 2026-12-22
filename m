Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944363;
	b=vSM8UwmIf3E/byt2nRLosxyHj6UOEUVgwIW/+3+mAw9LjJf4HMrDoMawl3OxzX3GaESx
	 zHGcR4gSJ6w8+b/dOqRP6EPTPiodNeqmRYnfX/c2BFTnmL9PzJWL/wTBh7BuDskHJwixo
	 EdgQmvFoFr/GLPKyoGZD8DtziqEF6Hyl9JYdpUCQazNZ/g4pfLjotH1euWZr7lJvVDWrH
	 K2amHk3oGS0MKat+MrwWGHz6cmp9c2cZNQ9B2EZ3iG+xS7MAEw0VOnzjqSPbClp/o5N14
	 vLxNkhOis0bcwROKrip2pzU2b1EO+z0p1S2ztXeLOUCc5NtBkyI0Ztze7u1TpoTDfVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944363;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=F5/GwKCx0hYTua3UXHpfLwAGmyrSurgEENoU+H/3OCc=;
	b=LZcpnDId0B9Qf3jM+KTLbgg36Kwoa98TI81F/F2CA1bCU1GbxcPjmAdhhkrgpDpLEmDu
	 GnCD/HafaRkVWazK4GbI5TSbRRrsUC+463IVtQoZja6d0ptgDnUT2rkv1c3RlGucrBSmL
	 QsB2HDXGtX9hjGlErHtdo+z4r9HYA+r8cg/7WuW0XXGdLPLzJaDxEKHL2X2In519A18nz
	 M9BLaW3VYvwuvsziN4thG6C0M7SfDnhU7uRofbtXlgnT1k1ikL3/cQARFQtgrq7nPi6Ms
	 YEvXZoMqlaKrHaYsJDXxVYYTiESSygx/5sSx+aOWm4HX8WgxBRUT/stFu1Q0F+TrMDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=fXXCRYEJ;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4493606A337;
	Tue, 22 Dec 2026 12:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4493606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=fXXCRYEJ
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id 2B39520B7166; Tue, 22 Dec 2026 04:59:22 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 2B39520B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797944362;
	bh=F5/GwKCx0hYTua3UXHpfLwAGmyrSurgEENoU+H/3OCc=;
	h=From:To:Cc:Subject:Date:From;
	b=fXXCRYEJZN/bBsHzXryPuM5hhOexV3hnK79WHxCq6wgzobsNTlh7Q8W8NLc0Uq+uH
	 qolpP0bkr0guR7dNJaaq+SxBWbNo9FzcmlK8oeP3cJlHrxVZZJKzaQs/zTDSibklGj
	 7jQNhXQI1gNlcWLvTusGel151QqslPseGr1MZuc0=
From: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	juvazq@linux.microsoft.com,
	linmq006@gmail.com,
	gregkh@linuxfoundation.org,
	kys@microsoft.com,
	stephen@networkplumber.org,
	mikelley@microsoft.com,
	shradhagupta@linux.microsoft.com,
	parri.andrea@gmail.com
Cc: julius@bairaktaris.de,
	Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Subject: [PATCH v2 0/9] Hyper-V: VMBus and netvsc hot-remove fixes
Date: Tue, 22 Dec 2026 04:58:51 -0800
Message-ID: <20261222125904.95118-1-ernis@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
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

Hot-removing a Hyper-V virtual NIC during probe or subchannel setup can
leave the guest waiting for a host response that will never arrive.
Several waits hold RTNL, so the stalled operation also blocks device
removal and other network configuration. Removal itself can also hang
waiting for outstanding sends on a rescinded channel, preventing
CHANNELMSG_RELID_RELEASED.

The overlap between setup and removal also exposes competing channel
cleanup owners, a double reference release and subchannel close waits
without a completion producer. Failed OPEN attempts expose NAPI lifecycle
and fallback accounting problems.

The patches are organized as follows:

Patch 1: Initialize channel kobjects at allocation, use default attribute
groups on the channel kobject type, and keep primary-device registration
failure single-owner so channels are freed once on setup errors.

Patch 2: Leave failed primary and sub-channels to a rescind handler that
has already claimed them.

Patch 3: Coordinate subchannel ownership between close and rescind,
close late-opened subchannels, and balance suspend accounting for failed
non-rescinded subchannels.

Patch 4: Allow concurrent rescind processing across devices while
pinning primary channels across child lifetimes, serializing subchannel
setup against device unregister, and dropping channel_mutex during GPADL
teardown.

Patch 5: Drain the subchannel creation callback before NAPI teardown and
track NAPI enabled state to avoid duplicate disable calls.

Patch 6: Skip RSS programming when no requested subchannel opened, share
primary-only NAPI fallback cleanup between asynchronous and synchronous
setup, and publish one RX and one TX queue on synchronous fallback.

Patch 7: Publish queue/NAPI links under RTNL after child OPEN completes,
and clear the links before unregistering NAPI.

Patch 8: Abort unanswered primary-channel NVSP waits on rescind without
masking -ENODEV or racing on the shared NVSP packet, and stop primary
NAPI before closing rings during initialization rollback.

Patch 9: Abort RNDIS, subchannel and drain waits on rescind, stop TX and
multicast work before RNDIS teardown, unmap aborted RNDIS request DMA
buffers on final release, and reclaim uncompleted TX SKBs after ring
teardown.
---
This series is based on hyperv-next and proposed for pickup through the
Hyper-V tree, with netdev review of the networking changes. The VMBus
patches change channel ownership and rescind handling, and patch 8 both
exports and uses a VMBus helper.
---
Changes in v2:
- Link to v1: https://lore.kernel.org/all/20261207060510.511998-1-ernis@linux.microsoft.com/
- Patches 1-2: Fold Julius Bairaktaris's channel setup error path fixes
  and switch vmbus_chan_ktype to .default_groups.
- Patch 3: Check rescind_ref under channel_mutex, use complete_all() on
  rescind_event, close subchannels that finish opening before handoff,
  and call check_ready_for_suspend_event() for non-rescinded failed
  subchannels.
- Patch 4: Pin the primary channel until children release; serialize
  subchannel creation and callback updates with sc_lock; drop
  channel_mutex around GPADL teardown using CHANNEL_CLOSING_STATE; add
  Fixes tag.
- Patch 5: Drain sc_creation_callback before fallback/remove NAPI
  cleanup, use a plain bool for napi_enabled, and add Fixes tag.
- Patch 6: Share primary-only subchannel NAPI cleanup with synchronous
  netvsc_attach() fallback.
- Patch 7: Rebase on the serialized NAPI state from patches 4-6.
- Patch 8: Stop NVSP negotiation on -ENODEV instead of masking it as
  -EPROTO, pass msg_type by value when logging aborted waits, and check
  rescind before reusing channel_init_pkt.
- Patch 9: Disable mcast_work before RNDIS teardown, unmap request DMA
  buffers on final ref release, reclaim pending TX SKBs and batched
  packets on removal, and fail synchronous attach when rescinded.

Erni Sri Satya Vennela (9):
  Drivers: hv: vmbus: fix double kobject_put() on the channel setup
    error path
  Drivers: hv: vmbus: don't free a channel that the rescind handler owns
  Drivers: hv: vmbus: fix the rescind ownership protocol for sub
    channels
  Drivers: hv: vmbus: allow rescind messages to be handled concurrently
  net: hv_netvsc: disable a sub channel NAPI exactly once
  net: hv_netvsc: give up sub channel setup when no sub channel opened
  net: hv_netvsc: do not touch queue/NAPI association outside sub
    channel setup
  net: hv_netvsc: abort primary channel NVSP waits on rescind
  net: hv_netvsc: do not wait forever for the host on a rescinded
    channel

 drivers/hv/channel.c              |  85 ++++++++++++--
 drivers/hv/channel_mgmt.c         | 131 ++++++++++++++++------
 drivers/hv/connection.c           |   7 +-
 drivers/hv/hyperv_vmbus.h         |   3 +-
 drivers/hv/vmbus_drv.c            |  75 +++++++------
 drivers/net/hyperv/hyperv_net.h   |  18 +++
 drivers/net/hyperv/netvsc.c       | 175 +++++++++++++++++++++++------
 drivers/net/hyperv/netvsc_drv.c   |  21 +++-
 drivers/net/hyperv/rndis_filter.c | 177 +++++++++++++++++++++++++-----
 include/linux/hyperv.h            |  13 +++
 10 files changed, 561 insertions(+), 144 deletions(-)


base-commit: eab80895d447ec164a1d91a1ab377bd3a9dc9044
-- 
2.34.1

