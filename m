Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535591;
	b=GfJl6lUHFdWm/37425uqrg7TMctBQsOoGYa0E5nr/wIHFPH3OlRcSopnOpafwhR7YABE
	 RgzoNANw89WQpqlMhB/cdvgByq69yMINZlvqZE83cDuUOxrfhq6IFVAGR1AUJtI8rOF2r
	 eRSFkbYA/uR1w5kzSlFhPT6gt/0ATuRi+jv5IihzFMv1KZho7ThmY7oKEtyxjU9zif1Lh
	 GoPzXUTHsjeAPmj754nTBZ0GacDrRnPUQjUzoqJvbH5V07CnYrI/OyM/nu8REzEw4nSD0
	 JVp35CWxffiCzqguuNdvrBI9QaSH+HWtEKAwoX/181xgG7aLDRCrnbmDvX8F8WK+tBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535591;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/ZMhJUcedlYBIsZY8An6fpH6k51X8AivltfMsly2PLU=;
	b=PGeUUdnaOBgETNyjpoj9ypAGN4fV5dcRSYYTEhEU1fNeqSUa13jd2/2MJFyEv7Eg+/nj
	 Zg78rUBPZVBjHyu7OBbarpS+R1fJVMyMIYkduVtHb8Wu7yA/ZWakl5wz6787GZA+iGWqB
	 MUrBpu37Hb10HIfn76YJ9qqaqniPdF1xKjepKo7bF5f4lfXbYCg/hkMSofuKfYE1oi80U
	 ZgGV3FQwZdwVjcYyraqoGYg6p0GiCWVd9NCRbAHG5t/8UeJcXOrzrg1ZM1hTW57YsVaSo
	 T5rtkdSorEfKuJlR40YBdzpWsg+FJpGibsA7PKrN2kXEbARIcooDfmG/9k5RpAySS5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ow1/c1Y6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2CF606A68F
	for <linux-hyperv@vger.kernel.org>; Tue, 29 Dec 2026 09:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ow1/c1Y6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1949B1F000DB;
	Tue, 29 Dec 2026 09:13:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798535591;
	bh=/ZMhJUcedlYBIsZY8An6fpH6k51X8AivltfMsly2PLU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ow1/c1Y6VdlIaXyntTwp1e3r98mPAekBf3+0je04OCZLcm8j4Ls7OlGFr+tw6oDrR
	 lvNLaGvgAJYMh/QqJ0TJmmephmxUHZEs69j7CzrR/rnn1Ae9NCCL+9Q2Vg8fkOZNK1
	 1SgDQVE9QDiTCO0TbjHW86A2Y9LvimnMJyvzcHwMmevZwSCNdF9uWVtIRDw6dVcwV6
	 +AJRa8HvkwA48d7Hw6BNXLGqKHKCBXMiTH7HUCbOUMR4Y6iOthEjzKBWmspkdDEyx6
	 Z+LsyO7UNS7WMf1PRKtysiO/LSJU0sEcoNme0rgE3Mt87UA8fgO4o33OhQABSoKncM
	 wNgKqUWA9JebA==
Message-ID: <sashiko-outbox-291315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v6] net: mana: fix reset work race with device
 removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fan Wu" <fanwu01@zju.edu.cn>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261228091231.186408-1-fanwu01@zju.edu.cn>
References: <20261228091231.186408-1-fanwu01@zju.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 09:13:10 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] net: mana: missing EXPORT_SYMBOL_NS for mana_service_active()
- [High] net: mana: WAIT_VFS deferral wedges PF on inverted SR-IOV lock
  model
- [Medium] net: mana: system_state check after removal loses PCI device
- [Medium] net: mana: mana_serv_rescan() race with unbind or shutdown
  loses device
- [Medium] net: mana: mana_serv_reset() sleeps and resumes after
  MANA_SERV_DEAD
