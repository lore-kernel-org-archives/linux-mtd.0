Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCB0606A685
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 07:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jW016Nk7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x51wZzk9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RxTq1TsJEp2NaCQD7AFkc5UBYdfH6ZPG3EXlhNRPqzg=; b=jW016Nk7AblBBNe2KYTKSPotMs
	t9iRoSuwxwRCKJjWUiZubursxkUsCoFy/8qBE9iwq6xvMiCfdSJ+T1VURlDyYLtbETYezglH/zwiN
	CySd1yfx1i9LnK2plEeKdOvdtPoM5DN0Tmz2NGiuNdzlGOLlH/h8Y2wnMs8g52MG0UGYHry/eubeb
	fcbnPsnHgQz+dR1QhicZokEdO6MINCXhPWBcKhOIdtNqt7hvi7ugd/2BGGbjeV0bZFHaSGCgpCTMp
	KtCIN3l7PGvx2TssY9Qrym7KanxiHjlStRKZCAArM9Pbca6mTFd1AAm3dIPVDySTWrieK3TkOlo2y
	yLaIvSAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBmq-0000000B1yZ-0zTp;
	Wed, 09 Dec 2026 07:08:24 +0000
Received: from mail-oo1-xc29.google.com ([2607:f8b0:4864:20::c29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBmf-0000000B1wO-0Yfv
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 07:08:15 +0000
Received: by mail-oo1-xc29.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso341682eaf.1
        for <linux-mtd@lists.infradead.org>; Tue, 08 Dec 2026 23:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800092; x=1797404892; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NrLshbYmbcw/BWWO6oivdZ4A1+2E9zRW5Cry0xTmduA=;
        b=x51wZzk94GxP/LkeC+cLa0mN5HUvK+vm40VBEpt2E0TCjtwGn6A5oXbeASCuuLgHVp
         NsULKxyi37B58Y6GgTbAc49VxuUJzpPJyz0zwKY0cAAieRKb72uAgwI+QKqw7ho4UJy5
         +7QTx56rNkPP0/AqwuhRYToWj1/DkAQT0J2RLunoPVCpM7LpHwbcQ01Jyd8Llo9uXVbS
         IQSUoqPqpw8NPvSAoNid9RwGNd4x2D0YEHwjqqiI2mvF0oK3NQqNmVtT/E5qTBXFdcA6
         sT8iqocCLINdfOJfYLBYhxH+hyiqBXbC4sbdMkn6VVneAvXaIIV8PLykWlo2IquXVWY0
         S2ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800092; x=1797404892;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NrLshbYmbcw/BWWO6oivdZ4A1+2E9zRW5Cry0xTmduA=;
        b=slYt0zm594Z+qynl3S6gYcUGA+i/rb8TgZTBoBEVAWQPJPV69lsdJ13jmNK9A2SgO2
         hgH8D6Hcjhvv4mOR928lWebmJvrGcQ8RO6g5gPRj6K4hTLieUSy8bmntIP9CqvRJ1Jiv
         g7mlMjF8zBqWUYr9wfqYwoaZ+xP46QkTGN49Rmtfw9htppYXFnB8vu1pr4DyPFCByoMc
         H5iWzbwXztorj+Fu3yC6kVOZwuV+vDvl5/dRqC3iPJsC0FjAB/nzOcoD/h7MejTErE7r
         +iy9zTcJr109170vUEjiqKrIro0ncM9rXJuuM8RiPZLeOAul9nbO/W1oCL5KV9mZBHSX
         NQPQ==
X-Gm-Message-State: APuU4Z8yvq/Hh4iEpuhaKLB12y/BoY9BpwwzNRu7aiHSlWjhEVUQInQZ
	qrJN7CZKjMuMD3t3DnHjk1ryBZxbT2pG52G4LAZi7Eujm4h96einM3X0
X-Gm-Gg: AZFdTZfuZdvg27vQpwKyeUkK4nVhUVPd/K9lBoZyKeBpoYd4Xxj5B40aPxGTAxObB/s
	PhPYhetD2K3VA6tLrE1m+BpKNO1MMRfj7l9e675VwCZdJP5ZyL3vZ3lvHc6nLq8SC1X33kvOBDo
	2rIQRB3NXDMcarqvXSfwek4po68xZbyDNEHiWxrRoVhfJ7yVNlR/cVYXqbTu8aTpF7DIN23gfrY
	/srGmdB66xMIU/VldH0mWcMDUxdI9H+edRK9MKG8gMOOGLgM23NPMJ7N5Cj6OEC8oaux8UX+x8f
	88zBigl7oxjF/5EwaeU5sVf5fj/zrXI8wmx6hKaa/IpKp5hks51mV4eR9M7lZFLE+7T/3PLDskd
	I9JieQu5OcICviFOlcmWpGGlUGb0qrW24O6YdOdD8JxvMPqDO4gRw3zhmRit3r/HqNvMQoJiQQI
	xkxyWkTQBGkkdN5vlY/1oxumuKC7TL2m4bVYjboop/dbzTBqdNswGscZggPKXJKJmgs++UY3GcA
	ssUJwbX7oy68Lkipl31iJImQXGCwhSqBWXZGBzYOt0/00ksnZ9ziFJhlaU/g/8rjLQGOxCjiWJ0
	kqJ+Dga+zS81lxs6IgBcbN2OFzyy1mdRCeA1kokkSitrjv4ZZ54WIbJiYsIKPF0bWhaMNwEOOd8
	soPgacuwzr4/aHPNGavdai8tl5uxSjKOG+E2K0Ow/tMNIIQTc8HxCdQPftzZOkHMRPJp+SL/qfB
	2Zkw61SejBR2n86/ueaSab2077Vpl+82AxB+BOC7EW1eQpKnNoAuVeWFE=
X-Received: by 2002:a05:6820:2910:b0:716:bbb5:fec with SMTP id 006d021491bc7-71c29c03f22mr1308815eaf.83.1796800092051;
        Tue, 08 Dec 2026 23:08:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9987f6sm1565149a34.25.2026.12.08.23.08.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:08:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 0/2] mtdchar: keep data and OOB aligned across ioctl
 chunks
Date: Wed, 09 Dec 2026 00:08:02 -0700
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43PwW7DIAwG4FepOI8NMCFkp73HtAMQJ2FbSAU06
 lTl3QfdYVEvrQQHY+vzz4UkjB4TeT1cSMTVJ7+EUjRPB+ImE0akvi81EUwozpmi6WRnn+mc+9K
 P9GjKiJtO4cuHka6cKqUVKMssup4U5Rhx8OfrhvePv7oQn+hyZeuENQmpjSa4qT4V+aXegOdc2
 5NPeYk/14Qrr8zjYcphVHQtGAYNcOvextn472e3zKSGWcXe0/c9UTwN2g26A2mNuvXg3xNM3ve
 g5htAdY02CnV/68m998B/ZfEaK8C1Urc96L23bdsv+fH8Ye8BAAA=
X-Change-ID: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_230813_186014_D55D90F1 
X-CRM114-Status: GOOD (  14.28  )
X-Spam-Score: -1.8 (-)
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

MEMREAD and MEMWRITE split a request into chunks of at most erasesize
bytes of data and of OOB, and advance the flash offset by the data bytes
each chunk transfers. Two cases leave the spare bytes out of step with
the pages they belong to.

On SPI-NAND, an intermediate MEMREAD chunk whose spare bytes cover more
pages than its data also reads spare areas past its last data page, and
the next chunk reads them again. Patch 1 stops the spare bytes of each
intermediate read chunk at its last data page, as adjust_oob_length()
already does for MEMWRITE.

An OOB-only request transfers no data, so every chunk of a request
larger than erasesize bytes starts at the same page. Patch 2 advances
such requests by the pages whose spare areas each chunk transferred.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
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
James Hilliard (2):
      mtdchar: bound OOB reads to the data in intermediate chunks
      mtdchar: advance OOB-only requests past the pages they transfer

 drivers/mtd/mtdchar.c | 40 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 36 insertions(+), 4 deletions(-)
---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
