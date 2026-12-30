Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619372;
	b=GkjDvtfUJEkplS+5du+bezlhqH2ekcHtQLJuhWnlAJxVFzdqw9ImwaK1M4V70rM/wnqh
	 /KRh1ocmeoy8v3YR+TRVSpxvaOEY2HVRVFZkFugtB5FMg8Z4c3vEvWicouPargR7pQhNO
	 uoZA3T99PjsNlWhfFd1is0qTLvQjRFMoCU+kJnbeIo3FCdlnMTcq8173WhPJZfbTOCYwR
	 DqD2ADxJP7gN+b/iQvMCkOC/oCxD/fQjbZWP5gcPQ46RJ1OWZELEUt6p05lleU3HaYPwE
	 eNCoU9Qnc7fFnnRVWtegRTOzEVMcR5RKVyjHhP2MGlzpUo5qNRyxeuuPIT3dMCmTR8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OZjhVRrvdQ0WYGZ5YUZkRV1NPGrBKHDgHJnzgOw9t3I=;
	b=sqG4P2itEciwBRmxtMPKDzbS0IvKLi2FFMPiYeJ3ss7HzKEGS348Lkhf6AOt4bM89QEK
	 HsFmmMj4jJdtMfJVp7jce8F6TnGldjau6x3+F6YZC/u7TKKH52qV3NqwvjaaIAIGDbdXv
	 0mDJCkMXaUznKM8btKmQ8cQoKDFwcqajQhPCw6Z+a/22gnmbziFbSCDpA9+LHnayvKTPI
	 rsGqO09KFkFa30RPVUYAD4p94qRDMUbtFf7Ff3QKtIF4Xbw+D3Yv4Ij8PhxuwddIcMoJC
	 DJVsrt5nmKzZ0JRPosNNQooX5piJoX+5TjOqmJ+/0871uI674A/ceQwRxaNmFtFBtaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/Lq/vkf";
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFF8606A335
	for <linux-hyperv@vger.kernel.org>; Wed, 30 Dec 2026 08:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFF8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/Lq/vkf
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce4b5e2cbadso374174a12.1
        for <linux-hyperv@vger.kernel.org>; Wed, 30 Dec 2026 00:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619372; x=1799224172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OZjhVRrvdQ0WYGZ5YUZkRV1NPGrBKHDgHJnzgOw9t3I=;
        b=y/Lq/vkf2uuB2/4QPuNkfPsu73bFyvTJgxiXm4Ed0mhWwe7ZXj84rw5auFBZjClu38
         6NbPC5EQVjb2H8Vf3XYQI4tjXrGlIHTmaPBRw2vUPF0euJi0lhQcez4D2K1/pbKgICoX
         7L9B2J55vM0hWC5rl0E5TxdD19kZXbqE/3Rb2n9nXR8tGeP1Ht2L5HWN3d3cuxJCpG0M
         SlPU5VL8pYvi3tA0GuDyPSUI6JaJTLCBefX1WXzIHmTBI37F46ObC3E6BhVpIKyZb6pY
         h56wUy9DqZyG3cVJEoxMfoitxsZji9lGY/kKw2Og6XIugM8Bt5p3CBI2PsedihakzaxC
         pEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619372; x=1799224172;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZjhVRrvdQ0WYGZ5YUZkRV1NPGrBKHDgHJnzgOw9t3I=;
        b=TcaEkbn5JCHY2IB6Ca3meLU/4LPUkKhE48QzI/D5l4R1UwnROWRDSyRvEr+4E8O1ID
         wCNCF3tM9PZkHKAu+xs9ht9f+ThZo3ajAdDzX52hJDHfDCKO4o4R8XmYZinOly+kudoF
         Z55aNf5btqsDY1Gz7bYLErEsrlMph84wTQaxh3fhGubvTbhi7vF2ue/lcrPNpQtXTMhw
         Mf9CGaAn4kOVS7bVEefv/IBsbawWB7LebWMPOes+ojlYCdYwA4dJ4OBybrP82nfVBXHj
         rMGubAcA8dSrALRgfQUeWuTNxar83bI8AvbNYUNUI7HZwJ35Ko8TfVrM9PxuzDTpmOXi
         WDgw==
