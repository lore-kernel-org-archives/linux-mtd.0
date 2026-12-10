Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A554606A680
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 00:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j1CMlyFQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lzgEwOb3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Q88QqrKjqFHql1kg1L/tgEeM3Z6zohFDwvDMEyvKpS0=; b=j1CMlyFQ+zRZuAITjdhC8akS0e
	qsumc6cYo3yvTeH2bkyBzJ5C9aRUE/3rRar2g7eG2+wzeftDMwauJQb/CWGMksGWYdtigBNEqUG4B
	rlmJAcoMVGoOXy+lafd3iYVx39p3o7rlb6VBTBrZYCprNF1Jg4tAZAq62V8+z9ejenfAhHSokRVy+
	leF6LbznvDjkYHKbYF1a8xhN+Iry3U7wcIHL4HCS/7b6FGaIJq0mESEImOqP7F+PzqdJPnTCafJOO
	PqHbsIb71+Q6/U3G71UOvVgJF4IHYWIYCHI0O7zE5Qg5HrPWaOB39GCcGlUrvPBdH4IFmllH/jWua
	enQUpt/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS29-0000000DXJR-0PRe;
	Thu, 10 Dec 2026 00:29:17 +0000
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS24-0000000DXIT-2j3c
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 00:29:14 +0000
Received: by mail-ot1-x32d.google.com with SMTP id 46e09a7af769-8633b750a12so814925a34.2
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 16:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862551; x=1797467351; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KKt8qhfW18zpKp9oNw6UeO6LrvNFpdoW6eUMSSvabg0=;
        b=lzgEwOb3FXs71lucUI1hURyoG6WrCi0o/z/aUyPwDnOOOVfNz0NEuo3YgVo1bbQFG2
         tZ2nwXuUYSVpmur7l4f35HY2cz5vF5yokxt6H8m6+PjkKsW/XVakabgxbcn2AjeaTFsc
         Kc5X//w4bJu52JoZXO6S9g/2iyzEdBHtoul+NuUVSM20zpuqSadeoUdDD/3BFI8Ju1xm
         bwk095fRS7o7sdaTEv4OPbkyZknSUuETGQFFfozkYT4PJ8Gg1UXbuqQQgdK6WAb/4Vgx
         uNB8HysqXPdgOaCsZZDvjUGcFh0hdzd6vOeIoTbG2ey5dwAWiRWne4EX3eQyCJ6QjUGa
         zBPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862551; x=1797467351;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KKt8qhfW18zpKp9oNw6UeO6LrvNFpdoW6eUMSSvabg0=;
        b=wJNdaic4uipYUILPGU59/X1nqlWHIhM6lnjJ04MlmzIntsQi4KvFfJNov1l9nZZRa8
         xTwxPmhNomQOvjh49QvpxobeIKi7t5uRJcY0/2Ls+HjokE0j5AptalkEBGb9F7isasrr
         NhRVV13ga0cTIyrOcmtLfMp9fmdqpfLuLlmrilrBbdq2ZZ+5nifIlDXSTHwyAmC5o1AD
         KGTPBx0LT+cNBtRN5x8O9yMOuYvL3nVNzEt+k2mch4mVX7hGxh9ti435qp4sXg8dyOYq
         LQw7kUJE19qUQxw5Hpk15ukyBq1gpoOp3gn9V4ywc5VJ1VS0CvBBxEXQLqdcfRsrMb+u
         WXpg==
X-Gm-Message-State: AB4q+uFMV+3gQ5hMY/+Z8RTFF/vKMTgg8IkMsq4lIB2IYxz5dKibIoAo
	MYdxv2SmJkInjEzPwzACxuy3iC8vb1xM1mR9MwxKeeVGasazkD+pd1Odtcvxe/oL
X-Gm-Gg: AZFdTZfMWtwVMJFOAzRHSJkbwXGdCO6MV2GocCEu7iDDoU3t3rc3TF+IRnPNIOoRh/g
	EtfV01it6JblaT+DieWlb1DnOZpjgXQXKuJR4e8KjPOlk31hykb5cbQk557yEEjcvXkI8cuQ3ac
	X6i5ndUGfQelPVt6MV2QshZGP/pOIZO4inTGAKsj8YTfsP853/gSI4ACzBARK6sFOdEB4Ar9hp8
	CpfUJqBJcCPZn0ZRGSan+xScgV8sr5c72GQ+qF+cJTB6xOQymalOaItfwqEUYjEJqcvgWJ1iIhu
	ZQJGrs7R5qzD7nkigSt0uLDx5DPJLxyxok7d/eeeVuucJ6UdsetJBKGvKTigbJvefvU299EYNR1
	T9cVg4lCV6vX6WV/1jeDrppbLDk8zBb21OTbBd913Aft2OQrwcSrnI97W5T+FWc18ThEpkidbOH
	Tp16KVtTCpWrvpRBC1OO68ZRTLk8n0M5bTClnfRdiVJYEdUlBx58VPIFTFjlqUlTrQ12yuq1jPq
	65FtxOfbbKg7kXzhdcXTbG8iGegDL38/u1jg+Jykx6t+bAo0iBAAMxeSn9LuYoa7YG2l5YtbOgv
	T2yguiFDZ4CO2WorZXuXtMnyEDPsiTIAdAzSPPjERCsBQWCcRa5QJbrIEMn29BMZ8P9ArIrZjrL
	cjsPNElM5vBDV5t1e5yX3jzfGPe84Kdqpu+/ZBg09e9WEkwWiff3clygprh3smFCfHlMKdgp2GG
	n1XsUhtca4Xenzh0fngRNPWhYbMOVjftMtUvv+Dka9uX+ZTQf3iumi4Sg=
