Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488960;
	b=RTaqZl7MTpxZ9Wve+AsP0t/IhIcmucy5OJWvYl1wdV3xyGbIHw7i1zizRK/zXwxazv9q
	 fEfrWA6/sB8kwim+0Ncaa9wRMhKO7e0JJe81alEJE1u+4f2vEic13QZulS1WaKyn+dNHs
	 lcGjfFbcal5W0bodcyWGiMjDWUoXlYDT7qSmM/zyO9n8Kldd2GpQc6bCv8HSrDu1aPtvN
	 etBjnXTlz6LZBW8FY0lvOci+ukmbOE7u2cf++JM0RveCX0iMBLqrNob6Ekq1GdwCxTZQJ
	 sm0fPI8zuNiCLt4uHxOga55/nSwu/DablQcuoTLnVWAHMhQusnFAff7iaCMPami6Bqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488960;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fcSq6T2JX8EwunfWDF7EQVX/Z4lMFo1OuCLcSOqc3Gk=;
	b=2AMIobMuDjS5fIDd0dsrgbZzbVNnmAnePcVJ2D0m3x42Wro6uflQT0UE0EvININRzN3j
	 VmETmdJ/IvPA5dTp0YtlnpiAxY7uBsTVpV81zcDeb+pu+o4CYVgNgbCODJ6OlMvHIoeZf
	 Qq/55cMhSe+rKxIf5v7HM4WNpseC96SiS/r1vp03PPgWmK6GS7rEVaj35u7z/204Bq66x
	 f9l+NiDn3jFUGfccsPVgOz4kMdNfWfY/62DcD4I+8jjkfKeksPRQvcbPAQ7rrirXgjdwy
	 enqjJSLT9+W2WLt70XuM+MmrDpc12S79T52owW33AjTGsjL9kWKrTbj1Cka1cVwKmDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267B8606A31D;
	Thu, 17 Dec 2026 06:29:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03EE81F00936;
	Thu, 17 Dec 2026 06:29:14 +0000 (UTC)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH 1/1] PCI: hv: Keep MSIX table decrypted in the CoCo
 VM
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Tianyu Lan <ltykernel@gmail.com>
Cc: bhelgaas@google.com, haiyangz@microsoft.com, wei.liu@kernel.org, 
 decui@microsoft.com, lpieralisi@kernel.org, kwilczynski@kernel.org, 
 mani@kernel.org, robh@kernel.org, Tianyu Lan <tiala@microsoft.com>, 
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pci@vger.kernel.org, mhklinux@outlook.com
In-Reply-To: <20261208153708.130491-1-tiala@microsoft.com>
References: <20261208153708.130491-1-tiala@microsoft.com>
Date: Thu, 17 Dec 2026 11:59:03 +0530
Message-Id: <179748894334.62896.6855413115132089696.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=675;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=JN0XmktYHEzh/ihLaT4O/1CERauUYZA6ZDZczdPfhqk=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrI4Ey6Z8rkPgupChMjzHWQA46R3iAJfZlcJgNz
 ZdC4fvL1ieJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayOBMgAKCRBVnxHm/pHO
 9Q+4CACVG5XF5oqaqBCLUGJ9rclHBb30Av9XghJMWy9/ZM4qkeIgreZ6SiI3ODSYTeXMMQmwjzo
 VEp5aOdW4zsqxQc/gSrCANI5nBVlb2CWgl2FRcuTHKQMVd2Z0ahWsbRstzhLnRddMbuZdpgIInw
 eqZakG5o9mZju2bYoW5KQnapnTnmMU9b27xR/ySf7Z4BzP0qPdWY1JsWPy7jnplsIOT19OBura5
 cQXIyTOv4Xfaob7giZwOUxGmP1yemTqXYK3ZPPjoIIxEpZN3WstKajnFr/+JVsKxDf0Jt+AZZAL
 HDuRwhixafT11WaMtuD5xaiT1yvcgvfraUhstBuiMR7YzMZ+
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-08 23:37 +0800, Tianyu Lan wrote:
> MSIX table should be decrypted in the CoCo and hypervisor
> may get guest interrupt information to emulate
> interrupt deliver.
> 
> MSIX table locates in the PCI Bar and these MMIOs are mapped
> as decrypted now in the CoCo VM. PCI device with T-Disp support
> in CoCo VM may support decrypted MMIO and so the MSIX also may
> be mapped as decrypted in the MSI core code.
> 
> To keep MSIX table to be mapped as decrypted in T-Disp case, remap
> the table in PCI Hyper-V driver and T-Disp capability check will be
> added in the future.

No sob? Please read Documentation/process/submitting-patches.rst

- Mani


