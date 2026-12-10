Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2CE606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 08:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QaSoL4hA;
	dkim=fail reason="signature verification failed" header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=MFAL8YuB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=aO+7Y5zl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:References:
	In-Reply-To:Message-ID:Subject:Cc:To:From:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=m/Y1aW6T1PdJzyJ9YR5VBoR1DuL53zR/26jyqjUGt+c=; b=QaSoL4hAnhrRoULoocJfm6xGX/
	wrjPwR2m/EyIGN3EC7wkKnjEob4Wk1zu0xgnCBBcDssxS0F7QzAlv/0/CLftwnkOc6p+6Buhp/xJX
	ZzwB3WxHU0RKJsGoheZJ/Oii3F3w2F5WcF7vCi0pbcVYHOHBBqb1PvFmjVJ/SL+Q/dlx3ONc2RZET
	9AnAcR1IQkcPmYywcSP12ddTaqD38AP2KRx98JMyp2vqji9GT+W+yzf9QhpuEwq0HI8uigtKwSO8l
	/lGkBrn6+B4O3c/W4LusJLdjF4W38XHDCuXbBSWu3ib8oi63Z5/A4fFzBBFys5b4j3Po7VyVsrXjS
	yksuZhRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZyj-0000000EFmq-2DHs;
	Thu, 10 Dec 2026 08:58:17 +0000
Received: from calculus.sigma-star.at ([188.245.196.96])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZyg-0000000EFk5-2JxP
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 08:58:17 +0000
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796893049; bh=CCf5rWGKawZ5aGfneK2mxYy
	UVzFWFq3Z6XPDu6VQAbA=; b=MFAL8YuB6sVk9ttgGfV0ERgVlaS+GrsF03d+8ojKUObOOG1i6u
	qsu3gfEZorJrwVad32zcH5yxkFEjcUVb2fDA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796893049; bh=CCf5rWGKawZ5aGfneK2mxYy
	UVzFWFq3Z6XPDu6VQAbA=; b=aO+7Y5zlEYWzMhVDpfkalp6KN9YqlX+ghkKcq3SfjkocUzAXpm
	hyz0e5C4piJnD3CtIysuKROtJl4c+TdXAHCL9Uiof3u5HaSmhPJOXPwBJskpNEaW3YeDncntIUL
	fnYajpdnAbkRLc9c4sQBYMSJ06cPqFSc9r7KqOMY/8lxa30e9Tu3JIdnWWE0z608MVD8LSCE8bv
	IelOKkOqPyUUNWv5FSNB0PcoybO7AoV2IqBzgTWPRcWYLaZslFULZ+nCAbVyYB8pU/4WiS3pE/5
	ZUTaXU7z2O2adPX3a+kTge4oNV+tHM4sv1RQipmBQ2fsSSuCny2totFjL/Iiey4aoPw==;
From: "Richard Weinberger" <richard@nod.at>
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 <linux-mtd@lists.infradead.org>
Cc: <fuse-devel@lists.linux.dev>, <netdev@vger.kernel.org>,
 <horms@kernel.org>, <pabeni@redhat.com>, <kuba@kernel.org>,
 <edumazet@google.com>, <davem@davemloft.net>, <miklos@szeredi.hu>,
 <vigneshr@ti.com>, <miquel.raynal@bootlin.com>,
 <david.oberhollenzer@sigma-star.at>, <upstream+linux@sigma-star.at>,
 "Amir Goldstein" <amir73il@gmail.com>
Subject: AW: [PATCH 0/10] MUSE: Userspace backed MTD v4
Message-ID: <mxhbq6aq.a580e384-4aeb-4f0e-a6ad-0a37bcbe3673@nod.at>
In-Reply-To: <20261130082634.2750846-1-rw@kernel.org>
References: <20261130082634.2750846-1-rw@kernel.org>
Date: Thu, 10 Dec 2026 08:57:29 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_005814_747347_9F10F070 
X-CRM114-Status: GOOD (  22.24  )
X-Spam-Score: -2.1 (--)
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Miklos, Amir,

do you want me to send a v5 with Sashiko's findings folded in
or shall I want for further review comments?

Thanks,
//richard

Am Mon, Nov 30, 2026, 09:26 schrieb Richard Weinberger (sigma star gmbh) <rw@kernel.org>:

