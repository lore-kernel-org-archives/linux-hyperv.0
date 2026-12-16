Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418657;
	b=13+x6PW3/T7onR/TTmKArl7ksP+oa150RPD+M/aQvWjGf6vLZCLG7xRUZRUwF4Zd4K/I
	 3vRMDUFF6a4QyE1oARh2bL+rjLqy1nomDWCEfpx5TAml1RvqW2xjkJq6wbWqqHkgiPsaN
	 Vqez5y9iUl1b5H1YdxbMqkK6rVWSUbVMmu6lDRqw7FvNvmnOYQf4Kj1Fcf3cNAPkTQkZV
	 c97dZaE53DMS4tAEFOsoaaxrDxc8OmNARopxG5g1aKjMOJUcWGlvi+UIeTpDnNvTGtGOF
	 2TgdzYpDjoCDgtibJw6SISvlG09ZDFCvWYONPYo84F8XHI/0m4yx1oJfKFYUaJs26Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418657;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=Dn+M5bd272gVUDBraZTUy1Xvv1yPGlmnvZZbbf8EwHM=;
	b=ITG/LfsJeIKmZZhtO/RY0fkqZyzKNHHwXpQ6VbXHSuPlepmXND4Y/dX/tFyPPn/Df0Q4
	 GRyexBEodcSlWQ+rOaqSjTpsn7C5uHMqcMyF6CCMUsJBzobe5WdJTqWw5VnlFuelSquhj
	 VuB0bNRq8OzhSVsi0hnFjV/aLPurM21UUpcewHwMdtU2PT135K2EXIH1tPOeIVGsTLGAF
	 tkmWjxWy1AkNvDwueBDCkq5tYKyIoJo8aEAIZm3NF+9JPwMFRqh54UqjLJROf0blBy0ON
	 9fawKnyPeZe+qBj7Fg6eGtvBvVRjWZiuJvNe8ozFDpj75e6ognQ+0SP414jyHMBs+YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=SAjEWg6H;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3122D606A320;
	Wed, 16 Dec 2026 10:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3122D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=SAjEWg6H
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jq9qH14C4zMlwy;
	Wed, 16 Dec 2026 11:57:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797418651;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Dn+M5bd272gVUDBraZTUy1Xvv1yPGlmnvZZbbf8EwHM=;
	b=SAjEWg6HtsIcAzviKTBgLCVX9ZPtNNIXK+a5qTmpRFkuojcd/u4npUY83gYMt8V15YZvJ5
	PYy1eCfL5AH4qtbbFHmX30YAATatApXpeYf6zRruCfpSqVn0dM0OWZDYh4xYnGOfj2k60+
	O2PmhXe2rWbRFYFnaGktQdTRoMmS7pJY0oKbmur7B33ckx5AhmOxJMgWsG99K8mMxdAYSg
	T8DXO60lgwqVNxxWdqb6tRmQHIfRzZvKqB06fP1WOTAIKXnH41FE1gnPfeQ2G8GciaETm0
	K9XWqZn05jyzkMyBgoxjDtdi5cLO99Y+r4DtRNFBJrDxD6gZp7qaIUYnLrqPCg==
From: Roman Kisel <vdso@mailbox.org>
To: akpm@linux-foundation.org,
	linux-kernel@vger.kernel.org
Cc: namjain@linux.microsoft.com,
	linux-hyperv@vger.kernel.org,
	Roman Kisel <vdso@mailbox.org>
Subject: [PATCH v2] mailmap: add entry for Roman Kisel
Date: Wed, 16 Dec 2026 02:56:48 -0800
Message-ID: <20261216105648.3962183-1-vdso@mailbox.org>
X-Mailer: git-send-email 2.56.1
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
X-MBO-RS-ID: c7cefcb8c2a18d1acaf
X-MBO-RS-META: xftk5uerqjrzhd8jzq53sc1prcrkmfbe

Map my personal email to my business email (now defunct).

Signed-off-by: Roman Kisel <vdso@mailbox.org>
Reviewed-by: Naman Jain <namjain@linux.microsoft.com>
---
v1: https://lore.kernel.org/linux-hyperv/20261216053633.3889036-1-vdso@mailbox.org/

Changes since v1:
 * Maintain rows alphabetically sorted (thank you, Naman!)
---
 .mailmap | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.mailmap b/.mailmap
index 3b79640629dd..f40c4cbb3143 100644
--- a/.mailmap
+++ b/.mailmap
@@ -846,6 +846,7 @@ Rodrigo Siqueira <siqueira@igalia.com> <Rodrigo.Siqueira@amd.com>
 Roman Gushchin <roman.gushchin@linux.dev> <guro@fb.com>
 Roman Gushchin <roman.gushchin@linux.dev> <guroan@gmail.com>
 Roman Gushchin <roman.gushchin@linux.dev> <klamm@yandex-team.ru>
+Roman Kisel <vdso@mailbox.org> <romank@linux.microsoft.com>
 Ronak Doshi <ronak.doshi@broadcom.com> <doshir@vmware.com>
 Muchun Song <muchun.song@linux.dev> <songmuchun@bytedance.com>
 Muchun Song <muchun.song@linux.dev> <smuchun@gmail.com>
-- 
2.56.1

