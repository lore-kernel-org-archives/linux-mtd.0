Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E70360A260A
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 09:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RLRyzAv5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A5IGIdxV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=J1WpcJQbjCQYw0UkDd8224ADTty37i74T0qJ5jzNhUc=; b=RLRyzAv5h2hnPedDBzg1Q5Xlpu
	msqIT/B+ovZxBGZ9m2eEGh6ypvjFRhQLoe4wESKAudvpc97O4417R0g3OFROVlFPBNcvUZtYx933M
	z9hd46QoiTiN25D4BNR/YhmFztpB85HfOEuLbdavTTxb6eyCRQYDcbpWWHEg4HPzq0C4wVQ7fLXZm
	cEL/kxtKV1HG4DYzoPA4P7Rt0Dl1TgZsmZVuMBC22gkt7fRASi23iA5F5+sni8RLklUZ0mO72b3jS
	08nXPg8kEhmueRwfUPfkxptX1yyHCRhd2JjyITMX9mfXK+g47x9gNo2zbGHJz2oP/wjaI8YM81Fpc
	QhWNtlHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91X-00000003Rjr-2Tzg;
	Sun, 06 Dec 2026 09:59:15 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91U-00000003Rj2-3MRq
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 09:59:14 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-843b6f8e2c7so3643989a34.1
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 01:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551151; x=1797155951; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2N8H0AGwBtuNk3u13Sui2uUgrPDQKxBtqHF5twktjAg=;
        b=A5IGIdxVEZNIby/n+LhaR7qzyxr6Ey1ElwDOECIGrwLSWG7mk768Xyfu4Y0sGpPm9o
         w8yp2Nhp/lEAq1JddjWOjUlubdY+G/Ax1xkQL4zRTpGeVaTGbn6BVsz2vx4wj1hdd6rN
         NVrcCuS26KNHy+aCHApQ8NnhQA4ZnSTx4or3SRxlj/GtP/8lPysqrEMGczqZnG4NxXOe
         s0t9jeri/UUbPYK2vqt4ILjhoLX0+9yyY3NvEXkU2Vx0ruIG7W091puMke82gMRObKnq
         Brsq2wX/FTR85rcUzOfKXYtXBYof3EZTWwJuNL8DOtQRUlzoayHXQDSu1FY8wjaReJTk
         yL5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551151; x=1797155951;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2N8H0AGwBtuNk3u13Sui2uUgrPDQKxBtqHF5twktjAg=;
        b=II9u2q121UTc50qMCJh7QnBFjusG+SEdNI1xQUQO5j6CKZUBTTeoi3y39zOd7HqLUT
         uje8kVdlvG+bpBQDX0IVEF4Udk7iGA+P+qzVEXQf20c0bvNuH9QejqhMp4X1wOqAfRaS
         pPqgq64w1+M5niJx1ufszSWllcvdKl1id4pKnQR6epOcgOZG33WH3SaxKAX4UHgz3trm
         X6aLEJUq9wOPG6/k6Ty8lLypnYNvLevYxmFyx8gchpZ+QfdK9/QXKRUXbOpAo9Dto7Hs
         jNNrZCuebhiB58cojRCKvrB+2vq8Y5uxgpGFm3xg8R1AR7zVT1MFoacZ9o1Efd5uHuzs
         PNhA==
X-Gm-Message-State: APuU4Z+QNi0UTAjVlgnGt7dk+RhW1g73BCJQAJ8iwbfEiyApjCCf+rcD
	/c/s/6zVCGoRitgJEwkE3q/PMKz3vlVCbr3NO4wqrCtookH9T6ErQ61W