X-Forwarded-Encrypted: i=1; AL+hErE/xYQDoDMIIPNWYBaIwdoJ583JnJ3cgJTX9eibzATWkeFm3phYp3oIjuHrOkwLES2vKLyEjIxVm2R5mhk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMBCNJoeN2l7BAOM/xiNPyWy8UkC5IASh3gAfYtBtfXU3BwI7g
	5y52Xm1GSTuA6gFaOSPbUgJD3NIsaajdJZ/BgzjBIhfeKIkCBmhDm5c5
X-Gm-Gg: AZFdTZcA40YhMoDPbA5nmyJN5bayu7z3AvkSJiKXgGBj+iBsRUTuD9rjB2zzrX5EcZo
	JP7GHF0E5qq5L3VZ4PX0dm/+EL3VldM+YcxDP9gK0Fr0papka3U6YsipX7/49yoq+2sFB40Q9F+
	wJCJ7SCuIvb0x7MRNED/J2Qtic/s08TKn3zuPSvxzxer2RhDG9w/P5hGOhH+k25vm/+TczKfj5S
	Kk5ZcCoA+CJjmOVoRbBZe4tuE5Dy130ztKc+UXRvxZ5owh1a1Q9uWmDr1FUyoKPAWNG+E2tHx7q
	9gxa0Eg7DIqbgAynU+c3bvUm4bxLW4ylcL6xQiFZbeWpNAhMrkImYL3UnmuNRTQSsLkVql+Tp75
	Ou8cUzXFFobCNEgmio0zjz6+cANyISbAySMNN6WdTox2UaeaDftBQTAk6cln97kO74dKP9LMwYG
	sIj7VH4hTdbQcY4V+cpg8kHwhugXOi/sizQkBXGOUVv6QhiTMOl59zkP5LAqw9scPtsiBwrwN9K
	h/EQNhl9o8wIk5SRoBDO1w14DkdpGyQAQp4QDdflHnRK5LLQV22Q1NP7A8NkZ5iFS42a8x8Q4gm
	v+dQvEbe1eZvmWoOkza1OAxeG7pC9wpoU0H0FEvdiCQTM5lt4Kdtt8N2UtGRKCFwXq6nXXDymf+
	vupbr0vXe
X-Received: by 2002:a17:90a:d2d0:b0:3bc:74d:bab5 with SMTP id 98e67ed59e1d1-3bc074dbc70mr13989137a91.60.1798619371480;
        Wed, 30 Dec 2026 00:29:31 -0800 (PST)
Received: from localhost.localdomain ([182.69.132.232])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm42059416a91.13.2026.12.30.00.29.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:29:31 -0800 (PST)
From: Arnav Garg <gargarnav2007@gmail.com>
To: sgarzare@osdev.it,
	bobbyeshleman@meta.com
Cc: mhal@rbox.co,
	decui@microsoft.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	stable@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-hyperv@vger.kernel.org
Subject: [PATCH net] vsock: drop the transport of a failed connect() in listen()
Date: Wed, 30 Dec 2026 13:59:15 +0530
Message-ID: <20261230082915.47911-1-gargarnav2007@gmail.com>
X-Mailer: git-send-email 2.50.1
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

If connect() fails, the socket goes back to SS_UNCONNECTED but hangs on to
its transport. listen() is fine with that, so you can end up with a
listener that has vsk->transport and vsk->trans set.

The virtio receive path doesn't expect that. It skips the transport check
for TCP_LISTEN, and virtio_transport_space_update() uses vsk->trans as a
struct virtio_vsock_sock as long as it isn't NULL. If the failed connect()
went over virtio too, no harm done. But on a Hyper-V guest vsk->trans is a
struct hvsock, so a loopback connection to the listener takes tx_lock on
top of hvsock::vm_srv_id. That starts with the local port, so the lock
looks taken and the CPU gets stuck. Any local user can hang the guest.

Drop the old transport in listen(), same as connect() already does when it
switches to a different one. listen() after a failed connect() still works.

