Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BEC606A32D
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 05:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IqUmWbwQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OuQlsDno
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OgxdgyU5bbum4V/JHPGIbN3OJqaZnDC1GBPoQp79fC0=; b=IqUmWbwQzlRf9iqdC6218K2Qtk
	xdQp0iJr3MDyhr4WctvRHiNSj2dwICJarciwvquqr/pq3RajeEABbf7rsKrQEYm77hDzGZGRDEEcN
	eM9+0I69YNQ2iq4gEzSkC62pqTBYLpElOyentY3O+AgTYP6LNl23X21xSMjwtShGORc26QTSpJ0Af
	JHhFdebhq7eML/1ioN+H+Yp+xf9sFgZ+43ksuT2mE63HEAeBLKYfj4qMZJ8VG3B/P3sbd0KL7I1AE
	Du/hVFIg/UF0qH2JQRsym3duNpUQgmoShWnbqzUBrbuHHtZPSvBrwwv1w4kgfTUQHdlpvqyjWUtso
	fxOOt9Ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZM8G-0000000Gir6-2fXM;
	Fri, 04 Dec 2026 05:46:56 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZM7w-0000000Ginu-0Iox
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 05:46:55 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8b2f59de176so468041b3a.2
        for <linux-mtd@lists.infradead.org>; Thu, 03 Dec 2026 21:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363195; x=1796967995; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a/YXnHNHNEahnyOpLH1yEkHPygw0wWfi/hSx4RDE9JQ=;
        b=OuQlsDnofYcCP3hjzrWvmwQrpYzNulRe/NY0p0sxN3x1CjzzFWVgvYT8bEeNco2t8y
         wTsudeQ5WFtL2Vfm57y0aBwJYnYh4a6+kfSe8PScJ/maISfwwuvttexFWCT0/WpM35Bd
         MCXwPWevzqPOTfzvCh3soDuirJQqjhWrngd0Mv9zylSNgHDBtNqlQ94yESlo9J5RRREv
         Sq/jj/704kIeoFXrvb1D0QrpDC5ek3xFhpSRn9l2MHqP/f0OEOJT7nd6eLCDV2RfJG6A
         F9QfJ24FkTQjoOx2cTEIg35400rTkS8jnhaNbRUV/n2sPUOx67KvPM9PBist+YL9eDoL
         R56A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363195; x=1796967995;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a/YXnHNHNEahnyOpLH1yEkHPygw0wWfi/hSx4RDE9JQ=;
        b=vIIMjhNJsD4r44tvKfLlnExV8+T4HLymbAI2wK1yfQCpXyAnS5pGr/vSBuh1mu0RVL
         fzI4djN/h9/Pw2/+nU2k7MGcl5pMJObu/iFk68px9NVGKcfXzU775W7SphdQm0R1XU6V
         7qZrZapF1No/iNgc77L/IVB5pMF+v1LN17HDDM+fRIFJUK83krNXwIywe8tWU7S43FiL
         RObPKixIn1l/yR6XGiAxILyOE29ykDRUD/DzvAD2ggYd0KD7UD6HmT1ZBFGcCg0PKnPP
         /HhbqTZBgNy7dzeFtbLcjKBc3nXIPwwS8fWq8h9kx5oaLdggb7NVknoj4NneKSlBvKLV
         5ctQ==
X-Forwarded-Encrypted: i=1; AL+hErFgVP1TpQkFAUxhCa1CKv5MqLmTuhzy4CvzadY7Qc1cOj5HySjllrbtCuESA7UI211bDBEbN6zIjbM=@lists.infradead.org
X-Gm-Message-State: APuU4Z++lttMdQIKFT4Hej19Xdza7ukmLgJ3RH0f2ULLgvSIXiidTVR/
	4qcYL1xkeo9j4UX48DpOYLLljBxgl5yY/EN63mN2oLw303criou3c51e
