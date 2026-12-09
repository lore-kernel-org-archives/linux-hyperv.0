Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828259;
	b=CVJUEI02BiOsUbjg+e8gEyFfsvG/BAlE3WpoloN5Gb26OW3Bi1hhfpXRlmmxOqunyLel
	 Wttz0hLbM2SFeo9HUX3Fc/66Wd0DwPSIgkyLgdYunR+Zw5x/EIoHnRipY2aab462Saih1
	 /1lts8kaEf7jXSuJ90RFZeQ6wUiAkLDjnckoxS/qu9HfxDqLQvn9iq1NMAqO5xIeXtofM
	 5ri5KrRxKLMMUq4bgiR7glqHWP7sAhZBBzT1qHU5Cy0ARULRiBs4hR9Yr6sC0p/ZTkVlA
	 wJdAYUIr+mI0/3xJGjz5GXn1vPiOB02xaboKTsuYh7Zn3v5iSYZ+tGnhtu6V0R2JmGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828259;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lncYBuQAOKgS4cJc78vH4yqcnq40MZJZzjzocLdXGOI=;
	b=QGN5dPG/FCMGnOkQPsdLy8MpUovWZwvm9J+vn08f4lN6ESgkEi7EEpVpUCabyYbVVdX9
	 ma4unXIJiK8OUV1FQS26psmMLDt3YpeM2EyFTx+dQs38xpAcU60Fr4kx+1i8pINiTbFzi
	 XOl6Uf/3MYqiPniIJAQZYiaWX3xp62wltRh3JKGDll1PAWyEe3HPur2l/FxWJwluZ+7Ci
	 dYe1iYhtIdT5li2oaN6L6UmkfFpRMI9oa9bUHOqb6eUs9JBERsQSHN39DqoQeDS0rPZcb
	 FdSkWHLsLgv0M0SUkiGls+fgZst6iazowgWDIBOi9S4hoKIqd622197dpdrUNVFfqqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EB7606A31D;
	Wed,  9 Dec 2026 14:57:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED4E21F0092B;
	Wed,  9 Dec 2026 14:57:33 +0000 (UTC)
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
Subject: Re: [PATCH] PCI: hv: Don't use container_of() on non-vPCI buses in
 config block ops
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
Cc: Dexuan Cui <decui@microsoft.com>, haiyangz@microsoft.com, 
 wei.liu@kernel.org, lpieralisi@kernel.org, kwilczynski@kernel.org, 
 mani@kernel.org, robh@kernel.org, bhelgaas@google.com, davem@davemloft.net, 
 jakeo@microsoft.com, saeedm@mellanox.com, linux-hyperv@vger.kernel.org, 
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
 abhamidipati@microsoft.com, stable@vger.kernel.org
In-Reply-To: <av+DI3Ff6qwD2yGc@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261119192937.570043-1-decui@microsoft.com>
 <av+DI3Ff6qwD2yGc@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Date: Wed, 09 Dec 2026 20:27:30 +0530
