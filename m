Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB170606A322
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 23:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DoIR1wJD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=bBNFT8Zt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JFIAbA45sr8vX8tk1+Q1cpLhDu/KqxVBezKV52F3ODY=; b=DoIR1wJDnBV7ddWdsoCoY1qoBj
	ltTPINeZmnXpuYFIA0/DzEEDP06b0r2H6cQDC9J52KbuzJEpf9NaARr3Nj8I3+ZYtCaV6CjSMpz0c
	NOP4UU+WhyTkUigkQw0w8JoIut1+eKuZLSRSTWj6gBxymGZFH5F5LinqBUl/JCFYhH7qmvprIw7JH
	kVFrDllAdhf6lq9mf4STrBN+pF7L+MSvFiw9ZMLTFrZBJmBDGNaA8N4ECQzOG4XrzO3YRUTfq61qo
	WzdXOpatkH8clAPnnOn8JPPaRVt0/MDWtKZmJZygtJucjMXXVY1B1evBZqdrbrxKaBtcrfVTOcmhL
	+80zcROg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGc9-0000000GCX0-018C;
	Thu, 03 Dec 2026 23:53:25 +0000
Received: from out28-221.mail.aliyun.com ([115.124.28.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGc6-0000000GCWd-16JA
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 23:53:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796341994; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=tJ17k3sz44qYZ5ETwKqrrCSQbZJhsYzLt46nV6S9LYU=;
	b=bBNFT8ZtQvfEp219NiBT8Xk1J/C1V3QWZMqGJ4qV71aZVQSl2ZgCPwIcSxJsCPYjpJEPfKENu0j2+7BNLVNa4DugqnG0Suy0Gmcv33wscuQIVW4Jv2/VwVUPz/PgtERzrRGOUiBWYWg6icfhIYAglWop3pCzM4LqL9Aksy/4UCw=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.04837364|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.10295-0.000322978-0.896727;FP=4603833818117047014|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032106048;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kGCcgf5_1796341992;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kGCcgf5_1796341992 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 07:53:13 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mtd: mtdpart: fix overflow check for partition offset and size
Date: Fri,  4 Dec 2026 07:53:09 +0800
Message-ID: <20261203235309.56663-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <87se0ek7jo.fsf@bootlin.com>
References: <87se0ek7jo.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_155322_711055_4A81501A 
X-CRM114-Status: GOOD (  12.20  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Miquel,

Thanks for the review.

The more convincing problem in this check is functional and
independent of the overflow, so I should have led with it.

Commit 9e3307a16953 ("mtd: Add support for emulated SLC mode on MLC
NANDs") converted the offset check, the MTDPART_SIZ_FULL case, the
MTDPART_OFS_RETAIN case and the truncation itself to parent_size, but
left this condition comparing against parent->size.  For a parent with
MTD_SLC_ON_MLC_EMULATION set, add_mtd_device() scales parent->size
down while parent->part.size keeps the unscaled size (the distinction
is documented in struct mtd_part).  The check then compares the
child's unscaled size against the parent's scaled size, so it can
fire for a sub-partition that fits; and since the truncation assigns
parent_size - offset, a size smaller than the remaining space is
increased to it.

I reproduced this on v7.4-rc5 with a debug-only harness: a fake MLC
master with a 256 KiB eraseblock and two pairing groups.  All sizes
below are eraseblock-aligned.

  parent: part.size = 0x100000, scaled mtd->size = 0x80000
  child:  offset = 0, size = 0xc0000 (fits the unscaled extent; after
          scaling it is also within the parent's visible size)

  baseline:  mtd: partition "emu-child" extends beyond the end of
             device "emu-parent" -- size truncated to 0x100000
             (part.size 0xc0000 -> 0x100000, increased, not truncated)
  patched:   no truncation, 0xc0000 kept

So the miscomparison is a consequence of mixing the scaled and
unscaled size domains, reachable with ordinary slc-mode partition
tables, not with extreme values.

The original overflow case is reproducible too, admittedly from a
corrupted description rather than a typical one: on a 12 MiB parent,
a child at offset 0x100 with size 0xffffffffffffff80 wraps the sum
to 0x80, bypasses the clamp, and is registered with that size
(/proc/mtd shows ffffffffffffff80); the patched check truncates it to
the remaining 0xbfff00.

Comparing against parent_size - offset keeps the check in the domain
the rest of allocate_partition() adopted in 9e3307a16953, and bounds
the overflow on top.  If you agree the SLC case is worth fixing, I
can respin with the commit message focused on it and the Fixes tag
pointing at 9e3307a16953.

Thanks,

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
