Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B522606A682
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 19:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lFf9M9b8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1yyJ7iu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=++MFrHvzyEoxahi9xsQwjl4rr9+J5fhmIOLGiuxAumE=; b=lFf9M9b8W5pkwRMucgKYwbr+i1
	tX+4Kr5SVPmf6jcXJv6RFD1xn18488hQerpD+njdmQ39Lw276gunUK3dgG/hNyad2uF2He5tgPgiq
	OgWxOJLWIoltIlUUPGnPKruqmxu7cnCBedJTKaCHFB6tLCWf1cYqNhOCPLxktQYyN07bPJQTQJ+IE
	VYj7xAPi/d+WTsczVJK/qAKtWqiHsJradtVeRds3nqaHz1N0J5MTNRMjle5EX+frfM2PTgJ/cgBB9
	FfE5URRBNFfL/nezqfKD6+3rsnr2dnaF2dR0dePjL3YgEfcuK5ZK+il3Be1nuglr7PET6Vf4qTeHN
	TGXzHbdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNSC-0000000DAS1-181u;
	Wed, 09 Dec 2026 19:35:52 +0000
Received: from mail-ot1-x334.google.com ([2607:f8b0:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNS9-0000000DAPW-2ffS
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 19:35:50 +0000
Received: by mail-ot1-x334.google.com with SMTP id 46e09a7af769-8643d995067so581022a34.2
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 11:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844948; x=1797449748; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d+jCu/hnq3nsTS+wlMbekmj7pg5FBACCbTmvyRefNIo=;
        b=I1yyJ7iueHNVJru+bxO8QeLzuVBVx/Ot3EAlToEheRaW4R9bzFpFIjbJ+NcMpa55AX
         ysoMmUU/YrkK3U8GNGfImho7nxKU/fALXiF3wxe8stVunqJ+dzw5b1ylX3nJTsz/yOjf
         4JvFSj1RhRoyZhwg+MC+5bz2EAT4ihgzjh5bbhf6thxSiAobHtFBlQBYKJSkj4i0FZ82
         rkjvOR0Eap2VbjAcjBOmFeoGhAvX3q5Ezypf4zhxki+GrGmz85QAem9hxCnAs39APDo6
         xNDcWdk0BD298yn3OACXOEwfll2u/h6THwUCmf5GFjjl3pFFH/vLpt4pQBoS7qXBMAgh
         cM4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844948; x=1797449748;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+jCu/hnq3nsTS+wlMbekmj7pg5FBACCbTmvyRefNIo=;
        b=aV0IrNv3RyWOics8W8nkSJ+mZWtcrWIxhDIyrWC/He5Uwk6Jxx8jM+Vdj+ZkzpOWXw
         cLlO5QcSiA83OfV6su0bS06CKPOLRikeM60lk2TezQgjXwNen3k1n4MJrE1Ke35OV5TX
         bsa7ZFUfuFEsf98Z+tXogVaJNRg3/guNdDHtVyHM1RbqNrEOeYUIFDeT3tdg25jc84iy
         XuF5k6wdkjCqsyUD9avxfNM4JC/VUt/r2cHVGUqIsCFjJMnFgQEisgi7PKisfp4xPivD
         kOf0+MmCVUG5B0TYpZrJBtmf/6qAyNuZpCjNzs6IZu32h+284fG2m9wgYZlO11+qrEcH
         MP5Q==
X-Gm-Message-State: APuU4Z/zMdFubzMdnfr0+WrEqUhXw0jTvcmVIokrFYJLG7rkux9bQbAR
	1r7tUhAptgO5vZ9mprjeiTJr5NvpMbOcl7ymPW2KpbVrPjLo3LEmHOjs0v20H9dG
X-Gm-Gg: AZFdTZd9EijQ/VpmuFuFq5/v/F8T8lwdUVR4A5RAu8fjUDSbGFh08IQuHLAemG2EZ9q
	XI/ehKHOP8OkX1GPNRv7YL21sfV7GQ5bXt3Bhak2G6wUNPXxYGMeplVnhRM/L1UNbCHapsA2ppm
	h73oChHeThp4QjJowhr/Y916hlYMXnoMVJwO9H3yT4xxGnlt3oB67kG//Q62LqoiHCvKoIV/fp3
	YphxTyAO0jw8MBH1svUyvWLRpSxUg4dpsBkxFQESaWDi4IGxq6y0MKh0PuWjGceMh9i3lWYH1FE
	oWwn2TJSlCZV/UvGpSOGgDseVJ57a0Ho4+QQTl/ltvRvNfCSk1309WFsT3x+plmIbxNcdkwlYZp
	VPWtxtA6rK7aqya2S6o/TK2jfytV8UBvEeLxnNQ59uLcQlWTmFt3pUIFXM8r1BJczU9oSc7fvMF
	2oL0FISsS/ZWd/H4y63CIyCmzll4CaKnIboDbPyojwiPh1l8MOUdU1+RT/c6i/NVXx2dLRNgdwg
	Zm49Flvl6i5S/k5bddqzty8lpd0FSpvz0rbXMQxOOPbcYTGGQgslCMv+CIdiVPfjYL9mDiNmUgw
	+L3+mWpqHpJrK580Zg4bfz0kmcY1yXNUiIgkbhXNhfk6ddWY+wyn++aZFKGrOfEPUT8QK5AdqUQ
	gTlVSzkV9Fh640DGZxLL18Ll6Nb70FNf5SMS4hPp95smJ1YEmP3ozfh69QwmX1Oji8l0yK302kc
	XFSt7yPsLMxeG7Hbw2twUQMuP6mtYDmA0D2EAmoPi65PqTtLcPQw8xbLI44SiUblwIAuHVujC/k
	5g=
X-Received: by 2002:a05:6830:2e01:b0:862:88c6:1843 with SMTP id 46e09a7af769-8643c4feb42mr3165996a34.19.1796844948418;
        Wed, 09 Dec 2026 11:35:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 12:35:38 -0700
Subject: [PATCH v6 2/5] mtd: concat: keep the ECC statistics of every
 member read
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-2-1889f63bba04@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_113549_691836_47743AA3 
X-CRM114-Status: GOOD (  17.70  )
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
index 5f53bebe3629..6251468a8014 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -269,6 +269,7 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 
 	for (i = 0; i < concat->num_subdev; i++) {
 		struct mtd_info *subdev = concat->subdev[i];
+		struct mtd_req_stats stats = {};
 
 		if (from >= subdev->size) {
 			from -= subdev->size;
@@ -282,10 +283,21 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 		if (devops.ooblen)
 			concat_limit_oob(subdev, from, &devops);
 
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
