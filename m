Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743908;
	b=Wz2603yJAPFkZcnzCi0LvIrITXTabkcSLS0OubbmJcdRI3bRu7ulvjusY4IKzMzVxxrx
	 mzKr+nkQbvCiff6r3HyedZEBmAOM5TGmsrnxjNAqVNrrWWZXqm8yfoWgNUakf+KTmVDJ3
	 wHflKg5knlw4ghTbB9nN0pajtkQhS3EjfUBFkuw+v906U7JfV/b8njlO8SiesVIWRthdQ
	 kAqgAkFf9ZzuCmu1hqCrRn6m34MzsCXnDdtcC3Klvw4Vrsh2vRcvHiNzSkSNksjHRX4Qn
	 g/yMNuYgb6OUvQqPO10TEsXLGFcDPa+Nn5LCfHB/UXjm1KMijfNFuqtvPJAL1oowFNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743908;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tvn7+LmohruTXrcbNPFqyytFTs+f+aFxB/Ibsh2ru+M=;
	b=WpTl3r+wN9TyHh6BsHelbU1MgsFxFBLpFZlcFcbYIeNGIkzJbIPRw98iymbXanuwBxZW
	 gAhR92RGd0PQpd+ZeHXuB1Xz7Eoj7GmhP+wlTeXTZ32C78j2bGcOhC/l8yxgBpejrbgt4
	 LELHWUw2JMC4iOne+xTHSnYupm9odUswd7lDKfTCf43WNTPvoHJakWD96MNzJmxp4qWaG
	 LboCcX0cUh+a+mCpwEak8URTW0CJA82Ql0jSjrf5YNm+DqCs7qs4gYKd9Q9uwfbipjhGK
	 H0ETQBN0vGZhPnSaW0fZWjUqkLNbTUkfuFkosKlJpdp3LGdSdh8C6izapL90ZH68wLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQsh1IDI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E851606A31F
	for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 19:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQsh1IDI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8793F1F000CA;
	Thu, 31 Dec 2026 19:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743907;
	bh=tvn7+LmohruTXrcbNPFqyytFTs+f+aFxB/Ibsh2ru+M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WQsh1IDI+m5j1BniRe8IIGttYXzhjKQyyy2v0uGjXaN45AZFyMscDMFiDw7hzat8v
	 UXM3C/pV32cesDtt2gTTgRuKI2jVRFhpERDa39KwSngS3HjOPyRRpOW6Fh5Ni1+Cds
	 hDlFjkYjNV6yd2KpEmcXAS7kml3l7yi/OeDfOoNtQ0q8rnnFCMqh4vgkDLYy5tm2d4
	 T5CddvkoEyEBOL/yOSpQo7TqScZMqqvUASGPQaiKLHkNPuUZ/Y4xYrU+R8O0r33rZy
	 AM6W5mmKhIFnbgRC04oFDxqwiR5VgY/3poiYbUV+PFhfqL3dCqz+rDIiSnjLrIyCFX
	 JVSOubz8xTW+A==
Message-ID: <sashiko-outbox-294167@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Drivers: hv: hv_balloon: add validation for unballoon
 requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Madani" <tristmd@gmail.com>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261231184334.4043747-1-tristmd@gmail.com>
References: <20261231184334.4043747-1-tristmd@gmail.com>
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
Date: Thu, 31 Dec 2026 19:05:07 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] hv_balloon: free_balloon_pages() pfn_valid/PageOffline checks
  miss ownership
- [Medium] hv_balloon: lockless PageOffline() TOCTOU race in
  free_balloon_pages()
- [Medium] hv_balloon: missing mem_hotplug_lock after pfn_valid() in
  free_balloon_pages()
- [Medium] hv_balloon: unbounded continue loop in free_balloon_pages()
  stalls tasklet
- [Medium] hv_balloon: balloon_down() zeroes range_count and still sends
  host response
- [Medium] hv_balloon: balloon_down() checks sizeof(recv_buffer) instead
  of recvlen
- [Low] hv_balloon: 32-bit PFN truncation bypasses free_balloon_pages()
  check
