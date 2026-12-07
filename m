Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623517;
	b=U4Rhu1w0Ryvw4TRLUYLR8hEM5bk2GRC4nUcBA+SCGz13RhGGRlL2VQLQ/O8LYf1cT5kF
	 5CuCSdm4YUvsLh+KzvVhLKfUQseqL52V22TEJmLX/GacfVLimxnT6R80S40eqnNPx2S8f
	 vT5cHII6y69x175MWFqdPX3bYdHFIgEJQDNYrMk7Av2M/S1MHuQW1eECaZ2pQeEEaEtkw
	 BvfKeV98rqYQyjfznVrN42/NFjxCTpWYExLBqssSWYa4tGW1k/9gmufDWB+kGWElFTW8K
	 F6VWRubvJ/tf8k+mFJ4PqyAs63s5Pb1TbbubiFoxADHi3hAsDscBRVZb0dIKkqzluWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623517;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8eRZGyX0w0VhEGcFKhL3Caky5e3SEFbMLREdBP2OGN4=;
	b=2zWZZ3Fbfk/2Q55wJoI50NPEDUgVw3IDkmmD1NG3L5lxyC7e126YivNZu7L4+cu9/9Vg
	 9EO4fMBlGk++whFyFI3cz9Zi1kV+SgjOdrGJ5hwdNj739QR7GhBJQbW1dbmCyjsfh5Gre
	 /50OG5yJUmGYijjXsxApMkewKDaCDlg+8OlA8lYTWYmCoFXsMKB21+Qt/fhjwdiAGQZVN
	 kdQDKh2RFEjocLYyxZHMUWsq3lNojNBz30yG5ax1cEugDvpSJCqND9YSB4UTAOUZOPVCz
	 UGNfnx5sw4W/kWd/zM+KtnfBtY+1nQWFOo0gutgJrtRb8KHZ9uRJQYqbyd+XCR7cusw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="Mj/8E3gL";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03E73606A6A6;
	Mon,  7 Dec 2026 06:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03E73606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Mj/8E3gL
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id D937620B7179; Sun,  6 Dec 2026 22:05:11 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com D937620B7179
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796623511;
	bh=8eRZGyX0w0VhEGcFKhL3Caky5e3SEFbMLREdBP2OGN4=;
	h=From:To:Cc:Subject:Date:From;
	b=Mj/8E3gLjSGaNdfHnzYtqm+W49bckgzFOBEFZ0Y1hVpqwzUKYtGQtCpnWuxzUkxvz
	 OWVswNFQUTy+nt55z872f/krj+qH7y4DGuIzGCk62eSetT6goeXzwProOvn3OfcHYk
	 HhVY/xYlhQkLF4AkwDufqNYrROvmwrrXUh1M+nCA=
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
	kys@microsoft.com
Cc: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Subject: [PATCH 0/9] Hyper-V: VMBus and netvsc hot-remove fixes
Date: Sun,  6 Dec 2026 22:05:00 -0800
Message-ID: <20261207060510.511998-1-ernis@linux.microsoft.com>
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

Patch 1: Avoid double channel-reference release on sysfs setup errors.

Patch 2: Honor rescind ownership on subchannel setup failure.

Patch 3: Coordinate subchannel ownership between close and rescind, and
finish failed-child cleanup handed to the closer.

Patch 4: Allow concurrent rescind processing for different devices.

Patch 5: Track NAPI enabled state to avoid duplicate disable calls.

Patch 6: Skip RSS programming when no requested subchannel opened. Track
NAPI registrations separately from active queues and publish one RX and
one TX queue on synchronous fallback.

Patch 7: Publish queue/NAPI links under RTNL after child OPEN completes,
and clear the links before unregistering NAPI.

Patch 8: Abort unanswered primary-channel NVSP waits on rescind, and stop
primary NAPI before closing rings during initialization rollback.

Patch 9: Abort RNDIS, subchannel and drain waits on rescind, and stop TX
before RNDIS teardown. Keep RNDIS requests alive while the receive path
is processing their responses.

---
This series is based on hyperv-next and proposed for pickup through the
Hyper-V tree, with netdev review of the networking changes. The VMBus
patches change channel ownership and rescind handling, and patch 8 both
exports and uses a VMBus helper.
---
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

 drivers/hv/channel.c              |  73 +++++++++++--
 drivers/hv/channel_mgmt.c         |  43 +++++++-
 drivers/hv/connection.c           |   9 +-
 drivers/hv/vmbus_drv.c            |  11 +-
 drivers/net/hyperv/hyperv_net.h   |  20 ++++
 drivers/net/hyperv/netvsc.c       |  80 +++++++++++----
 drivers/net/hyperv/netvsc_drv.c   |  16 ++-
 drivers/net/hyperv/rndis_filter.c | 164 +++++++++++++++++++++++++-----
 include/linux/hyperv.h            |   9 ++
 9 files changed, 366 insertions(+), 59 deletions(-)


base-commit: eab80895d447ec164a1d91a1ab377bd3a9dc9044
-- 
2.34.1

