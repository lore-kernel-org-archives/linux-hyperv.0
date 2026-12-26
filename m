Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287131;
	b=zH55thKkW2QZGQJc8KQHsJ8Gdsl8yqsYHNArUvi0tknR2odIW640JN6zc3bZE3qjmj2x
	 jYfbY8tK8gSeRTqpjUSq9u6pT3+sHppmgPkb7nUoLQLT23X/dL1Ln9akc9LByMEbUvxq2
	 t0tFUojw4e0SXR122id7j67/gd5EowBA/cYGgZtyaVjddyrjxz4pNhBC/wLdFqIES5gMz
	 X/0vJXCkn3Og6CPsE0k8cKN9lZJ1wnAjW+mzGkdhM6VKGg2x67SSM2FyR21zR7tVk/ywi
	 kxTcUD1w8MyG+v1T/AJRgVmSJnUWG3+S8/xtDBBUItKsRSL9fiylRq4M2nuamoE8NKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287131;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NPRUeTTxmKBX5n4twqCknZWwsuW9g57d4ZI/fmj2Qjs=;
	b=H+zkI36glSBLXFJ/CSwPhxJMWzO6UfuG9ixwEsCIII4j4so8eybjACwB2MKmu7WAwm8V
	 y0bIKP7ie1qqu5vhXoKG1suCmPKGD33T782AaOc8z4ex6E0KzPYv0zzxJCMf/SXHvzKo6
	 A9rkoj19lFnQbPvvz6lSYtC80LXN6sI2NZFdq5bfUme3voS22AtN6bGfNDa55zGLDq2Fu
	 1X4VcmYnub8SAtOh7C1XuoZKYeUbyK8EqWp0QaszGetgM/H8YBcExSGHrX0QchSIajKxM
	 mlvgyxq2yu91IMbZGSHGFLJLgx7A1Fbs4KIGL5kIBqtLbRv4H1ePpAaLGODWHACX81g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hORvacwy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B98606A31A;
	Sat, 26 Dec 2026 12:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hORvacwy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C09FC1F000D9;
	Sat, 26 Dec 2026 12:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798287131;
	bh=NPRUeTTxmKBX5n4twqCknZWwsuW9g57d4ZI/fmj2Qjs=;
	h=From:To:Cc:Subject:Date;
	b=hORvacwyuS39lnC74NupgCF1SV2WAgV3+BewTOZPLRDeLMhOYbePOHGUb4TqJNde2
	 agPwF/tL4kiTHPOKjDUuyq1M1xHcNI8gvJqkYQkBCgK8nyxQf+oo58HK0pWhMki4fu
	 MeexpA/XGYeZPuLOoO9sDbmZHBQGAeQjcHVS8lfDzAHtEGKfpj2cFGAgeZkbIb7+1k
	 6a/z65zWqqDqs0EA6Iv7OtT+/AqCc10JmsvDGQ+z4gUiOFNpoQG1ZimXv5a70fAVKI
	 dU89bZpJ6k6W8UDHXA5mEINwdD4S7NPE/dWtPuyM+3sRUZU+D3pqK8/JA7f+EDphWx
	 lzSEkVZ/Zbv7g==
From: Hamza Mahfooz <hamza@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Wei Liu <wei.liu@kernel.org>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Allen Pais <apais@linux.microsoft.com>,
	Dexuan Cui <decui@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [GIT PULL] Hyper-V next for 7.5
Date: Sat, 26 Dec 2026 07:11:30 -0500
Message-ID: <20261226121130.1869931-1-hamza@kernel.org>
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

Hi Linus,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/hyperv/linux.git tags/hyperv-next-signed-20261226

for you to fetch changes up to b5bef1bd5ef1193537ad32ed14ed35229e07aa94:

  MAINTAINERS: Add more Hyper-V maintainers (2026-12-26 06:29:48 -0500)

----------------------------------------------------------------
hyperv-next for v7.5-rc1
 - Add Arm CCA Realm support for Hyper-V guests (Kameron Carr)
 - Add an MSHV ioctl to scrub partition state (John Starks)
 - Add an MSHV ioctl to get hypervisor system properties (Hamza Mahfooz)
 - Add per-CPU VTL transition statistics to mshv_vtl (Naman Jain)
 - Fix L1VH panics by removing deposited pages from the direct map (Magnus
   Kulke)
 - Miscellaneous cleanups (Josef Bacik, Mukesh Rathor)
 - Update MAINTAINERS and mailmap (Wei Liu, Roman Kisel)
----------------------------------------------------------------
Hamza Mahfooz (1):
      mshv: add ioctl to get hypervisor system properties

John Starks (1):
      mshv: Add an ioctl to scrub partition state

Josef Bacik (1):
      mshv_vtl: don't print the raw value of a kuid_t

Kameron Carr (6):
      arm64: rsi: Add RSI host call structure and helper function
      arm64: hyperv: Detect Hyper-V via RSI host call in CCA Realms
      arm64: hyperv: Add per-CPU RSI host call infrastructure for CCA Realms
      Drivers: hv: Mark shared memory as decrypted for CCA Realms
      arm64: hyperv: Route hypercalls through RSI host call in CCA Realms
      arm64: hyperv: Implement hv_is_isolation_supported() for CCA Realms

Magnus Kulke (1):
      mshv: remove deposited pages from direct map

Mukesh R (1):
      mshv: Change parameter passing to hv_call_create_partition()

Naman Jain (1):
      mshv_vtl: Add a per-CPU transition statistics ioctl

Roman Kisel (1):
      mailmap: add entry for Roman Kisel

Wei Liu (1):
      MAINTAINERS: Add more Hyper-V maintainers

 .mailmap                               |   1 +
 Documentation/virt/hyperv/index.rst    |   1 +
 Documentation/virt/hyperv/mshv-vtl.rst | 106 ++++++++++++++++++++++
 MAINTAINERS                            |   6 +-
 arch/arm64/hyperv/hv_core.c            | 155 +++++++++++++++++++++++++--------
 arch/arm64/hyperv/mshyperv.c           |  62 ++++++++++++-
 arch/arm64/include/asm/mshyperv.h      |   4 +
 drivers/hv/hv_common.c                 |  17 +++-
 drivers/hv/hv_proc.c                   | 112 ++++++++++++++++++++++--
 drivers/hv/mshv_root.h                 |   6 +-
 drivers/hv/mshv_root_hv_call.c         |  56 ++++++++++--
 drivers/hv/mshv_root_main.c            | 105 +++++++++++++++++++++-
 drivers/hv/mshv_trace.h                |  17 ++++
 drivers/hv/mshv_vtl_main.c             |  79 ++++++++++++++++-
 include/asm-generic/mshyperv.h         |   5 ++
 include/hyperv/hvgdk_mini.h            |   1 +
 include/hyperv/hvhdk.h                 |   4 +
 include/hyperv/hvhdk_mini.h            |   1 +
 include/linux/arm-rsi-cmds.h           |  22 +++++
 include/linux/arm-smccc-rsi.h          |   7 ++
 include/uapi/linux/mshv.h              |  76 ++++++++++++++++
 21 files changed, 780 insertions(+), 63 deletions(-)
 create mode 100644 Documentation/virt/hyperv/mshv-vtl.rst
