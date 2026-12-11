Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88E7606A335
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 00:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TKymFKSI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1AfEyL+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q0IEXsG7RYaSoy2Rphu3RM/BoJoJHLGi/No0dBXc67o=; b=TKymFKSIJuOQxWltDpOmKzQRm9
	m2Es+xKIUUP/ya7nGC93MPnYGHBUAMsyRO9N37zcuAfcpyFSyeWeYc8PI+L/Tfbe8JoI09w6gn0FH
	oehmskO0UttVMHev+cLkP1eZnM+qnf+AjPhrle3QMbPvdVGKSQL8DDWBE4JUDpzzZpbxGHQW6U065
	bjJlx1wRM3H+HcXp/j0swoq/nbusdvArYZ9Antymk9/xnavfivBATbq4mu99tcyNZEBaYMP5F1UyM
	jnu7Q6GlivRT8rU3JawVCzEg4xaqcniazGfTH3mFlDlOEG6DVY6KCC9HL8KdS/a/9ZoXSQjbMAE1Y
	+ZpUABdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbodb-0000000GwMq-3QB9;
	Fri, 11 Dec 2026 00:37:27 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbodC-0000000GwIR-3TfX
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 00:37:04 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-cded3aee68bso52260a12.0
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 16:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949422; x=1797554222; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cFA/lKtQz1BgA0+nvnY7snHqlROl6lkluuPut++SGNI=;
        b=Z1AfEyL+R7f4QEAhuvJ64qRgnQdkbXC04RzJIZ0lbS8VqvEKv632W3ALA991rVaCiz
         DS6tpKBfJwB8LuMKE8nlKXTy2/OnjtQJqbwNk1QUzTrB8a/hq+XmH6tGbxEaakIO24/6
         t2fnXkx6FxIAveUkpwvIY8Y3qIPXnhAk5bFlpDwqQOSnIDqjyjJ1qjLegkzZktdfA3HL
         kGg3TJFZ8v7LsefIiQ1G9uHnzjqcyYgYxi0wKMfo1J3rf8EwBo0B9tznrlebzvuGqk2c
         xR7AyJ7Dn0HF3iI9vdBXSpiDXxzHtjfhQxugLeu8UPsRlM2u+LyXp7jeYr1R1Vv3ua71
         ImKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949422; x=1797554222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cFA/lKtQz1BgA0+nvnY7snHqlROl6lkluuPut++SGNI=;
        b=SuhB2XfkDXsz0ZrvNyPk4hvv54XMoY5NfRn1gDMBgBUt7U/ZblWQsXFIyS41y64r7K
         N7uS/GJwzkq0RO/pj1JpjYMHxd8Ptp0WXcfoyHkQIndqE7DfeDPYmLGZmMPCpB2MH/YK
         nkwMz3Vo3DISHhbVTETqa9dNsybJ7voxa++tQqRSRBnQ7VelJTFidJqxgXQqg8NOBVD7
         JhmlBE9C+STjEESscKQzm7xN2XCF2fx7VPsSCqKwK0vbMUK9qnYUWUgxI0d90JJwSoWC
         nnuWZ0YUEicaQjjrC0VmFLMFV450gMotl+/6KMJIMJXLpR7BxnmwlzPo//r5i3KX/3ZM
         cmNw==
X-Forwarded-Encrypted: i=1; AL+hErFO30dtbArjSdao2nDA8U+MyAU6hzYPHushm/7D2dfvgjiP8eRB7gPjDifvAvYTLeLUFO3M47RQ8Ik=@lists.infradead.org
X-Gm-Message-State: AB4q+uH1ToVklkxE2b9cEtxJkAR5IIhRyAJ6X8jVIidO97B8vifA5eLd
	v+l/bKYmPVCBLvvgO1GBDyb0S5RTfnHtiNcuoduUwxJnrjNHslkXi+GY
