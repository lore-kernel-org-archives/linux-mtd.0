Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD4AE606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 22:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zmd8tgNk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/6/n1dZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=J4OUS0+5FcwXnWGpl/RoyU2w+KqvFCfogjQFSxUUO3g=; b=Zmd8tgNkhJDJ4VEWHOO+LjT+Tu
	K90PGabE8t5rCr+lgGgrZcyG/XMkC7lAGlXNGi+gxiBM9e/pvdD3T01PWE0rw4Wlm3ILLs1G6WR7m
	B1tAjqcGfYg7tnBq+bfrY7+Wmc8es95xtVS0EMf9/3js8Srx40dpSBJzSuOtMxfTnoVehWkHhkg6M
	qUSlrcqvXzCJi/wqM2gswZ7pcScnRAbxqc8H3m3LOM2Vx7UyHZrhWfjB9M6jvwXIA0uFLiSazAJBP
	RUEhJEkPJGCbs/v4dGtNHnnnafhJmBc6LHirujL71bsDG7HDIvxuH61h6JahfeXi+RSYBWRryNtZE
	JL4Fj3zQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbkL-00000001fL3-05uA;
	Fri, 04 Dec 2026 22:27:17 +0000
Received: from mail-oi1-x233.google.com ([2607:f8b0:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbkA-00000001fKO-3aGk
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 22:27:08 +0000
Received: by mail-oi1-x233.google.com with SMTP id 5614622812f47-57ed77076aaso594928b6e.1
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 14:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423225; x=1797028025; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GqomdsyHsCGVHH/3Fy7vWmtZLMQxUVRhXYQFqsTUomw=;
        b=N/6/n1dZNtGLrLFW6kAUTxia/gpCKdz0fE5mapfSIqCzniRnkBOY47IdgjvyMz28f9
         649+Omw69OvSJ/0sC7RTuSlOLzjGLYXfOHM2DCTAGSE9JbZWIoZ7T5vNZI3QeN73FnQR
         k7PToebAJsfA/f7KTZi0cLxyNrlDwEeFwXAuPF1Lh21bb1gIHepYGQtENOt70Zk4tHou
         /p3R8CTP7hFjvUfEIaTuYo2TbzKgm5nJVESimL9DVZxOyYmRnPr1M6mFfT1WqHqGh90c
         gRViYyGDFhzraz926COoKGh2yhSfq1thHJRE5EA4zDE+6+peoMXr66WvXTkH7oJSmG/W
         zZVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423225; x=1797028025;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GqomdsyHsCGVHH/3Fy7vWmtZLMQxUVRhXYQFqsTUomw=;
        b=PYD9imq+GsDglmmIKaQlPZR0n3rpHyy8yN/SDAT5XgtE3y/+d+LibhkYSEtJWC+vvX
         jCojqFO7VGfLEhtNwG2a/TD3Ve5wsGt15rrnadJPyF+5cdIZYI1zeSqIVfNLg+WVwFNS
         zUoudGimo9flMa1pCPXt3Fz29I4Tkxf91G1P+IiuPCOdIpPHoQzPFrNv8TxjrqKY274U
         wT7+gn9Z5yeBomzePLHta3y52bZAhe3UvsKnd+asdpYD4PmEUgpan3BEcZ8wabhiu1q4
         MZFWTFytyCfjGaz/XNgYEwl58oFCY1mh20FJ9UlKPNxX5B2lcxfVGF0T69RxbXGqUYDs
         av0Q==
X-Gm-Message-State: AB4q+uEOhDm4akLpDD2ZKLnzSuK4TEGhKlpe5Jl7RKtIS897Ug1/TPV1
	vpvTberZq/lIerItoeLt2v+jz7V2GaD2LiHLj4FYuX1l7a/ASNZDVUYColRFOiNuORE=
X-Gm-Gg: AZFdTZe8vrgUY+5gJpf5EDDYFbh2RnoTASfIenrQIOAOIhMs2BNkyHPYj6OW4EeHmPs
	S+AZODxGTWlJiWmAEl8aMSZ9njPpGlY1UxFEfX1ZAeyAVcRKlWsOlgz4SVsmLY9ktOiUVW4iYXb
	jaiX9iaVSDWkFab3ihO5gtAcVIpcNx/bhNfz3QIvpacOvDJtc0kOtJ2zStrDlc72jM4/ZsQJKG9
	DbYNb0JlthpfNWP4mnshgBelrEZ+NpORwLGHwJM3teTH8AG5YAkOMJzuUtb1jJvIaNZudgWFLTy
	Hnm+Sfhv4Y+5rakohrE/E8QhyWpMuu0OIh7VmKXFmVtW35bKEUMVHtnabVycgwnKpf1M9q66jWC
	g73hWdm7gYSmcM4AztkhAfJcIBlqlVAgVWhThJ+r9Bsjmyuw+FZaZ7EVL9OPKHRjKZxUBLANnwQ
	9jAQE/3ySEjT/V0fXoK6oy54iZiz0HfUymt892ZtPYGnwR62nyGpfUkvQNomrOvYv8iCHpshEtV
	QYmUiwG+tVb30t2E55KOQTot9tlZKuxoCTn86D6Vj9yFxZzgz0DEO7PPyoECxtAya/5cCOnCR3o
	rAtlaNas31T1qScKIiqEwdqKacuizLAOl7pTzPMuVyhdw2NqdwZqsG+BdVNJNZWBn/5pGBhSc7w
	VGjBX5L9XGs9HTx/KNq89bXzb2N9pOSBSG0SOE6zzBDAZ+Biw9vXdjUMG5P5V62QlF7R5qn6qWy
	uF3it/IRJzsOLtrODqMCAVesUjgfiJ+vdLy421+fKBSC7AX3NaGMG6duk=
X-Received: by 2002:a05:6808:1383:b0:571:3ee4:9a89 with SMTP id 5614622812f47-57f207adab8mr4107581b6e.26.1796423225280;
        Fri, 04 Dec 2026 14:27:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65fed6sm2407306b6e.4.2026.12.04.14.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:27:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 15:26:58 -0700
Subject: [PATCH v2] mtd: rawnand: r852: disable the engine when card
 registration fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-submit-r852-registration-unwind-v1-v2-1-dd0e9ccfe31d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOTQ6CMBCFr0K6dpQ2FIgr72FYtGWAMVJMWxBDu
 LstnsBkMsmbn++9jXl0hJ5ds405XMjTZKMQp4yZQdkegdqomchFyXleg5/1SAFcLQU47MkHp0J
 8gtm+ybawcJCmMtgVWqoqZxH0ctjRepjcm5+OlAeakMjpQiuPoJ2yZkijMbQXq2xsuIa0H6LN5
 D5HyoUnzl+BYnFAWWgUppTCiFs/KnqezTSyZt/3L+Lzb0sGAQAA
X-Change-ID: 20261108-submit-r852-registration-unwind-v1-5c7cef4b5a70
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Maxim Levitsky <maximlevitsky@gmail.com>, 
 David Woodhouse <David.Woodhouse@intel.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_142706_907983_00D3EB16 
X-CRM114-Status: UNSURE (   9.69  )
X-CRM114-Notice: Please train this message.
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

r852_register_nand_device() enables the NAND engine before scanning and
registering the card. If sm_register_device() or device_create_file()
fails, the error path leaves the engine enabled while card_registered
remains clear.

A subsequent removal work item sees no registered card and skips
unregistration. The device removal path also returns immediately from
r852_unregister_nand_device() in this state, so neither path disables
the engine.

Disable the engine in the common registration-failure path after any
required NAND cleanup.

Fixes: 67e054e91924 ("mtd: nand: Add driver for Ricoh xD/SmartMedia reader")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-204169@kernel.org/
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase the registration error path on the accepted card-detection fix.
- Link to v1: https://patch.msgid.link/20261108-submit-r852-registration-unwind-v1-v1-1-e54be2c652c2@gmail.com
---
 drivers/mtd/nand/raw/r852.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/nand/raw/r852.c b/drivers/mtd/nand/raw/r852.c
index 4d95795e1c3a..84d9c60d7909 100644
--- a/drivers/mtd/nand/raw/r852.c
+++ b/drivers/mtd/nand/raw/r852.c
@@ -655,6 +655,7 @@ static int r852_register_nand_device(struct r852_device *dev)
 	WARN_ON(mtd_device_unregister(nand_to_mtd(dev->chip)));
 	nand_cleanup(dev->chip);
 error1:
+	r852_engine_disable(dev);
 	/* Force card redetect */
 	spin_lock_irqsave(&dev->irqlock, flags);
 	if (!dev->card_unstable)

---
base-commit: dab547f4666f6649360053a95104b8c4480f46a8
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git nand/next
change-id: 20261108-submit-r852-registration-unwind-v1-5c7cef4b5a70

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
