Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A71C606A32C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 09:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qUtcR69f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nf/guyJY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Q0lZITQcRx3gVsUBpr6gef6KAPNfIkHMBISSCTlg7R0=; b=qUtcR69fQMgqfGVvvSONZ7FaFZ
	zptnE5cKtJCl8G5DCHCaIUAAivxydZEQcOYSdiP3IC4vt7X7LmdFOLdt2lXVtt/yqfvxlCADwnuxB
	YiQd+dFGY7T1rNJdAEuNCPBl99pQYmnJiyn4vaeKIa7H6L1eektV7UyK+dnsSTHfdKxB08ceK8VeG
	+Ls8JbTnAn5bX4DFXtNrZdbkcwxzl7LtacyssBUUbRxLKVaEzQ1CH/LUuCZpEOo0tuS7FPbggslKs
	Xwg3IDI6EZFI6kUwN8eucPXGZYDEaIr0qJ8Qrwki++aGXZLmEmXb2jtWsZhIJx52Ty+RApPUbRkBg
	BQgHKy1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPPj-0000000HKRf-0gjc;
	Fri, 04 Dec 2026 09:17:11 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPPO-0000000HKKx-3EzF
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 09:17:06 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-ccca948203aso469988a12.3
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 01:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375806; x=1796980606; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JepY6CHf//0QNTtOg8PAS/zCUpq1ovXChTRDWwR//5o=;
        b=nf/guyJYKIRI+zQaVHq4zLTofB/abreqq+vNUS69/GkXFJ+YNE96p8cLE860NH6FEd
         vjkT1FllYB9x6QngdDco86lTwt0akpvvTI1iBChr+JUg7S7FDAyBavQ3oZsvMLLpBbgL
         46BusYN93oB/kTT+ZbGkfSGfyX/JDqTlpEHUyVExszizsS+jgv5GpPVUMKUfnbD90KWX
         gzXgkZ/+N4KLCTRGF4cXC0IsdSZb2D32ZLSrpDS8bWIcU7Mo6ZZdEVG7wA9suY63Hsdv
         ewoCRMJUBZrzVBuqSv923+7kg95oPkPxZij0CJKAZXybAaZoFNIXZ9D0oRvG6Dk9T4uC
         QAkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375806; x=1796980606;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JepY6CHf//0QNTtOg8PAS/zCUpq1ovXChTRDWwR//5o=;
        b=RUBoiwkx/JW4YogWEcUWsFB4c8Q62FXcp4Y5cJMFvHE4Dv/cH3t+5X8yIDZAGOX8hQ
         AYc6wPH+bFFCgPQAQB6KUnXBKjko8UpdOr9LTCmpoeJVE6WjB7u/903z3YjBJ6N3Okob
         np8EyEJca/TQCbxJvupMDHHObyA6rzEBMGIELflesqct6q+dbEYIrMgFxa0LdQJ3g36f
         lFtBTzefDBOgy5NCEMyawF2G75ZZsrfiCmWn57/pVAG3i1xINsVTfDGJHBQJmylppsyQ
         zdCtWsleZ5aZyXonFzX9soQ2noUju36OicWIzizvgGH/srQwNmNB5iWxHNpF2TCPuW37
         8yvw==
X-Forwarded-Encrypted: i=1; AL+hErG4KW4YcpWcdoREUM7kx0fHZv761DbOU8oWTvZI9oPbxNe1+V37uPuPL0/JLWLxP0zr5J0VOQO0Mwg=@lists.infradead.org
X-Gm-Message-State: APuU4Z/bmn3+RhW0e+cLfeJx9glTLs8kLKqDNPniTQuO0eubs4+LZzDy
	UeDUNepakP1J54bUfGJV1HyRtrO41jzaHp7GwpFaXWu61o9IDyhGn7u9
