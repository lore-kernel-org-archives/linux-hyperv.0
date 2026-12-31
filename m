Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751879;
	b=I7SubaR5p1a6PJFjE7eWQPWspNamQW/OQz7lAn2OampaLHz/quY13HBnox4palGleWAV
	 YiqfD5kPbwZFWlMm1VfA0S3no0DLEL/KJ5Tf+TYHxLgNc9XzD9/gNzXL8bJcdq0OIsZ8N
	 fJrF6LVfVr81Rn3dVO9lyUvQDP+pvjkAREPinxO42oh1v6dWAz0PlT1eZeDmxnx5hbK8H
	 UMQJPFnom6O5yvIc9Qnsg7WqI6odS2mu+Q1G8WFJLlpQ8ftYM62y4xFGn8lzcOd0CfucC
	 4YPfKwvQ3F7L6xsZG0Pe/e7Nmuia7wZTFapns7/KYo5tjLWiYF8UeCSpiwqYwmBBb7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2wJ1g5WyFO6Nav6RHI33jl4v/2NrL0SogK8GusZPAgc=;
	b=SG2gbmIwBFPOpBoSJpNNLTRoK7ucXlrbxBsBSSBSk2qDKin1LLN4slKSb6Jr2eX8XksN
	 RtceQM4DNVmXJrxVqfxR+o6oaAE2lZCt3Vte/vM188LDDiLpf7Cfy9G84Nq1kjp9eE08F
	 9x2YjUPNfi6Qq+VoQPlWBsClPATIRGLtlIf2QxhCAm5vPJqEucPd8rme6pTqAKBlAUpWs
	 xciI8uIpw2Wi8CafxGXdnt8zPFTRnLzuKKN9yFRxGlPB7hmMJjuR9VuwoHt7rGIrwN65R
	 +K6I4Qpg3TFBlTpDNLvmD/DVuv0S3NO3CByG+ZuPkGUEyAEGHM0T17o9ONHjhDgEQGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9i0u5hQ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD4B606A683
	for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 21:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD4B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9i0u5hQ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f151f8c807so5185388f8f.3
        for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 13:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798751877; x=1799356677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2wJ1g5WyFO6Nav6RHI33jl4v/2NrL0SogK8GusZPAgc=;
        b=B9i0u5hQVfjOrRR9Hw0a7BdvS9ePiILgu5WiZyrrWdK01jUGJlVKNYv0RVqTNHmigU
         FCBrY4OevPmwuOYpIeqFxVLLIyz/5mf8/MJnNSvxrCo3edV1ArjniBmLmDbqf3ow6EQh
         pAG8BW11z8xMS6WxaLMPezKnlRvU5ZTrGziUqBksaEhu0xZYkja9n/WrPtk7s2LI8B72
         X1SUD+6TeMbd6/ysh2qAGcoxgrz9uvhYCoBhV+lTFMb8JtZ73kYuyfyu8x4J3Wb3X3lH
         RJpHwP1qv7alFMIq5ss/zN2ECW9NChVEdl3YDqRlOnIpVXd2xgyWiWoyiKkWLm41PWrV
         chRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798751877; x=1799356677;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2wJ1g5WyFO6Nav6RHI33jl4v/2NrL0SogK8GusZPAgc=;
        b=Olk9bO7uXjSGfjX0Pot0t0BdqdDSRltgai2HE9tnieTb0wXfiG88Tgyxf9SJiDg5Lj
         B3sRlgXQc9sQaoRB7gDNedFg8WC7fOxWyEjWhHokHMocuWVFH8VxRYBndwAJsL7R7/Eu
         DqxuWiPj/kkIvNgZeKgvmuY7Rj6+IziArWxn37XOHjH4Ex+MO7V2fD2jkjB+ZMYaBgP9
         J2zc8iwE8eyw3Q6r5MJ4aek2PYlRBbRQMa2tVKLvw90AYJC/OsM7Rr9f/2b+Ou4/0Re5
         urZY2QRhrf1Y12aRu6oluFWZ/lak78g0NaKmapr//ZTByQ+u9Liqm0M6B5Kz6mqnhZZT
         295A==
