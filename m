Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF77606A68E
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 00:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IIW4n/1G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBcS8Lw4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MphG/5c4Zv1ufJ7vgdfoBhkA3g6NHJghs/Gafvid3lI=; b=IIW4n/1Gnp5SPZVZKmYdK2Ad+q
	YByTJoCABWHRRctnmbzcgqgWk4BcjKCsb50PkXD9YTxGTZ//Cx3w4WkDfYy/ujN+3A7bXHg66Mccn
	WHq6pXX9AzHy9k2U61UOG9ktsfIbQv5MN4BlOY6fDpbWSihS300ORbd/jBF/iztkApGIZvGFNslDV
	dzFtJH2NvMBHvWLC24AIZJwbDtwwg2hUpJiOUq2w6yLZ4lI9I07UFG9Crdswi23+id0D0ySSDW+X2
	Y4UyCSKYK52LXN5FZsxoXkBcJOlTNt9qSItF4aQJhBcbnr8vUISyQLux8mVwvuJMOfKqmvU2G+fmW
	A8ZmVmgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS29-0000000DXKI-1JL3;
	Thu, 10 Dec 2026 00:29:17 +0000
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS26-0000000DXIq-3K3Z
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 00:29:16 +0000
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-862b3938d98so738946a34.3
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 16:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862553; x=1797467353; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dHaQBVWuMc6F+7mKE3Wp8sTaGeO1WcNCd8NrECvD5u0=;
        b=bBcS8Lw4Hr1du4VzE1n4WmYfkklnlyfANe+yZ4mVbCAr15g8WAiZRAk0NAedtdI3Ls
         TchTqVv/8fGrxcBHHHOBvuOIh/J52sL/KZVAMmBp+rkQQNRMTOFmM61t1LwtsN6VDwcj
         /ewB4JQygzu2FFkH1VReyf9mvlRUXNEp7n1LR5Csk4094RsO9pjxR2B7xQuJCZD0NeT9
         CI8Jmfo23ek6ZxHY4sHdKkLg77TlwzRwNvMs20rb7mhqckmH/6pkvBgFF8peq2+0u2ke
         y9nAWXSI9sKUUnGcr47M5EzFg8MDr5kWY4ijNUNRIULSHv05lETFlash1Ix1h0EQLCB0
         ze1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862553; x=1797467353;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dHaQBVWuMc6F+7mKE3Wp8sTaGeO1WcNCd8NrECvD5u0=;
        b=Ar3gWYpbsKTKF5nCl2Uy1maeQ/z8DUqh8k/74X4wslEkE9xuOG4hFS9xs5Sea2udzz
         qQ4G1isve1ieLZBQomjurysH58bxOgQpK+d9Xkf45GE1RQJg4Y+cvFCaqv4EYzAyNIxB
         NidxMtIgbzpJFqQWDpFA6ckbTmVB3Xq3s4UN73figN4/wnSCnRL3Cc8/DrfP0LDY/PJM
         RmzSDab0+6G9XlJQmoNmGYi038Gj4r1YEiavQdUQg2nD/Z1gFfDA5RZU4ly1Sc5cliS7
         PGUflOhumGnAcE3m9XW19vwgkztJBxsV55MoSgEtMkpoZwM/gx9mpk3nCRsT/tChke1+
         Sf0A==
X-Gm-Message-State: APuU4Z9J6FnJmTRe9lvtFGkpcgtKOIh5mauqRQYg0cDOpUB+rQPTBCcc
	FJtnrp2QkfS55cQEXqNbbKkGTXhfxYvjgMzaLAp75umYnFlFRZ6DIUJP
