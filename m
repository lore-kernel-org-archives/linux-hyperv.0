Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942882;
	b=TXNPzvpVr3N3smr4vK6Zng1qE4Bveltr260iC556DGHmJ1ylQ8qm6y+dXhlanKAzcsjv
	 8834EnFW1BkmoNcqxB7fCeNLOuGrjKofS8Uv+gtYsa9IKWJFgl3hPLRN40UclxBhRvc/Z
	 Q2xbFGPqwk7cI0YQNp/BR8TVZcgklFYhwpPnfxV9J9jpN71HThuefAi4ppP30ws0T2mfU
	 yaBpVP56lV/+/M+aT1CCgk0UycHtHyYilZ/Hx/8A1rTlM7wMMcai6k5d3Uesj8FjeHaQQ
	 lj8fSeDnqUCzwUkb30kGdBIcA54QqkEX+3rwtidX2amKij4wPD0Ec1IVEBf9ZPTl3Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942882;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uxiZSsVPfi1dvDzNvleQIvZ2MGci7jha+RNdCTP90mQ=;
	b=ZN6/BBUroLqwtP+Gi+yFEzjmdTOanwt6kVuY9Lv1yYWBjN5Y0omSY54Jb+huINPW8xR2
	 8d4qKz3lmakqSeRGZXPzc6GtRH6uLslD+wrKrUwxogpFHdeQTJ5vumK4eSvnQqpATcXFp
	 2ybIiZoxTKCCavr1ruLSnpR+D6tSZOwYZHYgGNW8WDPo3V756L9gLyVu6h7oaAjKWpalq
	 VnF0w3XvmPqJxPY5saHiH7J2s5Z8lkYWnBflnkeigVg382YjsJaFO+PCi9zr7/byW0mzI
	 T5jcYOmRD7FcPAWoe5DWH8+TySpadOBe4a68Y6lUZJNOHOsdvSh1Uyv0HDiSQKqBl+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOjGM5WR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054DA606A31A;
	Thu, 10 Dec 2026 22:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOjGM5WR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50D0B1F00936;
	Thu, 10 Dec 2026 22:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942881;
	bh=uxiZSsVPfi1dvDzNvleQIvZ2MGci7jha+RNdCTP90mQ=;
	h=From:To:Cc:Subject:Date;
	b=SOjGM5WRdxyCiK3SeYSEbzCImpjJBNDAnAGIbYbMXawj3B7cqiB0/i5v7fcW++V3i
	 x6ClG9K2PMU7wryIaDcpOI86yfB/GFnIfce99JHIc7yWXbHzOMgqDl2Y6YLgmVJe9x
	 R6d0NWRBNqKAqktUMEe5NHyGSAByeh+z5qdWhyJhc9UxNwcEd0IizJn8nVn12sUGwQ
	 WqWM9fwnKsr0HuNj30gBEMA4lzWplXSUNgXXKp8TwXBxnOxa1LYBCzssr//ZddxIqV
	 U0fic58057wUPJh6Q32817DErRqqvVCRywzXRP8ro8XubVXJ1J/kOi1k/vicYla5N0
	 946eqEgjHcAmQ==
From: Hamza Mahfooz <hamza@kernel.org>
To: netdev@vger.kernel.org
Cc: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Wei Hu <weh@microsoft.com>,
	Konstantin Taranov <kotaranov@microsoft.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	linux-hyperv@vger.kernel.org,
	Hamza Mahfooz <hamza@kernel.org>,
	stable@vger.kernel.org,
	Sashiko <netdev-bot+sashiko@kernel.org>
Subject: [PATCH net] net: mana: use software GSO for skbs that the hardware can't segment
Date: Thu, 10 Dec 2026 17:47:48 -0500
Message-ID: <20261210224748.1299763-1-hamza@kernel.org>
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

__mana_start_xmit() hands every GSO skb to the hardware, but there are
two kinds of GSO skb that it can't offload correctly:

- An skb with a gso_size larger than the hardware's maximum payload
  size. The hardware treats a WQE with an MSS of 0, or greater than
  its 9K jumbo frame limit, as malformed and stops the SQ. The MSS
  field is also only 14 bits wide, so a gso_size of 16384 is sent as
  an MSS of 0.

- An skb that isn't IPv4 or IPv6 (according to skb->protocol), i.e. one
  with an in-band VLAN tag or with an 802.1ad tag, which
  validate_xmit_vlan() pushes into the packet because the driver only
  offloads 802.1Q tag insertion. The xmit path treats anything that
  isn't IPv4 as IPv6, so for an IPv4 packet it zeroes the IP ID and
  computes the pseudo-header checksum from the wrong bytes, and in
  either case it tells the hardware that the packet is neither IPv4
  nor IPv6. The hardware drops the packet and reports
  CQE_TX_INVALID_OOB.

Clear the GSO features for these skbs in mana_features_check(), so
that the stack segments them in software. The MTU never exceeds the
hardware limit, so it works as the gso_size limit, and skbs from the
local stack never have a gso_size above it. Since, validate_xmit_vlan()
runs after ndo_features_check(), check the protocol that the skb will
have once a tag the device can't insert has been pushed.

mana_features_check() is only built when MAX_SKB_FRAGS is large enough
for an skb to exceed the SGE limit, so build it unconditionally. Also
make it call vlan_features_check(), since netif_skb_features() only
calls dflt_features_check() for drivers without ndo_features_check().