- [Low] hv_balloon: unratelimited pr_warn() and signed range_count in
  balloon_down()
--

commit 4e5d09cf2a8c222d8a15579c5a1f8264cbf10414
Author: Tristan Madani <tristan@talencesecurity.com>

Drivers: hv: hv_balloon: add validation for unballoon requests

This commit adds PFN and PageOffline() checks in free_balloon_pages()
and bounds range_count against recv_buffer in balloon_down().

> diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
> index 39c1b793a8934..45aee7a9ad29a 100644
> --- a/drivers/hv/hv_balloon.c
> +++ b/drivers/hv/hv_balloon.c
> @@ -1190,7 +1190,17 @@ static void free_balloon_pages(struct hv_dynmem_de=
vice *dm,
>  	int i;
> =20
>  	for (i =3D 0; i < num_pages; i++) {
> +		if (!pfn_valid(i + start_frame)) {
> +			pr_warn_once("Unballoon request contains invalid PFN: %llu\n",
> +				     (unsigned long long)(i + start_frame));
> +			continue;
> +		}
>  		pg =3D pfn_to_page(i + start_frame);

[Severity: Low]
Can (i + start_frame) silently truncate on 32-bit x86 builds?

start_frame is a 40-bit __u64 and pfn_valid() / pfn_to_page() take
unsigned long.  On CONFIG_X86_32, bits 32..40 are dropped before
pfn_valid() runs, so an out-of-range PFN such as (1ULL << 32) | valid_pfn
aliases a lower 32-bit PFN and frees it if PageOffline is set.

Rejecting (i + start_frame) > ULONG_MAX before narrowing to unsigned long
avoids this.

[Severity: Medium]
What prevents a concurrent memory hot-remove or ZONE_DEVICE
memunmap_pages() from unmapping vmemmap between pfn_valid() and
PageOffline(pg)?

pfn_valid() drops rcu_read_lock_sched() before returning, and
section_deactivate() calls depopulate_section_memmap() without waiting
for an RCU grace period:

CPU0 (hot-remove)                 CPU1 (VMBus tasklet / softirq)
                                  balloon_down() -> free_balloon_pages()
                                    pfn_valid(pfn)  /* returns true */
section_deactivate()
  depopulate_section_memmap()
                                    pg =3D pfn_to_page(pfn)
                                    PageOffline(pg)  <-- vmemmap fault

Dereferencing pg after pfn_valid() requires holding mem_hotplug_lock via
get_online_mems(), which balloon_down() cannot acquire directly because
it runs in non-sleepable VMBus tasklet (softirq) context.

> +		if (!PageOffline(pg)) {
> +			pr_warn_once("Unballoon request for non-ballooned PFN: %llu\n",
> +				     (unsigned long long)(i + start_frame));
> +			continue;
> +		}
>  		__ClearPageOffline(pg);
>  		__free_page(pg);
>  		dm->num_pages_ballooned--;

[Severity: Medium]
Are pfn_valid() and PageOffline(pg) enough to prove a page was inflated
by hv_balloon?

pfn_valid() returns true for offline hotplugged sections, where
memmap_init_range() initializes pages with refcount 1 and PageOffline
set.  Even in online sections, hv_page_online_one() marks unbacked
hot-add PFNs with __SetPageOffline() and leaves them with refcount 1.

A DM_UNBALLOON_REQUEST naming one of those PFNs passes both checks,
releases unbacked or offline memory into the buddy allocator, underflows
dm->num_pages_ballooned and NR_BALLOON_PAGES, and falsely inflates zone
managed_pages.  Validating unballoon PFNs needs pfn_to_online_page() and
explicit tracking of pages inflated by alloc_balloon_pages().

[Severity: Medium]
Is this check-then-clear on PageOffline(pg) safe against concurrent
hv_page_online_one() or balloon_up()?

PageOffline(pg) and __ClearPageOffline(pg) are non-atomic plain loads and
stores.  free_balloon_pages() holds no lock in balloon_down() softirq
context, while hv_page_online_one() tests PageOffline(pg) and calls
generic_online_page() under dm_device.ha_lock:

CPU0 (hot-add online)             CPU1 (VMBus tasklet / softirq)
hv_page_online_one()
  /* holds dm_device.ha_lock */
  PageOffline(pg)  /* true */
                                  balloon_down() -> free_balloon_pages()
                                    PageOffline(pg)  /* true */
                                    __ClearPageOffline(pg)
                                    __free_page(pg)
  generic_online_page(pg, 0)  <-- double free

A similar race happens against balloon_up() running on system_wq when
alloc_balloon_pages() sets PageOffline or balloon_up() rolls back on
vmbus_sendpacket() failure, risking double free, VM_BUG_ON_PAGE(), and
corrupted dm->num_pages_ballooned accounting.

[Severity: Medium]
Could continuing on every invalid or non-offline PFN stall the CPU in
softirq context?

balloon_onchannelcallback() invokes balloon_down() directly inside the
non-preemptible VMBus tasklet.  With up to 510 ranges and a 24-bit
finfo.page_cnt (up to 16,777,215 pages per range), a single malformed
4 KiB packet can force ~8.56 billion loop iterations even when
dm->num_pages_ballooned is zero, triggering soft lockups and RCU stalls.

Breaking out of a malformed range or bounding total iterations against
dm->num_pages_ballooned would prevent an unbounded loop in softirq.

> @@ -1344,10 +1354,21 @@ static void balloon_down(struct hv_dynmem_device =
*dm,
>  {
>  	union dm_mem_page_range *range_array =3D req->range_array;
>  	int range_count =3D req->range_count;
> +	int max_ranges;
>  	struct dm_unballoon_response resp;
>  	int i;
>  	unsigned int prev_pages_ballooned =3D dm->num_pages_ballooned;
> =20
> +	max_ranges =3D (sizeof(recv_buffer) -
> +		      sizeof(struct dm_unballoon_request)) /
> +		     sizeof(union dm_mem_page_range);

[Severity: Medium]
Should max_ranges be derived from the received packet length recvlen
rather than the fixed 4096-byte sizeof(recv_buffer)?

balloon_onchannelcallback() only checks recvlen > 0 and does not pass
recvlen into balloon_down().  A truncated packet therefore passes the
range_count check: a packet truncated mid-descriptor feeds a partially
zero-padded range_array entry to free_balloon_pages(), and a packet
shorter than sizeof(struct dm_unballoon_request) reads zeroed fields and
sends a spurious DM_UNBALLOON_RESPONSE.

Validating recvlen >=3D sizeof(struct dm_unballoon_request) and computing
max_ranges from recvlen closes this gap.

> +
> +	if (range_count < 0 || range_count > max_ranges) {
> +		pr_warn("Invalid unballoon range_count: %d (max %d)\n",
> +			range_count, max_ranges);
> +		range_count =3D 0;
> +	}
> +
>  	for (i =3D 0; i < range_count; i++) {
>  		free_balloon_pages(dm, &range_array[i]);
>  		complete(&dm_device.config_event);

[Severity: Medium]
Does setting range_count =3D 0 match the commit message, and should this
still send DM_UNBALLOON_RESPONSE?

The commit message says to cap range_count at the receive buffer limit,
but this discards all ranges instead.  Because it does not return early,
when req->more_pages =3D=3D 0 it still sends DM_UNBALLOON_RESPONSE and sets
dm->state =3D DM_INITIALIZED, telling the host the unballoon completed
even though zero pages were freed.

[Severity: Low]
Should range_count be unsigned and this warning ratelimited?

req->range_count is __u32, so narrowing it to int and logging with %d
prints values >=3D 0x80000000U as negative numbers; using u32 and %u also
drops the redundant range_count < 0 check.  Calling unratelimited
pr_warn() from the VMBus tasklet (unlike pr_warn_ratelimited() in
balloon_onchannelcallback()) also lets repeated malformed packets flood
dmesg and stall slow serial consoles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231184334.4043=
747-1-tristmd@gmail.com?part=3D1
