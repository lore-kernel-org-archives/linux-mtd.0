Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD18606A698
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 23:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fnmw9ZKV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDTnMLdi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fuhi4D2dFdXaR92x776G7BFOjeSnfN84QOAhluTzzvs=; b=Fnmw9ZKVToeZc6H2enZ7zGY/Tm
	/atVLULwwE1wjVrBDl8Q+8PNXs/7UdMrcGWLhJzbgh5pqvtJhnKwTw6vDlYVo3p4v/t5vJNQjvdbH
	pQrn/Tb3i5Z0Y/7eGXjO5MwDr+wj6EZi5FR2YO7qt4Uw5M5shxTzICymENJMB0lCV5aznyJmLoJce
	h91tSirg0vXOS74sxn3h7HpPgSvBHoIg//8X9xnZpiZqaaHwuIyDn+nWf72eSa7nvYUxBnLJW8MGL
	SmlRGJhuP3tOz+TONaQ6s9M43o9b8DHDhoml4+mnxdD38lqsLpaUYmikjQPo0gqHGMv1kts8XdIXm
	qT6zBPkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcIL-00000001ilQ-3kvA;
	Fri, 04 Dec 2026 23:02:25 +0000
Received: from mail-oo1-xc2a.google.com ([2607:f8b0:4864:20::c2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcI5-00000001ihc-0vwz
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 23:02:23 +0000
Received: by mail-oo1-xc2a.google.com with SMTP id 006d021491bc7-6ddef424972so1156186eaf.3
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 15:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425328; x=1797030128; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/5qD5daxBOa62PLRs4GQTN89e2GUbOC/W7fmuSYzFdM=;
        b=WDTnMLdi5+OWtz0LicStZUUnq8myPbJyXmx/f9AP074zPI7ifYOvuU7ikUn15jKQAH
         6T0rF7MA6knk86z8fQqWe0v5iWe1Ob4dTYBQxv4aBEEwZYDoQjh7LfVx9eqJsFypop0X
         mKPtzQ1dArwHC1RLtQ1oH65EGtcOgKO4aleXDPid5Dln9kKTcNeLeZSGyqLiD6caPkwa
         z8GjzFPLC36hw4cGvNzUmKdRFA6VlWDU0nBO+pVQRdlxv4lbtdzpQdnV6CIt9krZ6Xyc
         5DJixSSzA2vFlmEY25V9hSEe/3TRozvUlbKpflar9aOVwBuPQ0++o1OTY5Pmj5Zc4YiF
         PTHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425328; x=1797030128;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/5qD5daxBOa62PLRs4GQTN89e2GUbOC/W7fmuSYzFdM=;
        b=PRSGbayRPHKwOiZ7vQlLt4XJpvCoQ3h5L4JdkpBYFanCdMr5hO6DDP/lEnQ3cGIDQY
         IhoHxtkl8Eby22ZXWMg3hNwbN5oIE949Aym9uu2Ofhj/572xgZ+uKJ7q6NLIxxOlCz15
         EH2LtJAFzDhO+s60zW5tPHK9i3ZYLtZzKCHEg67b81/ymyetE2iYJ69s5c9DKh/nqO+y
         lKM8rzBGrrIuH/utBy1UPTmeNkzx7yot61lMHEkNm/9G8W60vKXhkXgX4WAf+T15PJHc
         0mkPcDXwBT/UxdFPIG36D5sEdE5GtgOBvVACCLZ7R8zxrY1xPhJqUdW6HTAx8BsXxOp4
         IAdQ==
X-Gm-Message-State: APuU4Z/BvZV2xenhJyLYsMPna/cijR6Buk+23KYNWG9c01J7OYAIZz35
	SgYaFUO0RL7rXrHpitjfR0hQoIcet7edqsDxgRrRs8BuYVOGu6bJTnfIH7BumyhA6yk=
X-Gm-Gg: AZFdTZcCl7L6QAIv2w5dPalHWyhsANbac6f1bIwobixp8gGuO/K36sbK+4gze1UV6KX
	jQ3mLG8scxNHGygmMs8t91dkVlmUzlpdV43rIlLpNxlr/4vmj9Oxs1MO5gu/dZrQZaKGbnV0LEh
	08lNE5COsd0WKxgSdfkE1nfFry0hkJkA7OfCaaSi8RdFyWL3/lENr2dBoPRff7a1Y354LnfjUxq
	EitXYiZ/uODRQv3hDbR9pIVk27MP2r5MdXYPqhjM1jdr1TwZLxANohT03+fqbUQgskxM7TrP5Y+
	RyzPzql/9ZluXC6rr617vK9DGF1pv16iklfVGTRQQBFkwWuLRiE4asLuKa7P9QyhurCgNTINOcI
	Hby1PqusZ3yvgiKd97zBkgTBVTVkKqP7biWwK9HrY50CgmYId1+vdMCPVnIlwfI/hdSVJ8gf06s
	oigioVNJ+cjSAsXgsedGk+xsaQ7EacpFw3naH9A88NR0lmzI8c3L811PIa+eOnr/rb2dLnUjl/6
	VEmHqmHMYNqpxbbbKDCx5AOAUga0wRhjyagCTzlkxqziI1qWJJyFSy9bh69QGtjcaf0A37yEdsB
	kZSVeh1MR9D9oRSkJ85EBE9EMHYTOu5mjwpqVnLdZBdCo+cL8pD24uwdQJuk0SfllR1AzYMpAb+
	yGlmBtgGCzNC/AlJPapjvVRbi28qzGUYYlAFLdeB07GfRAodIxYyXUZgNnwrsnVxbhUkkoBB8dq
	UCtGLYp+VqfZvughH44hBxRFNcxATRkwtDtn8un8955PezGqhDxSb9FL9XBU1sOa7X8IKdnMlpx
	EY=
X-Received: by 2002:a05:6820:1518:b0:71b:911f:adf3 with SMTP id 006d021491bc7-71bf21bc4d4mr3268075eaf.72.1796425328477;
        Fri, 04 Dec 2026 15:02:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3651726eaf.3.2026.12.04.15.02.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:02:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 16:01:59 -0700
Subject: [PATCH v3 2/4] mtdchar: bound OOB reads to the data in
 intermediate chunks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-submit-mtdchar-page-chunking-v1-v3-2-2f36958a6e8d@gmail.com>
References: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
In-Reply-To: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_150209_268263_B4ED3DD3 
X-CRM114-Status: UNSURE (   8.85  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MEMREAD limits the data and OOB lengths independently for each call to
mtd_read_oob(). A backend such as SPI-NAND continues reading until both
streams are exhausted, so an intermediate call can read OOB from pages
beyond the end of its data chunk.

The next call advances by the data bytes transferred, not by the pages
visited for OOB. If OOB remains, it starts again at pages already read
and returns their OOB a second time.

Limit OOB in intermediate reads to the pages covered by their data,
as MEMWRITE already does. Leave the final call unchanged so SPI-NAND
can still return additional OOB pages when no data chunk follows.

Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 87ff071afc97..25c59cc7f097 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -769,6 +769,9 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		if (ops.len == mtd->erasesize)
 			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
 
+		if (ops.len < req.len)
+			adjust_oob_length(mtd, req.start, &ops);
+
 		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