Message-Id: <179682825019.82809.5094299434959594529.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4262;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=oFJa4YxTK977bO5AE4sI8dESrCH78MC3owYXoSHo7dM=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGWxckl2gaiZWIRGlHpMbe7i7h9+xJCf8PA4HW
 /XkaevCGeOJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxlsXAAKCRBVnxHm/pHO
 9dA9B/43GkQXslb/qBLeHgOMjZt5zh/lQ6ri7IlI4knq1WTkAtR6YjlKNGL4zeWG3wkrxvur5zR
 wXPoYKYf40kK8aSBHWC4Iqd7ZODFKMdZIhwiK9Y+p8umc6r7B9+cSz3dU3GBwEqVRm7yKmtL8PW
 VdYyYLhZTL+MqQ7n8NQ8x6JeVZ0ph/s1rgUcR3GT852PQ5Pk0Zay3o6YNu4h7SBBMFQrR2p17Np
 XqA5p600dKX3qou58vf99h+3L8l/Yjfen4EIxVQvnvPQ/2J5ZjHUa/3kCD/y+XYERIL3tm1iHU/
 E5KETw1wCTvV29onOUqsMIv7d3XUpvLJy/onANtEQ+80NJoo
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-19 18:15 -0500, Hamza Mahfooz wrote:
> On Thu, Nov 19, 2026 at 11:29:37AM -0800, Dexuan Cui wrote:
> > From: Aditya Bhamidipati <abhamidipati@microsoft.com>
> > 
> > hv_read_config_block(), hv_write_config_block() and
> > hv_register_block_invalidate() are exported through hvpci_block_ops for
> > mlx5_core, which calls them for its PCI function whenever it runs in a
> > Hyper-V guest. They assume that pdev->bus->sysdata is embedded in a
> > struct hv_pcibus_device and use container_of() on it.
> > 
> > That only holds for buses created by pci-hyperv. A Hyper-V guest can also
> > have PCI devices behind other host bridges, for example the ACPI-enumerated
> > ECAM root ports used for ePCIe (emulated PCIe) device assignment on Azure.
> > For such a device, container_of() yields a bogus hv_pcibus_device, and
> > mlx5_core crashes on a ConnectX VF. On a 7.0-based kernel it crashes in
> > get_pcichild_wslot(), called from hv_register_block_invalidate() while
> > the VF probes. On a 7.3-based kernel the VHCA invalidate work sends a
> > packet on a bogus channel; UBSAN flags the spinlock, and a paging fault
> > follows:
> > 
> >   UBSAN: array-index-out-of-bounds in kernel/locking/qspinlock.h:68:9
> >   index 2129 is out of range for type 'long unsigned int [512]'
> >   Workqueue: mlx5_hv_vhca mlx5_hv_vhca_invalidate_work [mlx5_core]
> >   Call trace:
> >    queued_spin_lock_slowpath+0x644/0x6e0
> >    _raw_spin_lock_irqsave+0x98/0xf0
> >    hv_ringbuffer_write+0x98/0x340
> >    vmbus_sendpacket+0x9c/0x100
> >    hv_read_config_block+0xf4/0x1b0
> >    hyperv_read_cfg_blk+0x28/0x80
> >    mlx5_hv_read_config+0x6c/0x130 [mlx5_core]
> >    mlx5_hv_vhca_control_agent_invalidate+0x8c/0x280 [mlx5_core]
> >    mlx5_hv_vhca_invalidate_work+0x88/0x120 [mlx5_core]
> >    process_one_work+0x1dc/0x5b8
> > 
> > Commit 0d5acba6331c ("Drivers: hv: vmbus: Export hv_vmbus_exists() and
> > use it in pci-hyperv") fixed the same crash for guests without VMBus, by
> > not installing the ops at all. These guests do have VMBus, and their NIC
> > and OS disk are on vPCI buses, so the ops are installed and a per-device
> > check is still needed.
> > 
> > Treat the bus as a vPCI bus only if its ops are hv_pcifront_ops, and
> > return -EOPNOTSUPP otherwise. mlx5_core ignores a failure to register the
> > Hyper-V VHCA invalidate callback, so the VF probes normally.
> > 
> > Tested on an Azure ARM64 VM with 8 ConnectX VFs behind ACPI ePCIe host
> > bridges, with a 7.0- and a 7.3-based kernel: all 8 VFs probe and their IB
> > ports go Active, and a test module confirms that all three ops
> > return -EOPNOTSUPP for a device that is not on a vPCI bus.
> > 
> > Fixes: e5d2f910cfec ("PCI: hv: Add a paravirtual backchannel in software")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Aditya Bhamidipati <abhamidipati@microsoft.com>
> > Signed-off-by: Dexuan Cui <decui@microsoft.com>
> > ---
> > 
> > It's based on the PCI tree's for-linus branch, and can also apply cleanly
> > to v7.4-rc3, pci/next, hyperv-next and linux-next.
> > 
> >  drivers/pci/controller/pci-hyperv.c | 36 +++++++++++++++++++++--------
> >  1 file changed, 27 insertions(+), 9 deletions(-)
> > 
> > diff --git a/drivers/pci/controller/pci-hyperv.c b/drivers/pci/controller/pci-hyperv.c
> > index 824cf27e85e67..029d66a171216 100644
> > --- a/drivers/pci/controller/pci-hyperv.c
> > +++ b/drivers/pci/controller/pci-hyperv.c
> > @@ -1451,6 +1451,21 @@ struct hv_read_config_compl {
> >  	unsigned int bytes_returned;
> >  };
> >  
> > +/*
> > + * The config block ops are exported through hvpci_block_ops and can be called
> > + * for any PCI device, including devices behind a non-Hyper-V host bridge
> > + * (for example, ACPI-enumerated ePCIe roots). Only devices on a bus created by
> > + * this driver are backed by a struct hv_pcibus_device.
> > + */
> > +static struct hv_pcibus_device *hv_pci_dev_to_hbus(struct pci_dev *pdev)
> 
> nit: seems like this would be a good candidate for inlining.
> 

No, please don't do that. Nowadays, compilers are smart enough to inline a
function on their own and also note that the 'inline' keyword only serves as a
hint to them.

- Mani


