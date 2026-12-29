Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523930;
	b=zkZaTpL0qfdkyBAA+wVWU2ry694UG7bpGlU6q5XCcW/ktkAjia4HjfA87lT+f+yS8iSs
	 HtgP/D34EITRu/sXxkCW0dXqwzrdsYd4i3cGEJEeBvw42bd7iqUa2sOTySA52fgrMzEHa
	 /tWSObxGwJ/LsmWiZIM+7FdSO4gT8FGwXHzNInPtf246JUYBXe09pVosYKuzupx4pJRpH
	 IibCoM/nSiJ9mLzFqN5e3SMiPros2B2mdH5CW/Dm4D8SsMOQZImfRUSEG1Lx5OFfJJ9cF
	 A5vCz3YG+nXuPhP8gKHRtHCMa0iS4MgfxuKNzdVqSRlzzJCea8OFwI6WvuMnbmK/ysw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lfzis1bLT++cMLFySsXwMR0pG+w206lOkbysh9yhqoE=;
	b=tWfMfzZNPBBTYJZWDWOIsY0xSYltHBo9dHgSWnXa57FEmpmk7+fg0s5BUMfzQmU6fEMD
	 tWKkdjg6/BkownMUzTXRfJEcCGIwvpTVZ1VO8yj+KIJil5wRLhlrOZ9R2FPFQpM4tERWH
	 fv8w/puF/a5vyLmwLJhmbsLCywsOXQ3Hp82yPDA2HgPP85WsOYoJFLIojPSk49UsQJ+Q+
	 KQrOrWCKip659yoDQIf3KZQQBKwZPbVy8aCB6qFht65NOZj0hPTW3bun2gt7njRwX0ZYT
	 kHIGXBKJo0xhlGfK96ety0+PJrGIiz++1elHpWv77/x6QnKwJwa/G+46ttL/kvM7NVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKOLYzHk;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44180606A31F
	for <linux-hyperv@vger.kernel.org>; Tue, 29 Dec 2026 05:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44180606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKOLYzHk
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so2641546a91.1
        for <linux-hyperv@vger.kernel.org>; Mon, 28 Dec 2026 21:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523930; x=1799128730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lfzis1bLT++cMLFySsXwMR0pG+w206lOkbysh9yhqoE=;
        b=yKOLYzHkXEiaauq2cgsUib/drAPFCnPkKW7koutU8K0NXDSEtHaMKUgbs75KYjQ2oV
         MMsGqqbhWcWJmpjYY58pJeC6Z70PQI2hclBNqCChXC2wbX23DJUZDuYkQ+gl4y2x0l4y
         2GyXCHGQXkesDF1URctmWWntj+EYfDcb0DHEGXpwYubE5ZVOBed61ngo8aZI4IlLbE0k
         JOe8Ppa3z3I6YLiVM2ZrVR3YiDG6GIEzMfGQ5q+umpiTzI2w22VfyM+475OygpE6FsNG
         1Cq550pBg1aXnrd1NB6+PcEftn7pevSgzsJi06gCAwJt6TDaQfFO+wMMiKSVgSaMdIgs
         Nu6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523930; x=1799128730;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lfzis1bLT++cMLFySsXwMR0pG+w206lOkbysh9yhqoE=;
        b=Mn4r2nmoMjC+tZcN6XL4L7AymCNiOJQGDCewZRECX5tCoCUYV81EorwJ35dva3+43P
         oE1vPpeMnEXwJueMFx1IB/W0734fv/eOnXPs8GIHMjhontrboaWNw733WqHYTAJGjG/2
         PowaXLM43n+/NocjFfTXI6pXsfxH7PJ7YjFlRWClKkeHszp7GByzCumoRV/hdns3ThVZ
         omyFsmvXI+TGoXPbMs1SLAHF4np7lqtf3WPzxM1rxb2aFx9qPpcllGOZjC930ofjEYlI
         0ObxluOrXYBPeYEZv9VLc25Q1JJBZZ2OZPQB4/gzFY6q5k65f3/tRhbdk09iIT61HhUM
         yd/A==