X-Forwarded-Encrypted: i=1; AL+hErEmiFpi5gj5sHbaU+hMI1JOhty0ZqLcWiCw0Da400izLdLBh1+cC5pnIF1ogc8fUIZMkgRLUYUujJ78S8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZaq3ITHCy3D67EkjH4EoIHDCGvzZ/3b9sD7PDzb4KAivT027E
	PeGi5bKyK5fh0OIIvyKLWhk23HZyJxENui52rYt+SyUVz3Z4PDyA7aw=
X-Gm-Gg: AZFdTZfp6Ns95eDPpkUgyd9geIfRsAxunVpcI1s6f/WjYHlh7xn9YiDCiDa2SGaE8fA
	u0dX07nJtTV2vHEG0MjB/WH/MA3VUK3/mcP8BLT5jAfO6af+LxKW4XOKNbQaD6Q+MyZRRNW8sK7
	kDUNFwWf0Gv4FfM4eIRRi1NhRmJtP+L00WJ29abaihSo4VbPeEbmT035Fhhd/D40e4hHdVVoFh/
	25EUWSUxgVvZU9+FHGjGbGXPWMawY9VEdEq67rBAUZzJhN+HIWy4AhKpj93v0ito1TKk7EkbzEo
	iuXvOjXA0KVfHmaoCAXk8xrP9QxfAQj/7bbz0jXfeccmGCyjvkpYQmIs1l3ppDpe9mdSdjBYCvq
	fzEncA9pjbLbHegv+wJ6m7IlnL47dzkjHK1pv7V2uNRq3hE4p944XzNGp4qPkjSlRBQh+RQNa0M
	T1dYT3ZopsRwhnPDLZXFdW7Y0bXuizkTY17bmWBnYNqh57JZb1o7wZRSu4UY5xBrBYlLxtqOfga
	FmlPwHKe42ZApnGVuWzpnWXvkK0+MwUD8X1bvWWjnswt0kwBXl2SoLgt5h7Nkaxxnsprm0/AIU5
	IMssqB9w/n/E58X1oAZ/iiOPe9YKkFnZdfQ9
X-Received: by 2002:a05:6000:3104:b0:4f1:44bf:fa8e with SMTP id ffacd0b85a97d-4f144bffce3mr40924301f8f.18.1798751877096;
        Thu, 31 Dec 2026 13:17:57 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm72184570f8f.42.2026.12.31.13.17.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:17:56 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>
Cc: Nuno Das Neves <nunodasneves@linux.microsoft.com>,
	Mukesh Rathor <mrathor@linux.microsoft.com>,
	Jinank Jain <jinankjain@microsoft.com>,
	Stanislav Kinsburskii <skinsburskii@linux.microsoft.com>,
	Muminul Islam <muislam@microsoft.com>,
	Roman Kisel <romank@linux.microsoft.com>,
	linux-hyperv@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH] Drivers: hv: mshv: hold RCU read lock during port table entry copy
Date: Thu, 31 Dec 2026 21:17:48 +0000
Message-ID: <20261231211748.4133326-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

mshv_portid_lookup() drops the RCU read lock before copying
the looked-up entry. The entry can be freed via kfree_rcu()
in mshv_portid_free() after the grace period, so a racing
free and copy leads to a stale read of the port_table_info
structure. The structure contains a function pointer that
is later invoked in the doorbell interrupt handler.

Move rcu_read_unlock() after the copy to keep the entry
protected for the entire lookup-and-copy operation.

Fixes: 621191d709b1 ("Drivers: hv: Introduce mshv_root module to expose /dev/mshv to VMMs")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 drivers/hv/mshv_portid_table.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/hv/mshv_portid_table.c b/drivers/hv/mshv_portid_table.c
index 0d632507ed214..1ccbafe7aa596 100644
--- a/drivers/hv/mshv_portid_table.c
+++ b/drivers/hv/mshv_portid_table.c
@@ -73,12 +73,11 @@ mshv_portid_lookup(int port_id, struct port_table_info *info)
 
 	rcu_read_lock();
 	_info = idr_find(&port_table_idr, port_id);
-	rcu_read_unlock();
-
 	if (_info) {
 		*info = *_info;
 		ret = 0;
 	}
+	rcu_read_unlock();
 
 	return ret;
 }
-- 
2.47.3