X-Gm-Gg: AZFdTZe7He0NQTnW4YlUahbIQAf8f4htSmk6een3tRHt261vvT5KpWSmpWbL1NvsbDj
	APGoNcLBWV7Djh+eWv9Bdg+aAVsaPJG41P4jvi/vJYxpV0rVsH5Z6okbDt/PONZXlo/sO4YKJvE
	OB0flmZj3RcC23whSA3FnzjizDkuEmxn7yikSQyNMtS9q3qaKEEyWf8MUeRNjnrOiWpL0eA+mCI
	6d5+Dg+XsVy/y5rja6RMVxwiwsuikzx57f+pHq8mpCK3522EvhOyJWGooHY2UQnp/mUTa0SBDIS
	uXaCcCPht5ZV68QXrZ/ZXRBjXfwCeenuxW43ntsq4OSY7s6F59dtQqEzp+inSGZUC8ZlTH69/Ye
	abpS9LmY5MBwYv+gDVzbBPAHhru/fKkCfvgIYNpYCQjogNqNZ3WyI5lfGl1GjEhfm1/grFHV66D
	g0zEbN1UDvwGWLHXJwIXfxLpzVEjgaE1SZLxjbhpMbnWnaEx3wd/IR6D46sB8GlZbrd4IjFc1oL
	JeqHebGN8/UhO+1LbhhccGbvLWBroVlZVSICNTiPUePenN1NZfX7uX2vn+0sHd5MhKnw8m6Gexd
	3LxztHPpsPEYhZ7F1umeymCKXwyejYWyTDdH5YDnQlBevZyKvgdkJ32PQgqHq2YaYKjbzGGYoE5
	A2/NZKduQBiag6deadWg9sOK9fb6DH0UGpqcrro4rla2c85lxWOTAIMYQuvDMgmCUHYwwe4Aa/W
	RHJvI46vsIYha6556CL7VdVVCG/Ubr6dK7sIbeJ5NmYAE1a3Wloj2U4oM=
X-Received: by 2002:a05:6830:2705:b0:862:5c87:308d with SMTP id 46e09a7af769-863f89caee7mr7594492a34.25.1796551151529;
        Sun, 06 Dec 2026 01:59:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/9] mtdchar: keep data and OOB aligned across ioctl
 chunks
Date: Sun, 06 Dec 2026 02:58:45 -0700
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42S226cMBCGXwVxHS8+YQxXfY8qFz4M4GYxG9ugj
 aJ999iL2m4jtanEze8Zvjn8815HCA5iPVTvdYDdRbf6LPhTVZtZ+QmQs1nXFFNBCBYobnpxCS3
 J5nhAF5VTzLz5F+cntBMkhBRMaKzB2DpTLgFGd71X+P586Iz4ASYVbMnQKgLSQXkzl6ecEOC1+
 UsBjtZVIxvcDiGWv2cX0xre7gPspFT5/17zhxHtO6YwaxnR5tu0KHc+mXWpS687feTJr3k08yS
 TZpQ941qJzzz2m0cx/5rHSn8jE30rlQBpH3m3p5+72rJr6djwscwcz9zsIrS87UajDeGWEugMx
 tww0vbQydEIlnvFtIdfLqQAMFRzSpc4NM3k0ukFgofzaQ1Tc9l0E83SnJ3frs0RKDnFquPxlFV
 VlIdrqh9PaKg+D21XM7G7mffzKOMyZQiQno6yo0Pe/b8BqwevvP0TQbDVjHdm5NoM+Ryeb7cPW
 pu7POMCAAA=