X-Gm-Gg: AZFdTZcbfuYNW5JOrO/6QnIGRv+ExZLj1ZzudyDLi1BiQi21Lv0sdnPajjfyEg4B3RZ
	kbs0RcHe0o3ZsdTQiLWe1y32jGyiWt7lK/y7T7aHoucgaVAkj1uke+LZDZN+fCTHVobLuo3y3gK
	T0fW3l8XfeLA5K4pdxCqza+nw4KHJ5hz6RL1EFwB+BO8+4dhLV4HpmTN0072eexZy5AcerCXwUc
	nl7MlPkcHvJuLnHnvp4dtJR605/hlyhek70nWQyZKOpufoc56C1e3C9QekZMmX2eebWiM7obNVN
	GfVopFvjYIEt3uSZGKilk4z9IkoAcidX4f6+LG4bJeuRSTRK86KmBJQPB1iH0lVFXKFKMrg82hj
	lnHICjD+m4t2sQhqSiclFQxwsRgm202CKaImq1cctfgLO0k0+7nXLAVxENjdFuT08pmzkgsfu4x
	phVcwrz1ISB/sHgyADgFutktqcjvHPNqoz8nMhHaPtQtb/jSdLGcAEbi0emls0hNqSMWABAwwpS
	D/ndgpzOwsMTC8Keq54/RxeN0utLAVw8D4nCKLsqZ7dyUyHydVxJiOPYWulFY25RBj5vEsplu7p
	b52NKi2P88Spd6Y/i+/DanQ+X4t6dagqLrhUz0P7KozQYbuujHk3kP0=
X-Received: by 2002:a17:90b:4b8f:b0:3b4:1714:5bfc with SMTP id 98e67ed59e1d1-3b5e06aae54mr837581a91.61.1796363195190;
        Thu, 03 Dec 2026 21:46:35 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f321asm745490b3a.15.2026.12.03.21.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:46:34 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v3 0/4] mtdchar: per-device bounce buffer policy
Date: Fri,  4 Dec 2026 13:46:26 +0800
Message-Id: <20261204054630.3443342-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_214638_109591_31EC8A86 
X-CRM114-Status: GOOD (  10.74  )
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

This is the third revision of the RFC series, following Miquel's
review [1][2].  It implements the agreed direction: low-level drivers
decide whether they may receive non-linear-map buffers, and a helper
applies the allocation policy accordingly.

Patch 1 introduces mtd->allows_vmalloc_bufs (defaults to false,
partitions inherit it from their master) and mtd_alloc_buf()/
mtd_free_buf().  By default buffers come from mtd_kmalloc_up_to(),
which shrinks the size under fragmentation.  Drivers that can
handle non-linear-map buffers may set the flag to get
kvmalloc()'s vmalloc fallback instead, so a large read()/write()
no longer degrades into many small mtd_read()/mtd_write() calls.

Patch 2 converts mtdchar_read()/mtdchar_write() to the helper.

Patches 3 and 4 add the first two users.  Both the hyperbus and
Samsung OneNAND controllers handle vmalloc'd buffers by design
(CPU copy fallback and per-page DMA mapping respectively), so they
opt in.  These conversions are compile-tested only.

Changes in v3:
- Drop the RFC tag.
- Add two in-tree users (patches 3 and 4), per Miquel's request.

Numbers from our platform (an IPC-backed NOR flash device where
each mtd_read()/mtd_write() is forwarded to a remote controller):

  - one transaction costs t ~= 20ms + 0.3ms/KB, i.e. ~620ms for
    the 2M+2K transfer this platform uses for OTA updates;

  - with the opt-in, every 2M+2K read() issued during the tests
    (~80 runs across clean, fragmented and severely fragmented
    memory states) produced exactly one transaction, in every
    single run;

  - without the opt-in, the same command was observed to produce
    both single full-size and halved (len=1049600, two
    transactions) transfers within the same session, depending on
    transient allocator state.  The split is not reproducible on
    demand;

  - wall-clock throughput is not the benefit: a halved transfer
    pays only one extra fixed cost (~3%).  The benefit is
    determinism: the opt-in makes the transaction count and buffer
    size independent of memory state, which is what
    transaction-bound backends need.

[1] https://lore.kernel.org/linux-mtd/875wxtf8uy.fsf@bootlin.com/
[2] https://lore.kernel.org/linux-mtd/87ecbyk5wo.fsf@bootlin.com/

Ping Li (4):
  mtd: core: add per-device bounce buffer allocation helper
  mtd: mtdchar: use mtd_alloc_buf() for the read/write bounce buffers
  mtd: hyperbus: accept vmalloc'd bounce buffers
  mtd: onenand: samsung: accept vmalloc'd bounce buffers

 drivers/mtd/hyperbus/hyperbus-core.c       |  1 +
 drivers/mtd/mtdchar.c                      | 24 ++++++------
 drivers/mtd/mtdcore.c                      | 44 ++++++++++++++++++++++
 drivers/mtd/mtdpart.c                      |  1 +
 drivers/mtd/nand/onenand/onenand_samsung.c |  2 +
 include/linux/mtd/mtd.h                    | 16 ++++++++
 6 files changed, 77 insertions(+), 11 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