X-Received: by 2002:a05:6808:4fe9:b0:57e:581f:f2df with SMTP id 5614622812f47-57f93b48fb7mr4479894b6e.3.1796862551199;
        Wed, 09 Dec 2026 16:29:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v7 0/5] mtd: keep data and OOB aligned across ioctl chunks
Date: Wed, 09 Dec 2026 17:29:03 -0700
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XPwW7DIAwG4FepOI8NMCHOTnuPaQcgJGFrSAVp1
 KnKuw+6w6Jc2klwMLY+/1xJctG7RF4PVxLd4pOfQi7qpwOxgw69o77NNRFMKM6ZoulsRj/TcW5
 zP9KTziN2OIcvH3q6cKoUKlCGGWdbkpVTdJ2/3Da8f/zWmfh0di5smTA6OWqiDnYoT1l+KTe4y
 1zag0/zFL9vCRdemMfD5MOoaGrQDCrgxr71o/bHZzuNpIRZxNbD+57IHgLaDhuQRqu9B3+eYPK
 +ByVfB6qpUCuH7d6TW++B/8rsVUaArSXWLeDeq7Zec9+rsmcs6yqJQrCa7z31T09ljyM2nQJjN
 JNbb13XH8GLXdqPAgAA
X-Change-ID: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_162912_959820_4A5F1FE4 
X-CRM114-Status: GOOD (  17.67  )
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

MEMREAD and MEMWRITE transfer the data and spare bytes of a request in
chunks. This series fixes the places where the spare bytes can end up
on the wrong pages, be returned twice or be rejected, in mtdchar and in
concatenated devices.

Patches 1-2 make a concatenated device pass each member only the spare
bytes of its own pages when a request continues on the next member, and
keep the ECC statistics of every member it reads.

Patch 3 rejects a request whose spare bytes run past the end of the
device before transferring anything. Patch 4 stops the spare bytes of
each intermediate MEMREAD chunk at its last data page, and patch 5
advances OOB-only requests by the pages whose spare areas they
transferred.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v7:
- Limit a concat member's spare bytes only when the request continues
  on the next member. The member where the data ends, and one with no
  spare area left, again receive all remaining spare bytes and reject
  those they cannot hold, as before. Compute the member's spare
  capacity in 64 bits, and limit the data and spare bytes passed to a
  member in one helper. Following Sashiko's review of v6 patch 1.
- Link to v6: https://patch.msgid.link/20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com

Changes in v6:
- Add two concat fixes: pass each member only the spare bytes of its
  own pages, and keep the ECC statistics of every member read.
- Add patch 3 to check the spare bytes of the whole request before
  transferring anything, following Sashiko's review of v5.
- Drop the zero-spare-byte guard from patch 5; patch 3 rejects such
  requests before the loop.
- Change the cover subject prefix from "mtdchar:" to "mtd:".
- Link to v5: https://patch.msgid.link/20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com

Changes in v5:
- Limit the series to the two failures reachable with in-tree drivers.
  Patch 1 is the v1 change that stops the spare bytes of intermediate
  MEMREAD chunks at their last data page. Patch 2 advances OOB-only
  requests by the pages they transferred.
- Drop all other patches and the DiskOnChip G3 and OneNAND
  prerequisites.
- Link to v4: https://patch.msgid.link/20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com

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
James Hilliard (5):
      mtd: concat: pass each member only the spare bytes of its own pages
      mtd: concat: keep the ECC statistics of every member read
      mtdchar: reject OOB requests that run past the end of the device
      mtdchar: bound OOB reads to the data in intermediate chunks
      mtdchar: advance OOB-only requests past the pages they transfer

 drivers/mtd/mtdchar.c   | 57 +++++++++++++++++++++++++++++++++++++++++++------
 drivers/mtd/mtdconcat.c | 47 ++++++++++++++++++++++++++++++++++------
 2 files changed, 91 insertions(+), 13 deletions(-)
---
base-commit: 921ae7b784ed3ffc2960c6d84c6f06e88f068780
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
