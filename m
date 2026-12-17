Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469448;
	b=kOSbuNXMBeZZo/Ww8RhqO5v/y2YkWRRv/ryRusW/XH/TwVo9pImopBYXyaZ+ohuaqWhF
	 xAe1APLddM4iqLabm1etDn5cEyR7AYpclyxSrQoowjBCSQ7ik//p/ru4k0W79iROyWWCQ
	 txtCNy5Oe3cDfbDXDYssK5tliSJKfLA2nZSY+Jwm+DFi1/EfRblj1cqHfxpT2OtYzSr0g
	 1a+qtr+/oklJfEGYUh+pzDbI83hrap1jaOrzqT4mCTLCf9xLjPsDgtJa3wRdxpsRYcZKO
	 IkEWmgGPLQbxl05IN3OOTgUOzqYrCw3+62jQwTbMu6qCwvdSkXkmJM3Pz3iAurjeaxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469448;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rZuI4jv0N11Hl4+AoHKgk67ZVm2niOXu0R7xd0lsnwI=;
	b=wl7thNL4TZLk7LKBdjC1Al//uKjjL3ZaXNNua6XH+ggPJGE4LohAU2qHBHzANUEPOGw0
	 KJsZIRKeQPIaZ8PtHxtPj+PuQOmXl5bgGbvri+RH4WLC38RdTKAfmUy5DQvITdOGSITz+
	 qz7N16s3IDrbyi44YG55UmiDAMYZ4lYCVudTfIlURXA2730iwgscfaJPh5qFMmu2A/w0o
	 Vu3D/rYtVa26Cq6q3hG1lPPFhGoDs74MBGiGvWPEN/vwqL4NUBmop0v4V04kLvq0XGksm
	 YkLywCDILce2u5NnsbBLKEk+9MiTnrZkahZufxo9Dg1R/MUt6VjXfSW4bcty8GWdsIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TTU6/XwW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F192F606A31D;
	Thu, 17 Dec 2026 01:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTU6/XwW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD6AF1F00936;
	Thu, 17 Dec 2026 01:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797469447;
	bh=rZuI4jv0N11Hl4+AoHKgk67ZVm2niOXu0R7xd0lsnwI=;
	h=From:To:Cc:Subject:Date;
	b=TTU6/XwWLLhuK/GS0q1rt+gd/AXeE/md2580bw0IvtM62pWTdd3gsMlMWUl0lC4Na
	 xP1F3JR+Qbzkoksvc6A9ArMg8Dsw3JF+qPK2wEVwGYwH4UZOfau0w1ksbiZW4lXWsm
	 Zyi/pa7Zo5DIEZtneNgXk9tII7LPxw+fvyqrEvnOVOcq95kZzm8ANvUG8DTbS2k942
	 4kNLb9ValnYMmRAxVZdoqR3smopbH6uWW3jWaBrGnsgtLsyPDY8NPBG4xwLNMIHu/c
	 kxGRMdyTyh1hyGVODAVUko33uTj77EAuwaG43TsDzWgcoU+gk7Mk5AYyZFeIwNOxU3
	 Mgq8+1YyEQEOw==
From: wei.liu@kernel.org
To: Linux on Hyper-V List <linux-hyperv@vger.kernel.org>
Cc: Wei Liu <wei.liu@kernel.org>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] MAINTAINERS: Add more Hyper-V maintainers
Date: Wed, 16 Dec 2026 17:04:03 -0800
Message-ID: <20261217010404.12683-1-wei.liu@kernel.org>
X-Mailer: git-send-email 2.53.0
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

From: Wei Liu <wei.liu@kernel.org>

Sort the list alphabetically while at it.

Signed-off-by: Wei Liu <wei.liu@kernel.org>
---
Cc: Allen Pais <apais@linux.microsoft.com>
Cc: Hamza Mahfooz <hamza@kernel.org>
Cc: Naman Jain <namjain@linux.microsoft.com>
Cc: Saurabh Sengar <ssengar@linux.microsoft.com>
---
 MAINTAINERS | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c6..d0b3680c676c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12440,9 +12440,13 @@ S:	Maintained
 F:	drivers/media/i2c/hi847.c
 
 Hyper-V/Azure CORE AND DRIVERS
-M:	Haiyang Zhang <haiyangz@microsoft.com>
-M:	Wei Liu <wei.liu@kernel.org>
+M:	Allen Pais <apais@linux.microsoft.com>
 M:	Dexuan Cui <decui@microsoft.com>
+M:	Haiyang Zhang <haiyangz@microsoft.com>
+M:	Hamza Mahfooz <hamza@kernel.org>
+M:	Naman Jain <namjain@linux.microsoft.com>
+M:	Saurabh Sengar <ssengar@linux.microsoft.com>
+M:	Wei Liu <wei.liu@kernel.org>
 L:	linux-hyperv@vger.kernel.org
 S:	Supported
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/hyperv/linux.git
-- 
2.53.0

