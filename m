Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459293;
	b=N0PSjTyIdYHZO4xhxtnfSlDqbATnL8nICoA3kyVgKhTT+fCbmV6hnEAmSbxqh+h2xQ3F
	 u/ill4P8jMg9wz+6aip6WpRyHnfHS831bZ5K6gO1WxGuKiqlfi80SwyccOlDC5rlOgwpE
	 ep6b8IjY6y5mdHyMaj0v5iVA1xCpuR7Ay1KmktBGl4WcOsOkimjyi+iyyXsBFW8Xtn5zm
	 Goa6tXNmNQ7n6vGycZ6WhqRcuO/byZFvDY8lJiWM19jG5DOI+zuLP3fVIBExeZizViVFy
	 K71i1KJ4ssUivzdUSEjFBCl9x6UTJkIoAR/MoALYsQe1tyuuOEJtfCcmtBIKIPxjTHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459293;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=el9FnZGCALyR+RP9FO1yFc/+ljOGvd5wB41O1poOmws=;
	b=VzE91hIw2iPGisOuzmRAjzDpojLqsZMB85Mt5iZzmUmdXxdmliQZnx82APnOKu24d57b
	 MJvANHS8tehoKVZkOjrAYcl2EbomoXR8i3+JTeuDKc+b+k0A88KBvFpp79Gu9k0RG9hcD
	 2dJL+rt3pbl3gJZFEluG0TAWANv9nOsLcZfORsyGKu7Bhv7IsimAmUGfKgCVWKict3O2n
	 gsYNW2HJ32xZLLpJjZcaStVbSXCAMaz4jbuN1ptb1sYlkJ/6DuAvsDUvhtJdQEGop0GqG
	 /YX4EYjaGnIq5CDocwt9R+e9BdCb6+C0OYVKeGYiU0nF0nj4kMwBBgL3BAtDv/eOAcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=cv2lNwpv;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 629CD606A31D;
	Wed, 16 Dec 2026 22:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 629CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=cv2lNwpv
Received: from mrdev.corp.microsoft.com (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id 1B27320B7188;
	Wed, 16 Dec 2026 14:14:52 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 1B27320B7188
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797459292;
	bh=el9FnZGCALyR+RP9FO1yFc/+ljOGvd5wB41O1poOmws=;
	h=From:To:Cc:Subject:Date:From;
	b=cv2lNwpvpDcyuBLsfqZvzV0TYlt411/lT2/39Exyv6FxdoDAGAesuBl6ubNehkUFZ
	 jULarYOTnLMnGHH7lych3Opt6n+doXqWHDrP4VfDWnJ2lWRSd4LvWS4VcRaG984ptu
	 g9tTibYGKTrufWnhm2wWMTxQkH/vFGvhGXVBqAHc=
From: Mukesh R <mrathor@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	mhkelley58@gmail.com,
	kameroncarr@linux.microsoft.com
Subject: [PATCH 0/3 V1] Handle timeouts for x86 CVMs
Date: Wed, 16 Dec 2026 14:14:40 -0800
Message-ID: <20261216221443.1983133-1-mrathor@linux.microsoft.com>
X-Mailer: git-send-email 2.51.2.vfs.0.1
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

This tiny series handles timeouts for confidential VMs. Last commit
desribes the issue and the solution.

Thanks,
-Mukesh

V1:
 o Remove check for timeout in hv_snp_boot_ap(), not needed anymore.
 o Don't have to initialize rdx=param1 and r8=param2 every time in
   the loop in hv_tdx_hypercall() in case of timeouts. Only r10=control
   changes.

Mukesh R (3):
  Drivers: hv: Rename HV_STATUS_TIME_OUT
  Drivers: hv: Create REP_COUNT define
  x86/hyperv: Handle hypercall timeouts on hw confidential VMs

 arch/x86/hyperv/ivm.c          | 52 +++++++++++++++++++++++++++-------
 arch/x86/kvm/hyperv.c          |  2 +-
 drivers/hv/hv_common.c         |  2 +-
 include/asm-generic/mshyperv.h | 14 ++++++++-
 include/hyperv/hvgdk_mini.h    | 10 +++++--
 5 files changed, 63 insertions(+), 17 deletions(-)

-- 
2.51.2.vfs.0.1