> From: Richard Weinberger <richard@nod.at>
> 
> After a long hiatus I finally found some time to work on MUSE again.
> 
> Rationale:
> ----------
> 
> A common task when working with flash devices is emulating them, to run
> tests or to inspect dumps from real hardware. The MTD subsystem has plenty
> of emulators for that: mtdram, block2mtd, nandsim.
> 
> Each of them implements an ad-hoc MTD and has various drawbacks.
> Over the last years some developers tried to extend them, but these attempts
> were often rejected because they just added more ad-hoc features instead of
> addressing the overall problems.
> 
> MUSE is a novel approach to address the need for advanced MTD emulators.
> Advanced means in this context: supporting different (vendor specific) image
> formats, different ways of fault injection (fuzzing), and recording and
> replaying IO to emulate power cuts.
> 
> The core goal of MUSE is to have the complexity on the userspace side and
> only a small MTD driver in kernelspace.
> While playing with different approaches I realized that FUSE offers everything
> we need. So MUSE is a little like CUSE, except that it does not implement a
> bare character device but an MTD.
> 
> Users of MUSE:
> --------------
> 
> mtdsim[0] is a MUSE based MTD simulator written in Rust I'm currently working
> on. So far it can simulate NOR, RAM and NAND style flashes. It can operate in
> memory and read/write nanddump style images. It also supports injecting
> bit-flips, and recording and replaying IO for deterministic power-cut testing
> of the users on top of the MTD.
> 
> [0]: https://git.infradead.org/users/rw/mtdsim.git
> 
> Changelog:
> ----------
> 
> Changes since v3:
> - Moved MUSE driver to drivers/mtd/
> - Moved transport related FUSE header defines to include/net/fuse.h,
>   including CUSE specific adoptions.
> - Many minor bug fixes
> - Support for in- and out-band within the same MTD operation
> - Code rebased to 7.4-rc4
> 
> Changes since v2 (RFC):
> - OOB support
> - MUSE_READ/WRITE opcodes are no longer a min IO MTD unit
> - MTD partitions support via mtdparts string
> - More code cleanup
> - Code rebased to 5.11-rc4
> 
> Changes since v1 (RFC):
> - Rewrote IO path, fuse_direct_io() is no longer used.
>   Instead of cheating fuse_direct_io() use custom ops to implement
>   reading and writing. That way MUSE no longer needs a dummy file object
>   nor a fuse file object.
>   In MTD all IO is synchronous and operations on kernel buffers, this
>   makes IO processing simple for MUSE.
> - Support for bad blocks.
> - No more (ab)use of FUSE ops such as FUSE_FSYNC.
> - Major code cleanup.
> 
> This series can also be found at:
> git://git.kernel.org/pub/scm/linux/kernel/git/rw/misc.git muse_v4
> 
> Richard Weinberger (10):
>   fuse: Share cuse_parse_one() as fuse_kv_parse_one()
>   fuse: Add a public header for users outside of fs/fuse/
>   fuse: Add an interface for userspace backed devices
>   fuse: Convert CUSE to the interface for userspace backed devices
>   fuse: Allow three output arguments per request
>   fuse: Add MUSE specific defines to FUSE interface
>   mtd: Add MTD_MUSE flag
>   mtd: Allow passing a custom mtdparts string to the cmdline parser
>   mtd: Implement MUSE - MTD in userspace
>   MAINTAINERS: Add entry for MUSE
> 
>  Documentation/ABI/testing/sysfs-class-mtd |   8 +
>  MAINTAINERS                               |   8 +
>  drivers/mtd/Kconfig                       |  15 +
>  drivers/mtd/Makefile                      |   1 +
>  drivers/mtd/muse.c                        | 995 ++++++++++++++++++++++
>  drivers/mtd/parsers/cmdlinepart.c         |  99 ++-
>  fs/fuse/Kconfig                           |   4 +
>  fs/fuse/Makefile                          |   1 +
>  fs/fuse/args.h                            |  44 +-
>  fs/fuse/cuse.c                            | 114 +--
>  fs/fuse/dev.h                             |  12 +-
>  fs/fuse/fuse_dev_i.h                      |   3 +-
>  fs/fuse/fuse_i.h                          |   8 +-
>  fs/fuse/helper.c                          | 242 ++++++
>  include/linux/mtd/partitions.h            |   2 +
>  include/net/fuse.h                        |  98 +++
>  include/uapi/linux/fuse.h                 | 249 +++++-
>  include/uapi/mtd/mtd-abi.h                |   1 +
>  18 files changed, 1736 insertions(+), 168 deletions(-)
>  create mode 100644 drivers/mtd/muse.c
>  create mode 100644 fs/fuse/helper.c
>  create mode 100644 include/net/fuse.h
> 
> -- 
> 2.55.0
> 
> 

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
