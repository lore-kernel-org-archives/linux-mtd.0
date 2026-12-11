Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD282606A325
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 11:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zkoXR7wx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=igqYMbzVLONQQjF2QHRQZqE39xYoQBr1R+vs6crg1OI=; b=zkoXR7wxd7gJm6rotTrTrD++BN
	uLsCU4wcsqs7BY3HizIJPkf5yVVoqPsIRuUCryr5HzPNHi3Cpo3mHydG4MxyO0JscF7uIQdFXY8o4
	56nHKLvDcnUVrQ08HAoNX9LZk0FVBVx+7olEDhCKEn5Z0mfGHhU+QFLRoUF0THpBKrIZl8wEeUh7P
	P1LKHOZrqgpCyHX/FXLqKIe+WjjbfTzU+Tp6UI3uIburesxwqYlFdbqukhz3gqswy7yleHveTV9hb
	V11+iQ8EdvPKmXBC0/wSzyOZMGx/0UnMi9saBQ6h3VQq5qbX+GXiRP0WG/AKBWBqnclihCyoyBME3
	bBrxlcTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyei-00000000XWo-0ENh;
	Fri, 11 Dec 2026 11:19:16 +0000
Received: from elvis.franken.de ([193.175.24.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyee-00000000XV6-0FmI
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 11:19:15 +0000
Received: by elvis.franken.de (Postfix, from userid 10)
	id E0AF310045A; Fri, 11 Dec 2026 12:19:05 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id F032BC0F31; Fri, 11 Dec 2026 12:17:07 +0100 (CET)
Date: Fri, 11 Dec 2026 12:17:07 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Orgad Shaneh <orgads@gmail.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	miquel.raynal@bootlin.com, linux-mtd@lists.infradead.org
Subject: Re: [PATCH v6 1/2] MIPS: Octeon: flash: allocate the map per device
Message-ID: <axvbs4gEkbieu69r@alpha.franken.de>
References: <20261207192112.1839696-1-orgads@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207192112.1839696-1-orgads@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_031912_257729_FD3D26CF 
X-CRM114-Status: GOOD (  17.01  )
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

On Mon, Dec 07, 2026 at 07:21:11PM +0000, Orgad Shaneh wrote:
> octeon_flash_probe() fills in one static map_info for every "cfi-flash"
> node it binds to, so a second chip select overwrites the phys, virt,
> size and bank width of the first while that MTD device still uses the
> map. A probe whose do_map_probe() finds no chip also keeps its
> ioremap() mapping and still returns success.
> 
> Allocate the map with devm_kzalloc(), map it with devm_ioremap() and
> fail the probe when no chip is found or the partitions cannot be
> registered, so the mapping goes away with the device. mymtd was never
> read; drop it.
> 
> The driver has no remove(), and the mapping is now device-managed: a
> sysfs unbind would unmap the flash while its MTD device stays
> registered. Set suppress_bind_attrs to rule that out.
> 
> Fixes: 7f481716bc90 ("MIPS: OCTEON: Use device tree to probe for flash chips.")
> Signed-off-by: Orgad Shaneh <orgads@gmail.com>
> ---
> v6: no change. Sent on its own for mips-next: Miquel took v5 1/4
>     and 2/4 into mtd/next (916a23c3ce2d, 4e5457fcbc14).
>     v5: https://lore.kernel.org/all/20261126085906.814373-1-orgads@gmail.com/
> v5: add the Fixes tag (sashiko); join the split pr_notice() string.
> v4: new. sashiko flagged the shared static flash_map against v2 and
>     v3 of the next patch; v3 left it as it is in mainline, this fixes
>     it first.
> 
> 
>  arch/mips/cavium-octeon/flash_setup.c | 51 ++++++++++++++++-----------
>  1 file changed, 31 insertions(+), 20 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