X-Forwarded-Encrypted: i=1; AL+hErEcntll6tfO1Lb7QxTS29cyBFZbkHSjd3ueI+fdI58BHDLxAFI3PHk+pV8v34xRX/OF+HMt+DoOcK/eT94=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmxYm5HPSHoCikk1lVCxs+8qHAhQ5ZdDHBooBRZSkn2UKKq14k
	GAz2oY4BO+lWOg4cpCojBZ6ljBumrXee4C4dzmlJvk2GapmfQxM9+ITX
X-Gm-Gg: AZFdTZcLg/9woyuRehzdtXq/ZZ8OxkgKn17rw1Ft+Z8SwbyntkLpOJ2BZ0iKTRatuoU
	LLudJ2qDhsC7L3HAHbYo1eHBwyhtmt/pk0psG/UPSSrufgVpmjR63p9OmcJD0SQ0e22FbuZyCa5
	mVNWVg+LybhpiaodavlHVfrugcbX+jhMSbL63UBTEBeRFlWnYN1F/qswdWYBZQ13/oTN7qFEZ00
	bDC0DezWc6ibHewlF6YDFohnObqp21NrE4egUjAJr+x5eui3KPYnuQwEuv2/w5WYOtUQ7c9gh9T
	Shkrhn/CCLQFt+I6UgZ9cfEiSLpLrpwv5HioDZ2a/3FM3S/LlHp3SsNk+VZj5BTZhdBBkho0Nmc
	0u2VfnxDx61tiMUzPMjHuNg/wg8kkk+4ry4sG8r0a3MDOc1ey5QJ8dNBB2h7Ee3Qs7PVf6z48O0
	EALPGBBwP6923JCmLRn2fogrH5xj1gpja9JFdxQZnyliNr6LPJjaGD7WuB+jfxCeJcd3mk7MItO
	UrX7Fm+pQKRDk62KFbY6KjqfJU5mUi6oFW7SkJ3+S4rW47UNkKOkqvPJuk+1G5PKMUlcf9ONB6F
	TdHf747IZCVSNGR7sTKYzQrqfRp3lIdA9u2qtTXqw8CM0DXrv9KO7um5DP0=
X-Received: by 2002:a17:90b:1cc5:b0:3bb:f927:d8c1 with SMTP id 98e67ed59e1d1-3bbf927da62mr12805427a91.7.1798523929234;
        Mon, 28 Dec 2026 21:58:49 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm52158464a91.0.2026.12.28.21.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:58:48 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Stefano Garzarella <sgarzare@osdev.it>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	linux-hyperv@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] hv_sock: release sock lock before sock_put() in hvs_open_connection()
Date: Tue, 29 Dec 2026 13:58:41 +0800
Message-Id: <20261229055841.218990-1-xyangxi5@gmail.com>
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

In hvs_open_connection(), vsock_find_bound_socket() takes a reference on
sk before lock_sock(sk), but the out: path calls sock_put(sk) before
release_sock(sk).

If the socket is closed via __vsock_release() between
vsock_find_bound_socket() and lock_sock(sk), it is removed from the
bound table and its other references are dropped, leaving
hvs_open_connection() with the last reference on sk. When jumping to
out: (for example on a state mismatch or vmbus_open() failure),
sock_put(sk) can free sk before release_sock(sk), causing a
use-after-free.

Call release_sock(sk) before sock_put(sk), matching
hvs_close_connection() and hvs_close_timeout().

Found by static analysis and manual code inspection. The race was not
reproduced at runtime. Built hyperv_transport.o with W=1 and tested the
patched kernel with KASAN enabled on Hyper-V (WSL2, VMBus 6.0) across
20 concurrent hv_sock sessions.

Fixes: b4562ca7925a ("hv_sock: add locking in the open/close/release code paths")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 net/vmw_vsock/hyperv_transport.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/hyperv_transport.c b/net/vmw_vsock/hyperv_transport.c
index 551eabe..7746807 100644
--- a/net/vmw_vsock/hyperv_transport.c
+++ b/net/vmw_vsock/hyperv_transport.c
@@ -427,10 +427,10 @@ static void hvs_open_connection(struct vmbus_channel *chan)
 	sk->sk_state_change(sk);
 
 out:
+	release_sock(sk);
+
 	/* Release refcnt obtained when we called vsock_find_bound_socket() */
 	sock_put(sk);
-
-	release_sock(sk);
 }
 
 static u32 hvs_get_local_cid(void)
-- 
2.34.1


