Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735410;
	b=v/9yD2Irl3ABDplA5AR1BxUmmJSskk8290XMK69YxmIzfmV4cbuk3jn1qGXO/5u9wY9H
	 aJfWqUO/C4uaJLvszrgZhPuZIUSWtFKxDG26E9HgjC1yEqNcbpgmU1thnSBI1lsC/d8k+
	 eXPs4zAJUSShazB+xdD1qQtE61oRB7USGGbmYc8zOI40xrGaxL/82lgcpaHXOJYIL6n3W
	 gpRJ0C8zNoF5aucQknXsLKwrXWHEceuPjpRQooBzDY3FQAlh5Pq0tUltY6DUv6pTinEtG
	 8zBrfziDW7GBntiU26OUO4o3Jyyyaymq8in0qt4+7J2emQMANtGfZDU/x2U0jNKZpTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735410;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=c6E9wrU9IsuFSRZFhrPaIz3UA0ZVvcRmMS2b9zMcdus=;
	b=bfT3BCxrTe7ub9fs/kqehpOc72mwAhHTxJaUB1CzLrmWNiD8lzK5qBqTCsbJMWznzuvj
	 QO0fQD/ZGPMf6jUpNT+hZGG9re/qtnrOU1C4d9ILY5pehrM6Zp+cvt3jZP/gDTQLr2gP/
	 R3/DLrRt3sInTu2xnnjMtKkdZseSX6iA2FpwyJ99wz1Er8RQlsNKutWbiSZylsl9UUpQ7
	 QK3Y1STzKm882kTBxMuwy7kMp+FNRgIrYPTCT+5xrTXTUZV7/ysFtcOHPgDujLLbvQYcJ
	 kWr7+OxTv2B7ibdirhyPJPmlw5s/RBVD1K/HgUW3fNRXfAdf45q/4SyXNEzbO0+IkYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=oZ9uNbyt;
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241D3606A31D;
	Tue,  8 Dec 2026 13:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 241D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=oZ9uNbyt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=c6
	E9wrU9IsuFSRZFhrPaIz3UA0ZVvcRmMS2b9zMcdus=; b=oZ9uNbytorK6CKEoRu
	808UEThdl800S+H97exmqjkEqPja9ZHr5NjBvhTxA0wogT49SQeiiwwwrBKQDFX0
	LSIirL7GvYLc8aTsEFHUM7oXfS6vEXQeKvVM2gKQ0e3KqRo3b5nxP+q/NaSnpjfK
	w8PPRn/Tfv3WPnX1kYIynlmIU=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3n4B4ARhrjSRlEw--.33116S2;
	Tue, 08 Dec 2026 21:09:15 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH net] hv_netvsc: fix dma_range use-after-free and SWIOTLB leak
Date: Tue,  8 Dec 2026 21:08:36 +0800
Message-Id: <20261208130836.3872274-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3n4B4ARhrjSRlEw--.33116S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWr4DAr13trWUWFyUtFWUArb_yoW7Jr47pF
	4rGayYkrW2ga1kAr1kGa13JF15Ja1Yv3y8uFyrAr92vwn8XF1rtFyjvFyYgFy2kFy8Jwn2
	qF1DCa1rGFyjyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piwZ27UUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBqxxAx2sYAXzyOQAA31

In an isolated (Confidential Computing) Hyper-V VM, netvsc_dma_map()
allocates packet->dma_range and maps each page buffer with
dma_map_single(), while netvsc_dma_unmap() guards on
`if (!packet->dma_range)` before unmapping and freeing it.

Two bugs exist in this path:

 - On dma_mapping_error() at page index i > 0, netvsc_dma_map() frees
   packet->dma_range and returns -ENOMEM without unmapping the already
   mapped [0 .. i - 1] entries, permanently leaking those SWIOTLB
   bounce buffer slots. It also leaves a dangling non-NULL pointer in
   packet->dma_range.

 - netvsc_dma_unmap() does not clear packet->dma_range after kfree().
   For RNDIS control requests, get_rndis_request() links the request
   into dev->req_list before netvsc_send_pkt() is called, and
   rndis_filter_receive_response() does not unlink it before calling
   netvsc_dma_unmap(). A duplicate or early host VSP completion for an
   in-flight req_id therefore re-enters netvsc_dma_unmap() with a
   dangling packet->dma_range, causing a kmalloc-16 slab use-after-free
   read, invalid dma_unmap_single(), and double-free:

    BUG: KASAN: slab-use-after-free in netvsc_dma_unmap+0x1ad/0x210
    Read of size 4 at addr ffff88800bab1ea8 by task pr/ttyS0/30
    Call Trace:
     <IRQ>
     netvsc_dma_unmap+0x1ad/0x210
     rndis_filter_receive+0x90a/0x1fd0
     netvsc_poll+0x9e4/0x2c70
     __napi_poll+0x9c/0x520
     net_rx_action+0x87a/0xf60
    Allocated by task 40:
     __kmalloc_noprof+0x1b5/0x460
     netvsc_send_pkt+0xa3d/0x15c0
     rndis_filter_send_request+0x1bf/0x3b0
     rndis_filter_set_packet_filter.part.0+0x14e/0x2f0
    Freed by task 30:
     kfree+0x121/0x390
     rndis_filter_receive+0x90a/0x1fd0
     netvsc_poll+0x9e4/0x2c70