X-Gm-Gg: AZFdTZdADBlSudJQhNvwQQ0T9DfHhsYrjngf/PpBl1ldB4lj2qNgl/U2GOcW6W8Jtv3
	S8LDwb931550BfGi6bJm4RXw2oBF5e33xA5pDnMQjPpWbuchXh1Bi6/zE/zOr8EqMVFSSBk64Eh
	E4prklcEMLL67BO4+aJNWiiROfcF4rxSjfv5krDkuDAwdiw/JKrS876TKuJiPnhRuPvzeea45Sp
	NwxRnXdnzi8XFtl5MpmB2xKw7ojtNYQDRhrYbswj207nHPcrqT6UdfbU0RdoJ2w9Q8G5P5fl/Fk
	K+ovdAsiYXm04NYZZhwG/7szHmyZcdrQkIrScgnjU0UgMCahDNvyQQ19l1nKuEgmElAWVRrcCEd
	HrTMnndrw6NKiK+tNQ5DPocdNQOqZwzKqVe47rnj761NukAneYKzetBSXPDicMPuGjSVGKmMMHD
	I1eiOMNufxVESu9zgUAjgHVpf+301GOeLxqycjCaVRlJwyyg2TiW75E6eCNucejIaWu5Dr1UM1D
	lhRTbJwneDSOpvdaztYr2xCdrYIF4fNxiFSyaRRp1bZCUIg1tc4puzU0aVqNSgmk2gNodI6CIuc
	AU8o2TFkH0XNwqAQV7hAj+oiWLPxP0uDLA==
X-Received: by 2002:a17:90b:1dc4:b0:3ad:d4aa:8559 with SMTP id 98e67ed59e1d1-3b5e0623fd5mr940435a91.17.1796375806119;
        Fri, 04 Dec 2026 01:16:46 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm2885970a91.11.2026.12.04.01.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:16:45 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v4 0/4] mtdchar: per-device bounce buffer policy
Date: Fri,  4 Dec 2026 17:16:36 +0800
Message-Id: <20261204091640.444442-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_011702_018470_7C714A13 
X-CRM114-Status: GOOD (  12.08  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series implements a per-device bounce buffer allocation policy:
low-level drivers decide whether they may receive non-linear-map
buffers, and a helper applies the allocation policy accordingly.
The design follows the discussion with Miquel [1][2], and the
previous revision of this series is at [3].

Patch 1 introduces mtd->allows_vmalloc_bufs (defaults to false,
partitions inherit it from their master) and mtd_alloc_buf()/
mtd_free_buf().  By default buffers come from mtd_kmalloc_up_to(),
which shrinks the size under fragmentation.  Drivers that can
handle non-linear-map buffers may set the flag to get
kvmalloc()'s vmalloc fallback instead, so a large read()/write()
no longer degrades into many small mtd_read()/mtd_write() calls.

Patch 2 fixes a pre-existing bug found while re-reviewing v3:
the bounce buffer size is taken from the unclamped count, so a
read() near the end of a device allocates far more than the
actual transfer.

Patch 3 converts mtdchar_read()/mtdchar_write() to the helper.

Patch 4 is the first user: rpc-if copies data with the CPU
(memcpy_fromio), so vmalloc'd buffers are safe to hand over;
am654-hbmc, whose DMA fast path a vmalloc'd buffer would
bypass, keeps the default behaviour.  This conversion is
compile-tested only.

Changes in v4:
- Add __GFP_NORETRY to the kvmalloc() call to avoid the OOM
  killer.
- Fix the unclamped bounce buffer size as a separate patch.
- Restrict the hyperbus opt-in to rpc-if only, instead of opting
  in both controllers from the core.
- Drop the onenand samsung opt-in (its DMA path only serves
  aligned, single-page accesses, so a vmalloc'd buffer would
  hurt performance for unaligned transfers).
- Re-run the platform tests on this revision: the opt-in
  still delivers the full-size transfer in one piece under
  heavy fragmentation, matching the v3 numbers.

[1] https://lore.kernel.org/linux-mtd/875wxtf8uy.fsf@bootlin.com/
[2] https://lore.kernel.org/linux-mtd/87ecbyk5wo.fsf@bootlin.com/
[3] https://lore.kernel.org/linux-mtd/20261204054630.3443342-1-leeonion.muyu@gmail.com/

Ping Li (4):
  mtd: core: add per-device bounce buffer allocation helper
  mtd: mtdchar: clamp bounce buffer size to the remaining transfer
  mtd: mtdchar: use mtd_alloc_buf() for the read/write bounce buffers
  mtd: hyperbus: rpc-if: accept vmalloc'd bounce buffers

 drivers/mtd/hyperbus/hyperbus-core.c |  1 +
 drivers/mtd/hyperbus/rpc-if.c        |  1 +
 drivers/mtd/mtdchar.c                | 30 ++++++++++---------
 drivers/mtd/mtdcore.c               | 45 ++++++++++++++++++++++++++++
 drivers/mtd/mtdpart.c               |  1 +
 include/linux/mtd/hyperbus.h         |  2 ++
 include/linux/mtd/mtd.h             |  9 ++++++
 7 files changed, 75 insertions(+), 14 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.34.1

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