Fixes: c0cfa2d8a788 ("vsock: add multi-transports support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Arnav Garg <gargarnav2007@gmail.com>
---
I hit this on a plain Ubuntu 24.04 VM on Azure (7.0.0-1027-azure). One CPU
gets stuck in __pv_queued_spin_lock_slowpath(), under
virtio_transport_recv_pkt(), and about 30 seconds later the VM is off the
network. hv_sock and vsock_loopback weren't loaded beforehand, opening an
AF_VSOCK socket as a normal user pulled both in.

I haven't run the fix on Hyper-V yet, only on mainline, with a small fake
G2H transport that copies struct hvsock and hv_sock's init/connect. The
crash is gone there, vsock_test over loopback gives the same results as
before, and KASAN and lockdep are quiet. VMCI looks like it has the same
problem, but that's just from reading the code.

Michal's "vsock: enforce no-transport invariant for TCP_LISTEN sockets"
from September would have closed this too. This one is smaller, and doesn't
break listen() after a failed connect().

I used Claude for a lot of this (finding it, the patch, testing). I have a
reproducer and will send it to the maintainers off-list.

 net/vmw_vsock/af_vsock.c | 51 +++++++++++++++++++++++++---------------
 1 file changed, 32 insertions(+), 19 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 4d37980..6455707 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -575,6 +575,27 @@ static void vsock_deassign_transport(struct vsock_sock *vsk)
 	vsk->transport = NULL;
 }
 
+/* Drop the transport left by an earlier connect() so the socket can be reused.
+ * The binding is kept. Must be called with the sock lock held.
+ */
+static void vsock_drop_transport(struct vsock_sock *vsk)
+{
+	struct sock *sk = sk_vsock(vsk);
+
+	if (!vsk->transport)
+		return;
+
+	vsk->transport->release(vsk);
+	vsock_deassign_transport(vsk);
+
+	/* transport's release() and destruct() can touch some socket state,
+	 * let's reset these fields to have a clean state.
+	 */
+	sock_reset_flag(sk, SOCK_DONE);
+	sk->sk_state = TCP_CLOSE;
+	WRITE_ONCE(vsk->peer_shutdown, 0);
+}
+
 /* Assign a transport to a socket and call the .init transport callback.
  *
  * Note: for connection oriented socket this must be called when vsk->remote_addr
@@ -663,25 +684,11 @@ int vsock_assign_transport(struct vsock_sock *vsk, struct vsock_sock *psk)
 	 */
 	mutex_unlock(&vsock_register_mutex);
 
-	if (vsk->transport) {
-		/* transport->release() must be called with sock lock acquired.
-		 * This path can only be taken during vsock_connect(), where we
-		 * have already held the sock lock. In the other cases, this
-		 * function is called on a new socket which is not assigned to
-		 * any transport.
-		 */
-		vsk->transport->release(vsk);
-		vsock_deassign_transport(vsk);
-
-		/* transport's release() and destruct() can touch some socket
-		 * state, since we are reassigning the socket to a new transport
-		 * during vsock_connect(), let's reset these fields to have a
-		 * clean state.
-		 */
-		sock_reset_flag(sk, SOCK_DONE);
-		sk->sk_state = TCP_CLOSE;
-		WRITE_ONCE(vsk->peer_shutdown, 0);
-	}
+	/* This path can only be taken during vsock_connect(), where we have
+	 * already held the sock lock. In the other cases, this function is
+	 * called on a new socket which is not assigned to any transport.
+	 */
+	vsock_drop_transport(vsk);
 
 	if (sk->sk_type == SOCK_SEQPACKET) {
 		if (!new_transport->seqpacket_allow ||
@@ -1994,6 +2001,12 @@ static int vsock_listen(struct socket *sock, int backlog)
 		goto out;
 	}
 
+	/* A failed connect() leaves its transport assigned. Listeners must not
+	 * have one: packets for them can arrive from any transport, which would
+	 * then misinterpret vsk->trans.
+	 */
+	vsock_drop_transport(vsk);
+
 	sk->sk_max_ack_backlog = backlog;
 	sk->sk_state = TCP_LISTEN;
 
-- 
2.50.1 (Apple Git-155)

