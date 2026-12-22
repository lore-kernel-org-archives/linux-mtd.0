Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4BD606A680
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 10:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tSKcFTl5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Cc:
	Subject:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ua2C9BEUxGCMlqD1E2gngVajxuyQaIbWP+UnbUQszA8=; b=tSKcFTl5UpHDMKMUMP5NKXCR6m
	gmOWANlmOvVXZ70ko9mIOlkoAdmIWO6GhRjFg2lPrNdZmCFbfcbitlo9xAvYO5tsMpoC3hBAfqZNu
	hyoq4EowQKjN322iup1B9P6l6aZ3qJ5Af1NiVB7TeuxwvDDunkrXaE33imcoSRT8GkGyh9HLmaU2P
	/sgMLRD5qKJCj1loFQFUjC6B/8Uwx37ozQBAP6WxaF9BMAH97yXVJ/VzbZ9B/gzbyeKqq3+ha9avz
	gfxcZJF7X/4Z4U/H1xRsYZc1Ei9d8fvD81YYdeNn+hyHEo/O4H3f0sgX8H/O0Nwmorj69j/28jIXC
	o/y49doA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfx8Q-0000000AP9X-3D49;
	Tue, 22 Dec 2026 10:30:22 +0000
Received: from 0001.3ffe.de ([159.69.201.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfx8N-0000000AP8x-3Ks6
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 10:30:20 +0000
Received: from localhost (unknown [IPv6:2a02:810b:4320:1000:4685:ff:fe12:5967])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.3ffe.de (Postfix) with ESMTPSA id E61DB6EC;
	Tue, 22 Dec 2026 11:30:17 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 22 Dec 2026 11:30:17 +0100
Message-Id: <DNR6WWDCU67T.5SFMHBUW9IVX@kernel.org>
Subject: [GIT PULL] mtd: spi-nor: Changes for 7.5
Cc: "Richard Weinberger" <richard@nod.at>, "Vignesh Raghavendra"
 <vigneshr@ti.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Takahiro
 Kuwano" <takahiro.kuwano@infineon.com>, <linux-mtd@lists.infradead.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>
X-Mailer: aerc 0.20.0
References: <DNR6V6G1360F.YQPMXSQVIOF@kernel.org>
In-Reply-To: <DNR6V6G1360F.YQPMXSQVIOF@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_023019_981201_8B0CB002 
X-CRM114-Status: UNSURE (   8.08  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[I'm sorry, I forgot the subject..]

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git tags/spi-nor/for-7.5

for you to fetch changes up to ded8be76c0fa9ec26ffa03e8da27c0f60f0c8c1a:

  mtd: spi-nor: Prevent KCSAN warnings in the RWW path (2026-12-14 13:48:20 +0100)

----------------------------------------------------------------
SPI NOR changes for 7.5

Notable changes:

- Support for 1S-xD-xD protocols and along with it the first (known)
  user, the Macronix MX66L1G45G which now supports 1S-4D-4D reads.
- Fix the mutex handling in the read-while-write code
- Fix probing of SPI flashes on Intel platforms which have OTP regions,
  This was introduced during the larger rewrite of the status register
  handling.

----------------------------------------------------------------
Bart Van Assche (1):
      mtd: spi-nor: Reschedule in spi_nor_wait_till_ready()

Changhuang Liang (3):
      mtd: spi-nor: Support mixed 1S-xD-xD DTR protocols in spi_nor_spimem_setup_op()
      mtd: spi-nor: debugfs: Correct DTR protocol names for 1S-xD-xD modes
      mtd: spi-nor: macronix: Add 1-4-4 DTR read support for MX66L1G45G

Miquel Raynal (5):
      mtd: spi-nor: Report missing SR2 support as -EOPNOTSUPP
      mtd: spi-nor: Return early in the non-RWW lock paths
      mtd: spi-nor: Factorize out the bank mask derivation
      mtd: spi-nor: Keep RWW wait conditions lockless
      mtd: spi-nor: Prevent KCSAN warnings in the RWW path

Naresh Solanki (1):
      mtd: spi-nor: spansion: remove the duplicate s25fl064k entry

Paul Cercueil (1):
      mtd: spi-nor: Ignore octal PP bits on < JESD216C

 drivers/mtd/spi-nor/core.c     | 219 ++++++++++++++++++++++++++---------------
 drivers/mtd/spi-nor/debugfs.c  |   8 +-
 drivers/mtd/spi-nor/macronix.c |  28 +++++-
 drivers/mtd/spi-nor/sfdp.c     |   8 ++
 drivers/mtd/spi-nor/sfdp.h     |   1 +
 drivers/mtd/spi-nor/spansion.c |   5 -
 6 files changed, 181 insertions(+), 88 deletions(-)


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