- [Medium] net: mana: module_put(THIS_MODULE) in system_wq work races
  rmmod
- [Medium] net: mana: FPGA reconfig in mana_serv_rescan() drops
  bus->self removal
- [Low] net: mana: KCSAN data race on gc->serv_in_flight in
  mana_service_quiesce()
--

commit 938436e27e2937f65401d7d5715ba9af3344348a
Author: Fan Wu <fanwu01@zju.edu.cn>

net: mana: fix reset work race with device removal

This commit adds reference counting and a state machine to synchronize MANA
hardware service work with probe, remove, shutdown, and SR-IOV teardown on
PCI and CDX transports.

Link: https://lore.kernel.org/netdev/20260927105243.592348-1-fanwu01@zju.ed=
u.cn/

> diff --git a/drivers/net/ethernet/microsoft/mana/gdma_main.c b/drivers/ne=
t/ethernet/microsoft/mana/gdma_main.c
> index 0e352d63da024..56a63c9145bce 100644
> --- a/drivers/net/ethernet/microsoft/mana/gdma_main.c
> +++ b/drivers/net/ethernet/microsoft/mana/gdma_main.c
> @@ -676,6 +676,85 @@ int mana_schedule_serv_work(struct gdma_context *gc,=
 enum gdma_eqe_type type)

[ ... ]

> +/*
> + * mana_service_active - true while driver-level recovery actions must
> + * hold off: a cycle is in flight, owns its PCI tail, or the gc is not
> + * fully probed and living.
> + */
> +bool mana_service_active(struct gdma_context *gc)
> +{
> +	unsigned long flags;
> +	bool active;
> +
> +	spin_lock_irqsave(&gc->serv_lock, flags);
> +	active =3D gc->serv_state !=3D MANA_SERV_LIVE || gc->serv_in_flight ||
> +		 gc->serv_pci_owner !=3D MANA_SERV_PCI_NONE;
> +	spin_unlock_irqrestore(&gc->serv_lock, flags);
> +
> +	return active;
> +}

[Severity: High]
Is EXPORT_SYMBOL_NS(mana_service_active, "NET_MANA") missing here?

gdma_main.o is linked into gdma_core.ko while gdma_pci.o is linked into
mana.ko, where mana_sriov_configure() calls mana_service_active().  Without
the export, modular builds with CONFIG_MICROSOFT_MANA=3Dm fail in modpost w=
ith
an undefined symbol error.

[ ... ]

