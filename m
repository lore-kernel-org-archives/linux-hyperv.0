Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801646;
	b=ghWV2SCuy4DSWb77L+J4CB3CMLWAuxaTXVzY3/PXiGwvbXK/xPNS6hd1dmK7vQbaQ/AS
	 NVdb8Lndjn0cA4Vu33kOFCzOyixGHthQpaPqyNcR42KASan9inwGwbEW6XUXV5bK1UKGh
	 xTZYQRZ6mUsc5bqGQVL8b5QhQVML552YOWsIzJHf/eW8Qxj1GSlwA8qFi+HQnp02G62J0
	 8T4qJApnurk+IYY2/CdbaH+cUFUa12hfEiqVpX7mB/9so7EWu2CTUYdB/1vna1CawmSUZ
	 +H/IBeeUFAp/CFAHFaul5CkxrNW4i57N5G10Ef8Mb4dq2goJ98MxKtGXtp007tuVLow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801646;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B2S3DGVFlxhtW//ZlAr2QOzJclfDFoDqHLsGnzte7k4=;
	b=c0BBCp/4WWVvCeMW900uJ5tucY3t6lU1cNT9C+7Y1uzinCk+JFgRlqPOmM2crYOE3AiL
	 8hcLQxX3jZbsPOWkpLgmA1WvoeM5yYoWejYXXyPWndKeZpTmTNw6PyGoKUGJZE1LQKCQX
	 e5/RBt1itR1zUidsaIBgowPJbUaQp5D28UvZdW8cjC9K6cHIqSa5AILZEXKl9fDMtPcKc
	 wVeDl3T6/bVMEmz5lCkCKJIU6Gn0En57xvNGOkv4e7Kc8Cdapfoc71pZ7wEZdrvz+Z74K
	 7USACGWNzAxHunm+qojieAmKJDXimdZGEfm8rpSPV6jrrun/ozXPQHrag/GWMmmqlVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXAGYYzV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E5F606A31F
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 11:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXAGYYzV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 929D21F000C4;
	Fri,  1 Jan 2027 11:07:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798801645;
	bh=B2S3DGVFlxhtW//ZlAr2QOzJclfDFoDqHLsGnzte7k4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kXAGYYzVQtg7S47eXyg5zGXOIrHixeHD1ih1iK2+4n1ukBKtXUBNv27Ok1lW6ScNr
	 ioMZtEvFaw2kKAsLCXltuEndQ4ZnUSORYOvcoXbkmbNh0IAUIBoNynm1IP6Bn4/Dn7
	 mh+fGMy6ST5Ry7H2NbbL/TVcsZ1aKznL2KTBCTQYsC6q/gT2MEfBS94goCFZ7e/O8Y
	 SPTkAAggjvNCdvTSWGuBruS43YV18GmyFWOt60cSjcnY+xSQC8wC/+8XedyJj4pJq/
	 rZ8v2pTnCQ/2AaCmOssTfIh7zwUDHLYgkuOj1IEBDgk7HSQezbjVZFsQlTZJ9FRSF/
	 4Im1YSicIhYGA==
Message-ID: <sashiko-outbox-294674@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] Drivers: hv: hv_balloon: only free ballooned
 pages on unballoon
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Madani" <tristmd@gmail.com>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20270101102355.1971008-3-tristmd@gmail.com>
References: <20270101102355.1971008-1-tristmd@gmail.com>
 <20270101102355.1971008-3-tristmd@gmail.com>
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
Date: Fri, 01 Jan 2027 11:07:25 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] hv_balloon: premature tag in alloc_balloon_pages() races with
  balloon_down()
- [Medium] hv_balloon: balloon_down() confirms failed multi-packet
  unballoon requests
- [Medium] hv_balloon: free_balloon_pages() races with memory hot-remove
  on vmemmap
- [Medium] hv_balloon: per-page ha_lock in free_balloon_pages() stalls
  on hotplug lock
--

commit f15337dbb112a75df4c12dfe69375fc60c5ab4a0
Author: Tristan Madani <tristan@talencesecurity.com>

Drivers: hv: hv_balloon: only free ballooned pages on unballoon

This commit tags ballooned pages with HV_BALLOON_PAGE_TAG in page->private
under dm->ha_lock, validates incoming unballoon PFNs with
pfn_to_online_page() and that tag, and aborts an unballoon request on the
first non-ballooned page.

> diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
> index 0ae00e784bab6..3edc5a697fb51 100644
> --- a/drivers/hv/hv_balloon.c
> +++ b/drivers/hv/hv_balloon.c
[ ... ]
> @@ -1181,22 +1192,55 @@ static void post_status(struct hv_dynmem_device *=
dm)
[ ... ]
> +		pg =3D pfn_to_online_page(pfn);
> +		if (!pg)
> +			goto not_ballooned;
> +
> +		spin_lock_irqsave(&dm->ha_lock, flags);
> +		ballooned =3D PageOffline(pg) &&
> +			    page_private(pg) =3D=3D HV_BALLOON_PAGE_TAG;

[Severity: Medium]
Can PageOffline(pg) fault on an unmapped vmemmap if a hot-removable memory
block is offlined and removed concurrently?

free_balloon_pages() calls pfn_to_online_page() and dereferences pg without
holding mem_hotplug_lock or rcu_read_lock().  balloon_down() runs in the
VMBus channel tasklet, so it cannot call get_online_mems().