Advertise this change to the PF with the new driver capability flag
GDMA_DRV_CAP_FLAG_1_LSO_MSS_VALIDATION.

Cc: stable@vger.kernel.org
Reported-by: Sashiko <netdev-bot+sashiko@kernel.org>
Closes: https://lore.kernel.org/r/179633972649.3146.6197822221634880833@kernel.org/
Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")
Fixes: b803d1fded40 ("net: mana: Add support for vlan tagging")
Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
---
 drivers/net/ethernet/microsoft/mana/mana_en.c | 32 ++++++++++++++++---
 include/net/mana/gdma.h                       |  8 ++++-
 2 files changed, 34 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
index 95bf153c3e1a8..0a25539c1f372 100644
--- a/drivers/net/ethernet/microsoft/mana/mana_en.c
+++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
@@ -597,11 +597,13 @@ netdev_tx_t mana_start_xmit(struct sk_buff *skb, struct net_device *ndev)
 	return __mana_start_xmit(skb, ndev, false);
 }
 
-#if (MAX_SKB_FRAGS + 2 > MANA_MAX_TX_WQE_SGL_ENTRIES)
 static netdev_features_t mana_features_check(struct sk_buff *skb,
 					     struct net_device *ndev,
 					     netdev_features_t features)
 {
+	__be16 proto;
+
+#if (MAX_SKB_FRAGS + 2 > MANA_MAX_TX_WQE_SGL_ENTRIES)
 	if (skb_shinfo(skb)->nr_frags + 2 > MAX_TX_WQE_SGL_ENTRIES) {
 		/* Exceeds HW SGE limit.
 		 * GSO case:
@@ -612,10 +614,32 @@ static netdev_features_t mana_features_check(struct sk_buff *skb,
 		 */
 		features &= ~NETIF_F_GSO_MASK;
 	}
-	return features;
-}
 #endif
 
+	if (skb_is_gso(skb)) {
+		/* The HW stops the SQ if the MSS is larger than its maximum
+		 * payload size. The MTU never exceeds that.
+		 */
+		if (skb_shinfo(skb)->gso_size > READ_ONCE(ndev->mtu))
+			features &= ~NETIF_F_GSO_MASK;
+
+		/* __mana_start_xmit() can only segment IPv4 and IPv6 skbs.
+		 * validate_xmit_vlan() runs after this, and pushes a tag the
+		 * device can't insert into the packet.
+		 */
+		if (skb_vlan_tag_present(skb) &&
+		    !vlan_hw_offload_capable(features, skb->vlan_proto))
+			proto = skb->vlan_proto;
+		else
+			proto = skb->protocol;
+
+		if (proto != htons(ETH_P_IP) && proto != htons(ETH_P_IPV6))
+			features &= ~NETIF_F_GSO_MASK;
+	}
+
+	return vlan_features_check(skb, features);
+}
+
 static void mana_get_stats64(struct net_device *ndev,
 			     struct rtnl_link_stats64 *st)
 {
@@ -1063,9 +1087,7 @@ static const struct net_device_ops mana_devops = {
 	.ndo_open		= mana_open,
 	.ndo_stop		= mana_close,
 	.ndo_select_queue	= mana_select_queue,
-#if (MAX_SKB_FRAGS + 2 > MANA_MAX_TX_WQE_SGL_ENTRIES)
 	.ndo_features_check	= mana_features_check,
-#endif
 	.ndo_start_xmit		= mana_start_xmit,
 	.ndo_validate_addr	= eth_validate_addr,
 	.ndo_get_stats64	= mana_get_stats64,
diff --git a/include/net/mana/gdma.h b/include/net/mana/gdma.h
index 6191ddddc27f9..665401ee7e1e5 100644
--- a/include/net/mana/gdma.h
+++ b/include/net/mana/gdma.h
@@ -779,6 +779,11 @@ enum {
 /* Enforce min 1 usec, 1 frames for Interrupt Moderation */
 #define GDMA_DRV_CAP_FLAG_1_SET_MIN_INTR_MOD_VALUE BIT_ULL(33)
 
+/* Driver never posts an LSO WQE with an MSS of 0 or above the MTU, or for a
+ * packet that isn't IPv4/IPv6; it segments those skbs in software instead.
+ */
+#define GDMA_DRV_CAP_FLAG_1_LSO_MSS_VALIDATION BIT_ULL(36)
+
 /* Capabilities in the PCI-only group below rely on dynamic MSI-X allocation
  * and on the servicing and reset paths reached through
  * mana_schedule_serv_work(). Transports that provide neither leave
@@ -805,7 +810,8 @@ enum {
 	 GDMA_DRV_CAP_FLAG_1_DYN_INTERRUPT_MODERATION | \
 	 GDMA_DRV_CAP_FLAG_1_NON_CONTIGUOUS_BUFFERS | \
 	 GDMA_DRV_CAP_FLAG_1_THROTTLED_EVENT_QUEUE | \
-	 GDMA_DRV_CAP_FLAG_1_SET_MIN_INTR_MOD_VALUE)
+	 GDMA_DRV_CAP_FLAG_1_SET_MIN_INTR_MOD_VALUE | \
+	 GDMA_DRV_CAP_FLAG_1_LSO_MSS_VALIDATION)
 
 #define GDMA_DRV_CAP_FLAGS2 0
 
-- 
2.56.1