X-Gm-Gg: AZFdTZfdQDi+5OMgM20ZCAGXvD3RHm2jQW8B1PneZa6WzBFiNFlY1Ft+zb28ATh9FCR
	ymgho7BMZO/pmqV3SGBVxU2fsr8VdBD2uRpCee5hk0w7Zj00BExHxHyhUMlqaighZs96encQZWS
	T1WY8j3WrOQc08ASxe01RyzC7gOV07bMm8qu/0J9YVMNvFfX50XLkKpNlxQj+5KeP7XG767MSq6
	Owyj5PUy1LTO4wsApv4pRT23yfZNHaworpiYfiG+U2w/UuIbHg2H4x3P7V68o1rcUXNxjHVzpKm
	NM4eQCTuXNuCFZNpMIkLEii4NN4Ess0eqJjLg/txwEaYXjghfoZrixAymHxfK5G55goz8atV1cm
	uwBDxX8gBFy/qcJJYda9rXBEn6iCm25kPcb6XOKA9XNh9UO5hTH7RDmd5eOuV9kqup356Hcv/QE
	TTHlJqA0v9AORWY0pHTybPUWUnz1WvkUK0n1dgiWr2BWrXMTIiH1I0PJzacZ+nK/osYKM/epnHN
	mW9cgfKFlQCjNNqu5zTNx8fqnHo1Qiz8WD9xIlcILnWUFKLt4CK5qA5H9LKDwl2H2DUNkMQHmvO
	p2YgJhDzJArNhX6uPOed29wXuqYij5lGppwKTJKi64BgdmOBnCCx9G2vQQDU1cQ2kB5gcA==
X-Received: by 2002:a17:90b:6cc:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3b8be9d501dmr220726a91.29.1796949421774;
        Thu, 10 Dec 2026 16:37:01 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm423131a91.9.2026.12.10.16.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:37:01 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Subject: [PATCH 1/3] mtd: spi-nor: spansion: only lower the die count of 2 Gb parts
Date: Fri, 11 Dec 2026 08:36:17 +0800
Message-ID: <20261211003619.178630-2-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211003619.178630-1-ericyunlinchiang@gmail.com>
References: <20261211003619.178630-1-ericyunlinchiang@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_163702_875519_F1A7BCF5 
X-CRM114-Status: GOOD (  13.75  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The post_sfdp fixups of the s25hx_t and s28hx_t families set n_dice to 2
on 2 Gb parts, because those parts advertise four dice in SFDP. The
assignment also raises the count when SFDP describes fewer dice, for
example a table with an SCCR map but no SCCR multi-chip map. Then
vreg_offset holds a single entry, and the per-die loops (page size
detection and status checks) read vreg_offset[1], which was never
written, and use it as a register address. The volatile quad enable and
octal DTR setup loops use the same entry (from reading the code).

Only apply the override when it lowers the count.

devres rounds the allocation up to the kmalloc bucket, so the read stays
inside the object: KASAN does not report it, KMSAN does.

The problem was found with an AI coding assistant reviewing the SPI NOR
code.

Fixes: df6def86b9dc ("mtd: spi-nor: spansion: Add support for s25hl02gt and s25hs02gt")
Fixes: 68a86d183390 ("mtd: spi-nor: spansion: add support for S28HS02GT")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
 drivers/mtd/spi-nor/spansion.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/spi-nor/spansion.c b/drivers/mtd/spi-nor/spansion.c
index b1b14ed0f..172629afb 100644
--- a/drivers/mtd/spi-nor/spansion.c
+++ b/drivers/mtd/spi-nor/spansion.c
@@ -645,7 +645,7 @@ static int s25hx_t_post_sfdp_fixup(struct spi_nor *nor)
 	}
 
 	/* The 2 Gb parts duplicate info and advertise 4 dice instead of 2. */
-	if (params->size == SZ_256M)
+	if (params->size == SZ_256M && params->n_dice > 2)
 		params->n_dice = 2;
 
 	/*
@@ -716,7 +716,7 @@ static int s28hx_t_post_sfdp_fixup(struct spi_nor *nor)
 	}
 
 	/* The 2 Gb parts duplicate info and advertise 4 dice instead of 2. */
-	if (params->size == SZ_256M)
+	if (params->size == SZ_256M && params->n_dice > 2)
 		params->n_dice = 2;
 
 	/*
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