CPU0 (tasklet)                    CPU1 (hot-remove)
free_balloon_pages()
  pg =3D pfn_to_online_page(pfn)
                                  offline_pages()
                                    mem_hotplug_begin()
                                    offline_mem_sections()
                                    mem_hotplug_done()
                                  try_remove_memory()
                                    mem_hotplug_begin()
                                    section_deactivate()
                                      depopulate_section_memmap()
  spin_lock_irqsave(&dm->ha_lock)
  PageOffline(pg)  <-- fault on unmapped vmemmap

When try_remove_memory() calls mem_hotplug_begin() right after
offline_pages() releases mem_hotplug_lock, rcu_sync_enter() sees GP_EXIT and
skips synchronize_rcu(), so depopulate_section_memmap() can unmap the
vmemmap while CPU0 still has IRQs enabled before taking dm->ha_lock.

In addition, pfn_section_valid_acquire() inside pfn_to_online_page()
dereferences ms->usage without rcu_read_lock(), which can race with
kfree_rcu(ms->usage, rcu) in section_deactivate() in preemptible contexts
such as balloon_up() or CONFIG_PREEMPT_RT tasklets.

> +		if (ballooned) {
> +			set_page_private(pg, 0);
> +			__ClearPageOffline(pg);
> +			dm->num_pages_ballooned--;
> +		}
> +		spin_unlock_irqrestore(&dm->ha_lock, flags);

[Severity: Medium]
Can taking dm->ha_lock with IRQs disabled on every 4 KiB page stall the
VMBus channel tasklet when memory hotplug is active?

dm->ha_lock is held with IRQs disabled across multi-millisecond hotplug
loops, such as handle_pg_range() calling hv_bring_pgs_online() over up to a
128 MiB chunk and hv_memory_notifier() scanning a full memory block on
MEM_OFFLINE.  Coupling ballooning and unballooning onto dm->ha_lock causes
the VMBus tasklet to spin with local IRQs disabled behind those loops,
stalling hard IRQs and softirqs on that CPU.

Unballooning also executes an out-of-line pfn_to_online_page() and an
IRQ-save spinlock cycle per 4 KiB page (262,144 cycles per GiB) instead of
batching per range like alloc_balloon_pages().

[ ... ]

> @@ -1234,11 +1278,17 @@ static unsigned int alloc_balloon_pages(struct hv=
_dynmem_device *dm,
>  		if (alloc_unit !=3D 1)
>  			split_page(pg, get_order(alloc_unit << PAGE_SHIFT));
> =20
> -		/* mark all pages offline */
> +		/* mark all pages offline and ballooned */
> +		spin_lock_irqsave(&dm->ha_lock, flags);
>  		for (j =3D 0; j < alloc_unit; j++) {
>  			__SetPageOffline(pg + j);
> -			adjust_managed_page_count(pg + j, -1);
> +			set_page_private(pg + j, HV_BALLOON_PAGE_TAG);
>  		}
> +		dm->num_pages_ballooned +=3D alloc_unit;
> +		spin_unlock_irqrestore(&dm->ha_lock, flags);
> +
> +		for (j =3D 0; j < alloc_unit; j++)
> +			adjust_managed_page_count(pg + j, -1);

[Severity: Medium]
Does tagging the pages and dropping dm->ha_lock before
adjust_managed_page_count() and vmbus_sendpacket() race with a concurrent
balloon_down()?

balloon_onchannelcallback() schedules balloon_up() on a workqueue while
running balloon_down() inline in the VMBus channel tasklet with no
serialization between them.  A concurrent DM_UNBALLOON_REQUEST naming an
in-flight PFN will match the tag and free the page while balloon_up() still
holds it in bl_resp:

CPU0 (kworker)                    CPU1 (tasklet)
balloon_up()
  alloc_balloon_pages()
    lock(&dm->ha_lock)
    __SetPageOffline(pg + j)
    set_page_private(..., TAG)
    unlock(&dm->ha_lock)
                                  balloon_down()
                                    free_balloon_pages()
                                      clears tag & PageOffline
                                      __free_page(pg + j)
                                      adjust_managed_page_count(+1)
    adjust_managed_page_count(-1) <-- on already-freed page
  vmbus_sendpacket(bl_resp)       <-- reports freed PFN as ballooned

If vmbus_sendpacket() succeeds, balloon_up() reports an already-freed guest
page to the host as ballooned.  If vmbus_sendpacket() fails and balloon_up()
rolls back via free_balloon_pages() (ignoring its return value), stopping at
the page freed by balloon_down() aborts the rest of that range and leaks up
to 511 remaining pages per 2 MiB chunk still marked PageOffline.

[ ... ]

> @@ -1369,7 +1419,14 @@ static void balloon_down(struct hv_dynmem_device *=
dm,
>  	dm->state =3D DM_BALLOON_DOWN;
> =20
>  	for (i =3D 0; i < range_count; i++) {
> -		free_balloon_pages(dm, &range_array[i]);
> +		/*
> +		 * There is no way to report a failure to the host. Give up
> +		 * on the request without confirming it.
> +		 */
> +		if (!free_balloon_pages(dm, &range_array[i])) {
> +			dm->state =3D DM_INITIALIZED;
> +			return;
> +		}
>  		complete(&dm_device.config_event);
>  	}

[Severity: Medium]
Can balloon_down() still confirm a failed multi-packet unballoon request?

When an unballoon transaction spans multiple packets (req->more_pages =3D=
=3D 1),
returning early here does not record that the transaction failed.  Because
the host does not wait for a response between packets, the final packet
(req->more_pages =3D=3D 0) still enters balloon_down(), and if its ranges a=
re
valid it sends DM_UNBALLOON_RESPONSE despite the earlier packet being
aborted partway through, leaving any remaining valid ballooned pages from
that packet stuck as PageOffline.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101102355.1971=
008-1-tristmd@gmail.com?part=3D2