> diff --git a/drivers/net/ethernet/microsoft/mana/gdma_pci.c b/drivers/net=
/ethernet/microsoft/mana/gdma_pci.c
> index d74293e8b7a7d..bf5ff1c8041b3 100644
> --- a/drivers/net/ethernet/microsoft/mana/gdma_pci.c
> +++ b/drivers/net/ethernet/microsoft/mana/gdma_pci.c
> @@ -33,69 +33,145 @@ static struct mana_dev_recovery_work {

[ ... ]

> +static void mana_service_cycle_gc_done(struct gdma_context *gc)
>  {
> -	struct pci_bus *parent;
> +	unsigned long flags;
> =20
> -	pci_lock_rescan_remove();
> +	spin_lock_irqsave(&gc->serv_lock, flags);
> +	gc->serv_in_flight =3D false;
> +	wake_up(&gc->serv_waitq);
> +	spin_unlock_irqrestore(&gc->serv_lock, flags);
> +}
> =20
> -	parent =3D pdev->bus;
> -	if (!parent) {
> -		dev_err(&pdev->dev, "MANA service: no parent bus\n");
> -		goto out;
> -	}
> +/* Close admission and drain an in-flight cycle.  A SERVICE claim is
> + * kept only when this task is the executing cycle (gc->serv_worker);
> + * any other task is an external teardown and revokes it.
> + */
> +static void mana_service_quiesce(struct gdma_context *gc)
> +{
> +	unsigned long flags;
> =20
> -	pci_stop_and_remove_bus_device(pdev);
> -	pci_rescan_bus(parent);
> +	spin_lock_irqsave(&gc->serv_lock, flags);
> +	gc->serv_state =3D MANA_SERV_DEAD;
> =20
> -out:
> -	pci_unlock_rescan_remove();
> -}
> +	if (gc->serv_pci_owner !=3D MANA_SERV_PCI_SERVICE ||
> +	    current !=3D gc->serv_worker)
> +		WRITE_ONCE(gc->serv_pci_owner, MANA_SERV_PCI_ABORTED);
> =20
> -static void mana_serv_fpga(struct pci_dev *pdev)
> -{
> -	struct pci_bus *bus, *parent;
> +	spin_unlock_irqrestore(&gc->serv_lock, flags);
> =20
> -	pci_lock_rescan_remove();
> +	wait_event(gc->serv_waitq, !READ_ONCE(gc->serv_in_flight));
> +}

[Severity: Low]
Should the writes to gc->serv_in_flight in mana_service_cycle_gc_done(),
mana_service_claim_pci_tail(), and mana_pci_schedule_serv_work() use
WRITE_ONCE()?

mana_service_quiesce() evaluates READ_ONCE(gc->serv_in_flight) outside
gc->serv_lock, so unmarked stores under gc->serv_lock trigger a KCSAN data
race.

[ ... ]

> +/* Detach before taking the rescan lock: MANA remove disables SR-IOV,
> + * which takes that lock itself.  Nothing can rebind after kill_device().
> + */
> +static void mana_serv_rescan(struct pci_dev *pdev, struct gdma_context *=
gc,
> +			     bool fpga)
> +{
> +	struct pci_bus *bus;
> +	unsigned long flags;
> +	bool claimed =3D false;
> +
> +	device_lock(&pdev->dev);
> +	spin_lock_irqsave(&gc->serv_lock, flags);
> +	if (gc->serv_pci_owner !=3D MANA_SERV_PCI_SERVICE)
> +		goto unlock;
> +
> +	if (!device_is_registered(&pdev->dev) || pdev->driver !=3D &mana_driver=
 ||
> +	    pci_get_drvdata(pdev) !=3D gc || !pdev->bus) {
> +		gc->serv_pci_owner =3D MANA_SERV_PCI_NONE;
> +	} else if (pci_num_vf(pdev)) {
> +		/* The VF-disable callback holds this same device lock. */
> +		gc->serv_tail_fpga =3D fpga;
> +		gc->serv_pci_owner =3D MANA_SERV_PCI_WAIT_VFS;

[Severity: High]
Can deferring removal to MANA_SERV_PCI_WAIT_VFS leave a PF with active VFs
permanently wedged, and is the SR-IOV locking assumption here inverted?

pci_disable_sriov() -> sriov_disable() -> sriov_del_vfs() ->
pci_iov_remove_virtfn() calls pci_stop_and_remove_bus_device(virtfn), which
does not take pci_rescan_remove_lock; it asserts that the caller already
holds it via lockdep_assert_held(&pci_rescan_remove_lock).  The comment here
(and in mana_sriov_configure() and the commit message) states the opposite.

Because mana_serv_rescan() bails out into MANA_SERV_PCI_WAIT_VFS whenever
pci_num_vf(pdev) is non-zero, a failed mana_gd_resume() in mana_serv_reset()
leaves the PF torn down with no HWC, no IRQs, and detached netdevs.  On
GDMA_EQE_HWC_FPGA_RECONFIG, it leaves PF and VF DMA and interrupts active
during hardware reconfiguration.

While serv_pci_owner stays MANA_SERV_PCI_WAIT_VFS, mana_pci_schedule_serv_w=
ork()
rejects all future service requests with -EBUSY and mana_service_active()
stays true.  Nothing disables VFs automatically, and if any VF is assigned =
to
a guest, mana_sriov_configure(pdev, 0) refuses manual disabling with -EPERM.

> +	} else if (kill_device(&pdev->dev)) {
> +		gc->serv_worker =3D current;
> +		claimed =3D true;
> +	} else {
> +		gc->serv_pci_owner =3D MANA_SERV_PCI_ABORTED;
> +	}
> +unlock:
> +	spin_unlock_irqrestore(&gc->serv_lock, flags);
> +	device_unlock(&pdev->dev);
> +	if (!claimed)
> +		return;
> +
> +	device_release_driver(&pdev->dev);

[Severity: Medium]
Can a concurrent sysfs unbind or shutdown race into the window between
device_unlock(&pdev->dev) and device_release_driver(&pdev->dev)?

CPU0 (kworker)                    CPU1 (sysfs unbind)
mana_serv_rescan()
  device_lock(&pdev->dev)
  kill_device(&pdev->dev)
  gc->serv_worker =3D current
  device_unlock(&pdev->dev)
                                  device_lock(&pdev->dev)
                                  mana_gd_remove()
                                    mana_service_quiesce()
                                      serv_pci_owner =3D ABORTED
                                  device_unlock(&pdev->dev)
  device_release_driver()
  pci_lock_rescan_remove()
  pci_stop_and_remove_bus_device()  <-- removes device
  serv_pci_owner !=3D SERVICE         <-- skips pci_rescan_bus()

Because CPU1 is not gc->serv_worker, mana_service_quiesce() sets
MANA_SERV_PCI_ABORTED while leaving pdev registered.  CPU0 then removes pdev
unconditionally and skips pci_rescan_bus(bus), permanently losing the PCI
device (and kill_device() already set dev->p->dead, making it unbindable
even if removal were skipped).  A racing mana_gd_shutdown() hits the same
window, triggering an unexpected mana_gd_remove(), removing pdev, and
sleeping 10 seconds under pci_rescan_remove_lock on FPGA reconfig.

> +	pci_lock_rescan_remove();
> +	if (device_is_registered(&pdev->dev)) {
> +		bus =3D pdev->bus;
> +		pci_stop_and_remove_bus_device(pdev);
> +		if (fpga)
> +			msleep(MANA_SERVICE_PERIOD * 1000);
> +		if (READ_ONCE(gc->serv_pci_owner) =3D=3D MANA_SERV_PCI_SERVICE &&
> +		    system_state =3D=3D SYSTEM_RUNNING)
> +			pci_rescan_bus(bus);
> +	}
>  	pci_unlock_rescan_remove();
>  }

[Severity: Medium]
Does routing GDMA_EQE_HWC_FPGA_RECONFIG through single-function removal here
break the FPGA reconfiguration protocol?

Commit 7768c5f41733 ("net: mana: Add handler for hardware servicing events")
implemented mana_serv_fpga() to remove bus->self and rescan bus->parent so
sibling functions on the FPGA bus are torn down before reload and the
upstream bridge is re-enumerated afterward.  GDMA_DRV_CAP_FLAGS1_PCI still
advertises GDMA_DRV_CAP_FLAG_1_HANDLE_RECONFIG_EQE to firmware, so leaving
sibling functions active across an FPGA reload risks surprise link-down/AER
errors or failure to re-enumerate the bridge and device hierarchy.

[ ... ]

> @@ -113,9 +189,11 @@ static void mana_serv_reset(struct pci_dev *pdev)
> =20
>  	ret =3D mana_gd_resume(pdev);
>  	if (ret =3D=3D -ETIMEDOUT || ret =3D=3D -EPROTO) {
> -		/* Perform PCI rescan on device if we failed on HWC */
> +		/* A rejected claim must still retire, or the teardown
> +		 * would wait for this cycle forever.
> +		 */
>  		dev_err(&pdev->dev, "MANA service: resume failed, rescanning\n");
> -		mana_serv_rescan(pdev);
> +		mana_serv_remove_function(pdev, gc, false);
>  		return;
>  	}

[Severity: Medium]
Does mana_serv_reset() stall device removal and shutdown for tens of seconds
when a device is ejected during a reset cycle?

mana_service_quiesce() sets MANA_SERV_DEAD and blocks in wait_event() while
holding device_lock(&pdev->dev) (and pci_rescan_remove_lock during hot-unpl=
ug),
but mana_serv_reset() sleeps uninterruptibly for 10 seconds in msleep() and
then unconditionally runs mana_gd_resume(pdev).  On an ejected device,
mana_gd_resume() -> mana_gd_setup() -> mana_hwc_create_channel() blocks in
mana_smc_poll_register() (20-40s) and mana_hwc_establish_channel() (up to
60s), stalling teardown and global PCI hotplug operations.

Waiting on serv_waitq with wait_event_timeout() (woken by
mana_service_quiesce()) and skipping mana_gd_resume() when MANA_SERV_DEAD is
set avoids both the 10 second sleep and the resume timeout stall.

[ ... ]

> +	if (mana_serv_claim_driverless_device(pdev)) {
> +		struct pci_bus *bus;
> +
> +		pci_lock_rescan_remove();
> +		if (!device_is_registered(&pdev->dev))
> +			goto out_unlock;
> +
> +		bus =3D pdev->bus;
> +		pci_stop_and_remove_bus_device(pdev);
> +
> +		if (bus && system_state =3D=3D SYSTEM_RUNNING)
> +			pci_rescan_bus(bus);
> +
> +out_unlock:
> +		pci_unlock_rescan_remove();
> +	}

[Severity: Medium]
Can checking system_state =3D=3D SYSTEM_RUNNING only after removing the dev=
ice
permanently vanish the PCI function?

When CONFIG_MICROSOFT_MANA=3Dy, probe-failure recovery here (and FPGA recon=
fig
in mana_serv_rescan()) can run while system_state is still SYSTEM_SCHEDULING
or SYSTEM_FREEING_INITMEM before kernel_init() sets SYSTEM_RUNNING, or duri=
ng
SYSTEM_SUSPEND.  In those states, pdev is unconditionally removed from the
bus and pci_rescan_bus(bus) is skipped.  Checking system_state < SYSTEM_HALT
(or gating removal itself on shutdown states) avoids losing the device.

[ ... ]

> +static void mana_service_tail_work(struct work_struct *work)
> +{
> +	struct gdma_context *gc =3D container_of(work, struct gdma_context,
> +					       serv_tail_work);
> +	struct pci_dev *pdev =3D to_pci_dev(gc->dev);
> +
> +	mana_serv_rescan(pdev, gc, gc->serv_tail_fpga);
> +	mana_service_put(gc);
> +	pci_dev_put(pdev);
> +	module_put(THIS_MODULE);
> +}

[Severity: Medium]
Can module_put(THIS_MODULE) at the end of mana_service_tail_work() (and
mana_serv_func()) race with rmmod mana and fault on unmapped module text?

CPU0 (kworker)                    CPU1 (rmmod mana)
mana_service_tail_work()
  ...
  module_put(THIS_MODULE)
  <preempted>
                                  delete_module()
                                    try_stop_module()
                                    mana_driver_exit()
                                    free_module()  /* unmaps .text */
  ret                             <-- use-after-free (unmapped text)

Neither mana_gd_remove() nor mana_driver_exit() flushes these system_percpu=
_wq
items.  Once module_put(THIS_MODULE) drops the refcount to zero, rmmod can
unmap mana.ko's text before the preempted kworker finishes returning from t=
he
callback.  Running these items on a module-owned workqueue destroyed in
mana_driver_exit() avoids self-dropping THIS_MODULE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228091231.1864=
08-1-fanwu01@zju.edu.cn?part=3D1