Populate a local dma_range array in netvsc_dma_map(), unwind [0 .. i - 1]
in reverse order on mapping failure, and assign packet->dma_range only
after all entries succeed. In netvsc_dma_unmap(), atomically claim and
clear packet->dma_range via xchg() so repeated or concurrent unmap calls
cannot operate on a freed pointer.

Both bugs were reproduced in OpenVMM with KASAN using a test-only module
to force hv_is_isolation_supported() to return true and SWIOTLB fault
injection (not tested on physical AMD SEV-SNP / Intel TDX hardware).

Fixes: 846da38de0e8 ("net: netvsc: Add Isolation VM support for netvsc driver")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
Assisted-by: deepseek-v4-flash
---
 drivers/net/hyperv/netvsc.c | 34 ++++++++++++++++++++++------------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
index fc6548b16c91..000000000000 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -1007,20 +1007,22 @@ static void netvsc_copy_to_send_buf(struct netvsc_device *net_device,
 void netvsc_dma_unmap(struct hv_device *hv_dev,
 		      struct hv_netvsc_packet *packet)
 {
+	struct hv_dma_range *dma_range;
 	int i;
 
 	if (!hv_is_isolation_supported())
 		return;
 
-	if (!packet->dma_range)
+	dma_range = xchg(&packet->dma_range, NULL);
+	if (!dma_range)
 		return;
 
 	for (i = 0; i < packet->page_buf_cnt; i++)
-		dma_unmap_single(&hv_dev->device, packet->dma_range[i].dma,
-				 packet->dma_range[i].mapping_size,
+		dma_unmap_single(&hv_dev->device, dma_range[i].dma,
+				 dma_range[i].mapping_size,
 				 DMA_TO_DEVICE);
 
-	kfree(packet->dma_range);
+	kfree(dma_range);
 }
 
 /* netvsc_dma_map - Map swiotlb bounce buffer with data page of
@@ -1046,15 +1048,15 @@ static int netvsc_dma_map(struct hv_device *hv_dev,
 			  struct hv_page_buffer *pb)
 {
 	u32 page_count = packet->page_buf_cnt;
+	struct hv_dma_range *dma_range;
 	dma_addr_t dma;
 	int i;
 
 	if (!hv_is_isolation_supported())
 		return 0;
 
-	packet->dma_range = kzalloc_objs(*packet->dma_range, page_count,
-					 GFP_ATOMIC);
-	if (!packet->dma_range)
+	dma_range = kzalloc_objs(*dma_range, page_count, GFP_ATOMIC);
+	if (!dma_range)
 		return -ENOMEM;
 
 	for (i = 0; i < page_count; i++) {
@@ -1065,18 +1067,25 @@ static int netvsc_dma_map(struct hv_device *hv_dev,
 		dma = dma_map_single(&hv_dev->device, src, len,
 				     DMA_TO_DEVICE);
 		if (dma_mapping_error(&hv_dev->device, dma)) {
-			kfree(packet->dma_range);
+			while (--i >= 0)
+				dma_unmap_single(&hv_dev->device,
+						 dma_range[i].dma,
+						 dma_range[i].mapping_size,
+						 DMA_TO_DEVICE);
+			kfree(dma_range);
 			return -ENOMEM;
 		}
 
 		/* pb[].offset and pb[].len are not changed during dma mapping
 		 * and so not reassign.
 		 */
-		packet->dma_range[i].dma = dma;
-		packet->dma_range[i].mapping_size = len;
+		dma_range[i].dma = dma;
+		dma_range[i].mapping_size = len;
 		pb[i].pfn = dma >> HV_HYP_PAGE_SHIFT;
 	}
 
+	packet->dma_range = dma_range;
+
 	return 0;
 }
 
-- 
2.43.0

