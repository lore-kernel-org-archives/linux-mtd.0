Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6632560A2608
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 11:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ouxeBUgD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=25CZjCEwbyh8Y28na3uRKiKTRuzIGioOvc9Q96uVvAc=; b=ouxeBUgDPxBET1SLazX523v1LR
	+r00TAe95NdPZl2dvMVL1jwJAJBrQtDJY+qHoA8sODgTN1xoIuCuSTYrS3ejYV8VE7J5dYct/EYhz
	n/2e1Fy6j+Johva4/hsUoBydeKqKjVXCT7z9p6H9R4/R7RaqXoZC0jwnzPaykyGQ/gHJqgYmWpJPB
	2g5dWeXGC4X6oLtm44wX7gfQqKE3LXb5tUCOHl1jLHeSZ4+33403GVm55NKq+OctP8M13M+Iidgup
	X1VEIN5DFjG0oFH/o7ZxTO3/M+wL5Ifq8imkwvRTafqOrucFVDhc+ASQCfkLUJ+odUqQQfOqqRqFK
	6qltDu4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyel-00000000XXm-0ZA9;
	Fri, 11 Dec 2026 11:19:19 +0000
Received: from elvis.franken.de ([193.175.24.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyei-00000000XWf-05AW
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 11:19:17 +0000
Received: by elvis.franken.de (Postfix, from userid 10)
	id AFF8410042C; Fri, 11 Dec 2026 12:19:05 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 232D9C111B; Fri, 11 Dec 2026 12:17:34 +0100 (CET)
Date: Fri, 11 Dec 2026 12:17:34 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Orgad Shaneh <orgads@gmail.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	miquel.raynal@bootlin.com, linux-mtd@lists.infradead.org
Subject: Re: [PATCH v6 2/2] MIPS: Octeon: flash: use the simple map accessors
 without a shared eMMC
Message-ID: <axvbzuLKIEPQNqj4@alpha.franken.de>
References: <20261207192112.1839696-1-orgads@gmail.com>
 <20261207192112.1839696-2-orgads@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207192112.1839696-2-orgads@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_031916_215367_4F9CA256 
X-CRM114-Status: GOOD (  22.54  )
X-Spam-Score: -2.6 (--)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 07:21:12PM +0000, Orgad Shaneh wrote:
> CAVIUM_OCTEON_SOC selects MTD_COMPLEX_MAPPINGS, and since
> commit 8c1e6b14e27d ("MIPS: OCTEON: Protect accesses to bootbus flash
> with octeon_bootbus_sem.") the flash map accessors take the semaphore
> around every access; that commit gives no reason beyond "Without this,
> we get bus errors." The semaphore's only other user is the eMMC host
> of the older parts ("cavium,octeon-6130-mmc" in
> drivers/mmc/host/cavium-octeon.c), which shares the boot bus; the CIU3
> parts serialize their eMMC with a lock of their own.
> 
> On boards without that host the semaphore guards nothing, but the
> custom accessors make the map non-simple, so MTD will not let jffs2
> point at it and its mount copies every used eraseblock. Use
> simple_map_init() there. The test is for the node, not the driver, so
> a disabled mmc node keeps the semaphore.
> 
> simple_map_init() BUG()s on an unsupported bank width; the old code
> warned and then hit the BUG() in the inline map accessors on the first
> probe command. Check the width before mapping anything and fail the
> probe instead.
> 
> On an Octeon CN6635 board (no eMMC) with a 100 MB jffs2 partition on
> an 8-bit NOR the mount drops from 15-30 s to under 1 s together with
> point() support in cfi_cmdset_0002.
> 
> A little-endian kernel keeps the semaphore accessors: the boot bus
> there needs the address swizzle of the I/O accessors, and a pointed
> address would be read with plain loads.
> 
> With the simple accessors the map also sets map->cached to its
> mapping, uncached XKPHYS, which plain loads may read: cfi_cmdset_0002
> points only through map->cached. mtd_read() then copies with memcpy()
> instead of the generic memcpy_fromio() loop; jffs2 already reads the
> flash with plain loads through point().
> 
> Signed-off-by: Orgad Shaneh <orgads@gmail.com>
> ---
> v6: set map->cached, which cfi_cmdset_0002 requires for point()
>     with this mtd fix (sashiko):
>     https://lore.kernel.org/all/20261207192032.1839464-1-orgads@gmail.com/
>     Works on mtd/next with or without that fix.
> v5: keep the old accessors on little-endian kernels (sashiko);
>     quote the reason 8c1e6b14e27d gives, and drop a duplicated
>     bank width comment.
> v4: rebased onto v7.4-rc1; the Assisted-by tag is dropped (an LLM
>     helped write this series).
>     On top of the new 3/4: simple_map_init() gets the per-device
>     map, and the bank width check runs before the allocation.
> v3: Assisted-by in the documented form.
> v2: check the bank width before ioremap() and drop the added
>     iounmap() calls: flash_map was one static instance, so they could
>     unmap a mapping that an earlier probe registered (sashiko).
> 
> 
>  arch/mips/cavium-octeon/flash_setup.c | 44 ++++++++++++++++++++++++---
>  1 file changed, 39 insertions(+), 5 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