X-Gm-Gg: AZFdTZfO+4NyoRGtU0omV647U3CF4tY77xAM1xmRn2c5yRV5e9p0cHbttuBCLA7NwOb
	b8dGtcUqQHvRj15T1PZ1gmUdVNnsWo4ShyfHU1Ja6egs/sBiQiDcLoAZuz7hX/HjMn+cwlYv9Ht
	7HLcfuwSVjXExs10cnSoFas3rDAYbmvehHBiE8A1ewspohhPxcwV3C/JYSwFzJPEhkzbT+oBnEi
	EHzdD639mSkIYQK1YpntVbSh+Gi2Q9AFBSP51bzdstZq+tl+lTPYluOPOZ+ZK1jCs1+KhtzqPYW
	+YdgxIdxjC7N/IMeu7a+6abwYcwlbDPQ7AlKEPR5mZXoi3bTTomk86tRXLC8HzH0v2fbSa5tpWp
	M789A0F98u3oE+sythCcuB6DnjczYOnpKMNOlSa823fr7fsJH3DXKgODKO3ivqjtVW2swOUWfSk
	uTLrkvfFXkAe032Qk3P0yPEfbUt88mINF3Tp9IUvnGB/jjjsd8BR51xe4hj182qt9RBAbsBPT9L
	44yBsQm6JQgp79NEOUfRcF1d9EDjCNNbuS5hKRCOT4guFPotc1Ug4d019kBlzlF2IPa6AztsZ4R
	P73bAnfJV197iauRQqUvs0MG94/NALQy6mMEuvpiZM45+X5qLHKH7L3O4WssTvAMT3BlwEXYpyk
	1nBDlD97DBk1Ci3rw4sJVgH5i202G9c4pFBFQPrrRJ0qdCeG4PaT2QOudNo8q1rQuDK3DltQL55
	WWVGXzjTQC7jWitDApGnjciq/p0XCZvokB2ZEfTQNNYQl42a2eyXrVilk=
X-Received: by 2002:a05:6808:199f:b0:571:846e:6f09 with SMTP id 5614622812f47-57f93e6bab5mr3877790b6e.10.1796862553604;
        Wed, 09 Dec 2026 16:29:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 17:29:05 -0700
Subject: [PATCH v7 2/5] mtd: concat: keep the ECC statistics of every
 member read
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-2-8ea7696705cc@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_162914_916109_84C4527B 
X-CRM114-Status: GOOD (  17.36  )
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

A MEMREAD on a concatenated NAND device can return success after an
uncorrectable ECC error, and can under-report corrected bitflips.
concat_read_oob() passes the caller's statistics to every member it
reads, and each member's mtd_read_oob() clears them first. When one
mtd_read_oob() call on the concatenated device spans two members, only
the last member's counts survive. MEMREAD derives its final status from
those counts, so an uncorrectable error in the first member is lost
once a later chunk of the request reads cleanly.

Give each member call its own statistics and add them to the caller's.

Fixes: 65394169bdae ("mtd: track maximum number of bitflips for each read request")
Fixes: 7bea60569277 ("mtd: add ECC error accounting for each read request")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdconcat.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index d409b3580a48..ee3e266498a5 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -280,6 +280,7 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 
 	for (i = 0; i < concat->num_subdev; i++) {
 		struct mtd_info *subdev = concat->subdev[i];
+		struct mtd_req_stats stats = {};
 
 		if (from >= subdev->size) {
 			from -= subdev->size;
@@ -288,10 +289,21 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 
 		concat_limit_ops(subdev, from, &devops);
 
+		/* Each member's mtd_read_oob() clears the statistics it is given */
+		if (ops->stats)
+			devops.stats = &stats;
+
 		err = mtd_read_oob(subdev, from, &devops);
 		ops->retlen += devops.retlen;
 		ops->oobretlen += devops.oobretlen;
 
+		if (ops->stats) {
+			ops->stats->uncorrectable_errors += stats.uncorrectable_errors;
+			ops->stats->corrected_bitflips += stats.corrected_bitflips;
+			ops->stats->max_bitflips = max(ops->stats->max_bitflips,
+						       stats.max_bitflips);
+		}
+
 		/* Save information about bitflips! */
 		if (unlikely(err)) {
 			if (mtd_is_eccerr(err)) {

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
