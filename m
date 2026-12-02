Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB85C60A2607
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 03:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fC7vec4k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6uzE+bI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MkJ2CtHVde/FCGS791roLcUiJeVcuyQ4B97LOnPHMlA=; b=fC7vec4k/zUzpa7RFQe8yRZA0G
	qSfZEpmkZkfE/Yk84UvLozNdDjuGcIBvG7oiFrhnbCfUeUAqM24jnRXtMP4febQ/vSk0VV1vY4mxo
	G7Ynrh/f0acKi2oD4xLDcxTBhLdJMQqGOADNfa8yOOgF4F43610xQXiYJNL++ia+YTy47c0qmXmf1
	t1w6rbVsFsaVMIk3he9N9cr6q4IZN2H6aae0F4O/2WeCZiVOM7Y243WbmGUptpA1MHhfiw33zA4ps
	iL+C/l2y/w7k2FIj9ZHd6kfEzXTVqEJK1vH2SBwuwWslCkV4cEPuHuV84JcyKbGHZhbpRTVrWyIEi
	jhUdIqeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaq4-0000000A4Oe-1fcW;
	Wed, 02 Dec 2026 03:17:00 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaq2-0000000A4Mu-1O1F
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 03:16:59 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso5796294f8f.1
        for <linux-mtd@lists.infradead.org>; Tue, 01 Dec 2026 19:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181417; x=1796786217; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ed3N9zyaXsZuSZ+s0kRI7YOE/OnX2663gR24hGK9AUg=;
        b=N6uzE+bIflN+Dif8Qmcu7ayfyA274lxMVNRUyZ6hvmanKIFyXQHOzWmgQvHdRAq/R3
         M2acjAwPknP/ipE60W8Mgm6OEfDpvBt4T0Yy0snyS+LeVHZ1cW1rwwCvb9n1mFtdMdwa
         5AleZeL35u0cbWH4mPS/XN12kjiH+gynGwUR3GyeGyqZITUG6wBWnbk3FqEy59Ep6Q6y
         GrWqSu/vQunm79M+ojb/2VSCO9jWYH+s+FCZqBdFNlGJo2evhkU1lGKo+1m2W2ZQGjpf
         fc5Fyuhl7Oq4XYEXEgeNuTNqhJsbWs+BASuvVsxmjp+fVY15aWgXZAcsDAaNOxZwL3Me
         EV6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181417; x=1796786217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ed3N9zyaXsZuSZ+s0kRI7YOE/OnX2663gR24hGK9AUg=;
        b=FmN7NUdLz+Z1iLek5mbYwZhnHqjIFomTrPfAtZxr+uiAMSE221dijYtiJxzvg8070r
         B8QSsNZKAjnKaqAWpb7iuMUx2t3hsTLIexp3WWUmIUgrsjc4AUP9Jy2aJkVwVs/ikWTX
         Su0sclFXLhHpfMszF3hS03AWHIkEG/v+W1qvKu23VLskJBmMxIZzhtkjH4FOT0c2y/a1
         Mr/ZEhVz2oL+97/PA1ao11ss3HBK5ajXpzZZP6rcibrdD/A79XuxQIRm2jVkiXdsiuXR
         17q6Fb3Us8y0szGa4uS0F1z6ojFOfBHFBFePw/qsGh9kEbl1tPIZy9xRkd4kABy4IYlW
         /O0g==
X-Forwarded-Encrypted: i=1; AL+hErEbptxi9wC1BCI5p9d6+NQjfGrP3b6X2M40BoJu54M9upGx870bb88p3YpnDxA4XQs6sl7s6CXKqss=@lists.infradead.org
X-Gm-Message-State: APuU4Z83FU3LsNZdEpkcVLAjV6Oo9+WqjKGq6rtE3XCOb8wB1PNzQ3cu
	5Wb24t5KDnBWoePoN7xUVh/Zgwz0xUVFOn6ZWPolYftdiZhTLP8HzXkY
X-Gm-Gg: AZFdTZfG+WXJcCPLHncMGhPT00k7EM9nKdvIMOJGxa0gukxlsm1dOCkyNjIaCNMHBAk
	5n2eOmGYj1toxD4QYzOk9ZUVrtyKM3YWK3KpVYuo1tMysvzeioaUle8bl0gEDXMrulLaXJTB1A3
	zmyq8CL6frSZnMXtYhaWaru7ii4Sx4bP1Hfa3+TPLnrqmLOP8sPsA3CM8nzvqX4xoGiDHsZDGko
	sWegZng/ED00N5iMLkkxFDgeV7nfkwVcM7LdU9eTr+wsAl02PADKyLkGMnlL5lrgJwl5bF3H8UG
	/YN9FdAbwDhjOMPt59KaV1PQKDq+jf723s2qfTyrzGBve+/gIycBgCxx0UoARP6L1Wj7ZcnILpE
	+zpXAVcQO6Yltk+ure5bKWPwr9+zOY41klN6x3BWQiYNLcIc4mebpqV7qQ00Wmyoguqp4ayFxdS
	m6PQ8VRHo2xIFiRTRIIljg3ZLp/4Kkgb0kz+rit3YtDQ+NvijQczw8TwPEmflhz/YuqNbkqPbwJ
	mAmEo2LEztSgyM1K17dnB/wTdX8pcr6ClAp/h+ZH653ExuqlBgHGl/MkJ3fntj9Z8PvudFDLMOz
	0Eo0d6/brStvc0dtXy+08qdsMiRHvvuL12zt/A==
X-Received: by 2002:a05:6000:2288:b0:4ab:1d39:92cb with SMTP id ffacd0b85a97d-4abab6de737mr70550861f8f.2.1796181416596;
        Tue, 01 Dec 2026 19:16:56 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:55 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org
Subject: [RFC PATCH v2 02/13] mtd: mtdswap: Initialise mtdswap_ops with a page size variable
Date: Wed,  2 Dec 2026 03:16:23 +0000
Message-ID: <20261202031647.1690622-3-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_191658_388968_A4A8FEC8 
X-CRM114-Status: GOOD (  14.01  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a
compile-time constant, so it cannot be used in the static initialiser
of mtdswap_ops, whose .blksize is PAGE_SIZE.

Define the structure with DEFINE_GLOBAL_PAGE_SIZE_VAR(), which
initialises it at boot when the page size is not fixed and is an
ordinary static initialiser otherwise.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/mtd/mtdswap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/mtdswap.c b/drivers/mtd/mtdswap.c
index 7b20e49d5a25..469902a4d397 100644
--- a/drivers/mtd/mtdswap.c
+++ b/drivers/mtd/mtdswap.c
@@ -1472,7 +1472,7 @@ static void mtdswap_remove_dev(struct mtd_blktrans_dev *dev)
 	kfree(d);
 }
 
-static struct mtd_blktrans_ops mtdswap_ops = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(struct mtd_blktrans_ops, mtdswap_ops, {
 	.name		= "mtdswap",
 	.major		= 0,
 	.part_bits	= 0,
@@ -1485,7 +1485,7 @@ static struct mtd_blktrans_ops mtdswap_ops = {
 	.add_mtd	= mtdswap_add_mtd,
 	.remove_dev	= mtdswap_remove_dev,
 	.owner		= THIS_MODULE,
-};
+});
 
 module_mtd_blktrans(mtdswap_ops);
 

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
