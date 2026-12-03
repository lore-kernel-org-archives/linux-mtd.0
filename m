Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457CF606A334
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 03:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RjG3p/6g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQHR8z9V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bNdxa8CpzYL5lm/0b7uJ2SAb0+wMId8DqiW7D/48ZEU=; b=RjG3p/6gzGg3z5/LAO3M/FyCC5
	km0AgPvWM2NGalqDadVMztuSmyjpScK7C4jzXGrNblf5ZI0TlVAk07WPI9ecxwcbSWriJrgTcGjHs
	eIHsn9o60Asp/U//z5wjLEK2mpzV2+zve60uh8NbyXbZj5UIDFng7jgUWAOL9TdLbyEMjP0ZahrOP
	2CsSuqpegJ6C8uXQuUnV6YEb7cZL6YlkQUs9W5GMaE6P5TGEu1ZY7T3JT2SG6t8HK16Ifu5jPYVJV
	5a441EUYZtYAwXKjkBt7QT/yFVunmuc9ZzdnEMe7q+fyjwVh19gNaboy0A4s3LALgCorB/bjJohe+
	Bo1cm8fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx6R-0000000DIpc-27dA;
	Thu, 03 Dec 2026 03:03:23 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx6N-0000000DIpE-1p2E
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 03:03:21 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-386cf1041cdso15383904eec.0
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 19:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796266998; x=1796871798; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6TxQdK7Ta5KyRSx70nxLS5ibKLLW8DZi3aa7qErFizE=;
        b=PQHR8z9Vf1gl+uxIEPGaSMDmoDK/FdBEEdhRmA0G4PblN+Bjlt/dN7N9didsJ34i2M
         6tptKa0E9SDtOAwTJ5GI4QAdhxhCfsj+a+qDSclqelZtyM3oAMl/fbkMYM1IrjotFJQl
         xum8id3bFn2T8MKddkNJRPP1Ng1KGHXkmERhQBQn//re4DyLrWdkRcG2X8hLP7PlWSQQ
         eC0qfU2Z2OL0j8OXYkZ9RJAGKgwU1jHAD8A0SLVf6sOVvn8Ekju36gXkbuy2HkEyO1++
         sWeXFB/foU06jA1eS0W4lj3cfMXTX1R9jYUr+adoualMLUzuQJH96Lp1bABR3yUbyWPh
         4PUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796266998; x=1796871798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6TxQdK7Ta5KyRSx70nxLS5ibKLLW8DZi3aa7qErFizE=;
        b=rhmr4AIfpq+KMoxI5gK8Se0BH4Gh87XZOQ8mwovathVFRYrVJLTaen3jZQCzmGd5Oi
         yyrNy3CHJNIz8VHRS2ViAlQY/0JjQOyNPNj17He1kUTvIvaGK4eIW+TWbanq9PHy0PzM
         8uUr04wzKLVQbNmjxG37pdMEOvNpy3lwgK1DB6CbDFAtNM/2DE77U3jniE/1q1IaRP5c
         pdINljyg4Kq7/5Bt77Xp7DZQdcyybk7IEAaRuZgb89BKxqHNSOlu4kYdQjsy/pz3vGSu
         uYHiHqR/KzzojC6bJWiqgRGQykMwZ5nFbr0qgE3hqmNjTOo0DJsGBHu0LJA3bus6sj/c
         1cSA==
X-Gm-Message-State: APuU4Z93pm08jLMNJSYvzFXeOIDkBGIAtneUtU2Ei+udCSgJ9yucFnAh
	wgxKsWLCeY/By8od8CQ3rB9T3b8IxLId7TAHq9/7RBpP0ST5C/UkCURp
X-Gm-Gg: AZFdTZfglfKH+wNQi++nt3imr4O8x77QKeLRNMSjuPWObOjWVVCNA2EYdMKqiS7Lsfk
	LWn03BEf2Ijhp1zWZ73Q2Ffax/Bs7aq7Xt99t+qY85AKqnYa/lBKsKCOJ7O74oOXlv0mU+qNt3k
	e47XOWFxDCpuOXi6mVyklXKL+Ij5LD4URDo0HFvKhYzWyRXILUah3gfYNtUXG9520PXSXqap8VI
	us/oEJ6dp/JiPDuYMEVS4P6tYnksgvjEf2I9wHsCy0BzPk1PM9bDRE0Ue32XATTtjPaw1W/aEPP
	Xq/bz7TMzy/cFihEE7PCfTpZ5iXuVN56JmQo7idXu6AzpI7x85oW9Vo839aatsUgdqSYuI1D4gx
	L/K+pGImyfv9SbjpQwXdnr6ov6Mgk7r0RWmUcKRfh9B0LE3JYMsIPBIN9bWKCsoq8HiM5DG5htv
	l2AxhWJ3JInJo+gtnB6wJ8p4i2x1ueIsbUQgvkPu9zhylFEYZW2y37PaLb5ZxnyahAIYLh7G5p9
	//WDVsEdnPgHjsLnRdUx0WP7JYul9zVCKCiz32xRMSstCVB3p++UlgOXUrEprCNNlxSMeQsx8fE
	zHrgJd6w9LelUVTHnlrWHPAb+UOOGtYI42GTR7z9n9wfeqCxX8Y6RaIPf7cmKgZbONnll7rp0gQ
	GCPeBLOhn22eXlA3LQstStqTGqUY4wyxnjDpcRBKv0JSUEq+Q4ecoiF22k3JVsQVM8whLWO8PzW
	w=