X-Change-ID: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_015912_918393_ADF0901C 
X-CRM114-Status: GOOD (  17.81  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MEMREAD and MEMWRITE split requests into bounded data and OOB buffers.
Their chunk lengths and flash-address updates must keep both streams
associated with the same pages.

An intermediate read can consume OOB from pages beyond its data chunk.
OOB-only requests do not advance the flash address between chunks, while
a buffer ending within a page's OOB can leave the next operation starting
at the wrong page. When the OOB buffer is the limiting factor, the data
chunk must stop at the same page boundary.

The OOB-limited case was found while testing a proposed BootROM-format
MTD view with 1024 data bytes and 1152 OOB bytes per page. A 64-page
request has 65536 data bytes and 73728 OOB bytes, but the original
65536-byte buffer limit lets the first operation consume all the data
while transferring only part of the OOB.

Reject requests that extend beyond the device before either stream is
transferred. Bound each intermediate chunk to the same data and OOB
pages, and finish any OOB left after the data runs out. MEMREAD still
advances the address returned to userspace only by the main data read.

On raw NAND and OneNAND, check data writes against the subpage size
before programming, and split OOB-only writes at page boundaries.
Check writability and known NAND write-mode restrictions on every
member before programming the first one. Use the backing page column
even after a combined write has transferred its last spare byte.
DiskOnChip G3 can stage one complete spare area for a later data write.
Use the driver's page rules to reject an invalid tail before programming
the first page. On concatenated devices, finish each member's OOB even
when its last main-data byte has already been read.

This series applies after the DiskOnChip G3 v2 [1] and OneNAND v1 [2]
OOB fixes. It uses the DiskOnChip write validator and relies on the
OneNAND fixes for reads with a partial spare area or a nonzero OOB
column.

[1] https://lore.kernel.org/r/20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com/
[2] https://lore.kernel.org/r/20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v4:
- Check the whole data and OOB range, including each concat member,
  before splitting a request. Use the backing page column for unaligned
  partitions.
- Use the DiskOnChip G3 write validator before programming any prefix;
  keep the native DiskOnChip and OneNAND OOB fixes in separate series.
- Keep the OOB buffer on later data chunks of a combined MEMWRITE so
  DiskOnChip G3 cannot use a spare area staged by an earlier request.
- Check each member's writability, NAND subpage alignment and known raw
  write restrictions on OneNAND, raw NAND and SPI-NAND. Limit OOB-only
  writes to one page on devices that require it.
- Use each backing member's geometry even on data-only continuations.
- Keep MEMREAD's returned start tied to main data. After a short read,
  resume the remaining stream at its own offset. If both streams remain,
  require a common restart address.
- Return a concat member's short write to the caller before advancing.
  Stop a mixed write if a retry would program the same page again.
- Preserve ECC errors across clean MEMREAD chunks.
- Link to v3: https://patch.msgid.link/20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com

Changes in v3:
- Rebase on mtd/next and preserve the per-chunk MEMREAD statistics
  initialization in patch 4.
- Link to v2: https://patch.msgid.link/20261108-submit-mtdchar-page-chunking-v1-v2-0-838cf8934ba6@gmail.com

Changes in v2:
- Add a fourth patch to finish requests whose OOB extends past the data,
  following Sashiko's review of patch 3.
- Switch to OOB-only operations once the data runs out, including when
  the original non-NULL data buffer has zero remaining length.
- Advance beyond the final data page when OOB was consumed there, and
  keep raw-NAND OOB-only writes to one page per backend operation.
- Link to v1: https://patch.msgid.link/20261106-submit-mtdchar-page-chunking-v1-v1-0-2973a03531bc@gmail.com

---
James Hilliard (9):
      mtdchar: calculate OOB capacity from the backing page column
      mtdchar: validate the full OOB range before splitting requests
      mtd: concat: keep both streams of an OOB read within each member
      mtdchar: check each member before splitting MEMWRITE
      mtdchar: keep MEMREAD data and OOB on their backing pages
      mtdchar: keep MEMWRITE data and OOB on their backing pages
      mtd: nand: check MEMWRITE alignment and raw mode before programming
      mtd: concat: return a short OOB write before advancing to another member
      mtdchar: retain ECC errors across MEMREAD chunks

 drivers/mtd/devices/docg3.c             |  11 ++
 drivers/mtd/mtdchar.c                   | 216 ++++++++++++++++++++++++--------
 drivers/mtd/mtdconcat.c                 | 119 ++++++++++++------
 drivers/mtd/mtdcore.c                   |  60 ++++++---
 drivers/mtd/mtdcore.h                   |  68 +++++++++-
 drivers/mtd/nand/onenand/onenand_base.c |  25 ++--
 drivers/mtd/nand/raw/nand_base.c        |  17 +++
 drivers/mtd/nand/spi/core.c             |  19 ++-
 include/linux/mtd/mtd.h                 |  19 +++
 9 files changed, 424 insertions(+), 130 deletions(-)
---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd
prerequisite-change-id: 20261204-submit-docg3-oob-fixes-v1-3ac1e192f872:v2
prerequisite-patch-id: f9a0098b4b9ed5ed775a47942b6ee3bd047b4365
prerequisite-patch-id: c57eb30e2678a75aa7dd5683b557a4e22b94c1f5
prerequisite-patch-id: 07fe496f9c338749547a17449ae49d9bb842596d
prerequisite-patch-id: a355a2c8b80a3e5274337309b0053319ba31c927
prerequisite-patch-id: 1c04bb6a01bf3995d7da59b8c8117549d1adebb4
prerequisite-change-id: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc:v1
prerequisite-patch-id: 5e8c344b71554f2d37c3e3c199a2b9d6f6208118
prerequisite-patch-id: c16f2d9da60d0ea1b17fb4c0147fd35b0635bcc8

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