X-Received: by 2002:a05:7301:5f14:b0:387:428e:611e with SMTP id 5a478bee46e88-387428e6718mr1119850eec.23.1796266998149;
        Wed, 02 Dec 2026 19:03:18 -0800 (PST)
Received: from LAPTOP-97G9G880.domain.name ([106.222.201.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm46555084eec.12.2026.12.02.19.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:03:17 -0800 (PST)
From: Karthikeyan KS <karthiproffesional@gmail.com>
To: Richard Weinberger <richard@nod.at>,
	David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Haris Iqbal <haris.iqbal@linux.dev>,
	Karthikeyan KS <karthiproffesional@gmail.com>
Subject: [PATCH v2 0/2] jffs2: return -EIO from failing decompressors
Date: Thu,  3 Dec 2026 03:03:08 +0000
Message-ID: <20261203030310.261227-1-karthiproffesional@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_190319_522018_20D1FF08 
X-CRM114-Status: GOOD (  14.00  )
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Richard,

JFFS2's decompressors report failure in three different ways, and none
of them is the negative errno that generic code expects. rtime and zlib
(inflateInit failure) return 1: that crashes the kernel on read, write
and garbage collection, or makes read() return 1 forever. lzo returns
-1, which userspace sees as EPERM. zlib returns 0 when a stream breaks
or ends early, so the read succeeds with stale data from the page.

Patch 1 is v2 of "jffs2: return -EIO when a decompressor reports
failure" (v1 [1], resend [2]). v1 converted a positive return value in
jffs2_decompress(). This version returns -EIO from the decompressors
themselves. It also fixes the lzo -1 (EPERM) pointed out in the Sashiko
review.

Patch 2 is new. It fixes the zlib cases that the same review pointed out
as a separate, pre-existing issue, and one more that came up while
working on it: a stream that is valid but ends early. The two patches
change different lines and can be applied in either order.

How this was found: we backported fe051552f507 ("jffs2: Prevent rtime
decompress memory corruption") to our kernel without b29bf7119d6b
("jffs2: Fix rtime decompressor"). On an AST2500 SoC, the off-by-one in
the rtime bounds check then rejected a valid node. We reproduced the
resulting failure paths on qemu, using crafted flash images that make a
node fail to decompress.

Tested on qemu ast2500-evb (ARM, TCG) with mainline 693c2e04e3f1 and
both patches. The kernel is an aspeed_g5 configuration with
CONFIG_JFFS2_ZLIB, CONFIG_JFFS2_LZO, CONFIG_JFFS2_RTIME and
CONFIG_JFFS2_RUBIN enabled:

 - rtime, zlib (inflateInit failure) and lzo nodes that fail: read() and
   pwrite() fail with EIO, a mmap fault raises SIGBUS, nothing oopses.
   The four failures listed under patch 1 (read panic, read() returning 1
   forever, BUG in jffs2_write_end(), GC fault) no longer happen.
 - A zlib node whose stream breaks partway, and one whose stream is
   valid but ends after 2240 of 2560 bytes: read() and pwrite() fail
   with EIO. Without patch 2 the broken stream was read successfully and
   returned incomplete data.
 - Valid rtime, zlib, lzo and uncompressed files read and write as
   before. Nine valid zlib files (270 kB, 58 zlib nodes written by
   mkfs.jffs2) read back with the expected checksums.

Not tested: garbage collection with zlib or lzo nodes, and real hardware.

[1] https://lore.kernel.org/20261025173152.147123-1-karthiproffesional@gmail.com
[2] https://lore.kernel.org/20261202142144.6358-1-karthiproffesional@gmail.com

Karthikeyan KS (2):
  jffs2: return -EIO when a decompressor reports failure
  jffs2: return -EIO when a zlib node does not decode completely

 fs/jffs2/compr_lzo.c   |  2 +-
 fs/jffs2/compr_rtime.c |  2 +-
 fs/jffs2/compr_zlib.c  | 12 ++++++++----
 3 files changed, 10 insertions(+), 6 deletions(-)


base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
