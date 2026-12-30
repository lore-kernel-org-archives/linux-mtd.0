Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2171D606A335
	for <linux-mtd@archiver.kernel.org>; Wed, 30 Dec 2026 05:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=reAu/K9g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaN9+2M1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=S7AwU7nHC2kfCSz/QE+ctC5E04GMs5X2C0Wa0CWZ4wI=; b=reAu/K9gcuNjf4xZj16lsvQeKH
	O1lc01+P1N6eBbLqo/HxlVeCnYrFN0ccnK28bsidiygrLgv/0agjnd9Z+6YiF4IxpzrWPi1XjZ2O8
	Ucxjxj3w7sY4IGSZrATTqUB4+ntLBl+XX6CmMFajjg6FPHmEt7ltjITHE+9g5DQtuiah2VaHYYPQw
	j4Ia/+0w0jGPlh9twCyHTu4Onj24ewVu/7u5wgfVAU5n7o4arm9HTlDetSUoEvv/rhGlH5EnIse8D
	JRxGzX1Xr+1E11GPjfmHa35Sh1PwCQVdPSnv0cDHNLu7AJwUnG/YZUgQOcMR+yrIRGH32o1TXv1CH
	uTPhSgSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1ximRO-000000055Qd-2oH8;
	Wed, 30 Dec 2026 05:41:38 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1ximRJ-000000055QG-2mwy
	for linux-mtd@lists.infradead.org;
	Wed, 30 Dec 2026 05:41:35 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-3282db206d3so11669872eec.0
        for <linux-mtd@lists.infradead.org>; Tue, 29 Dec 2026 21:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798609292; x=1799214092; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w/WpkpQt6wilIMC/PKtVtWTA2ufYBLIvXD/8jrmBu5k=;
        b=uaN9+2M1fDSuWKGFrXt2LdRMKbGpVF+Y1gZTdSXB8jeVHY0SX4t41pIqhBmzo4A8ZV
         6qzpf/64lgaVts4/EnUOziHaR2OrjazIh3M+Sat/5BN6+mJc7/zzrYFESl/MZG4wEs4F
         +RBRRE9j6ycRrOEx1cbnVRiOMQiM1vBzW+dcH/xGZuANL1mgW798MQPI0IgIgBPmFGeg
         F4E3AtexmjWp8fkV1a6b1+C7klg22faU0gpsm4jlbi1HCExiOVr8TMu9jVEn98e6z/iB
         s6/QuG1j61Q1/K6WZOMVbty8ML/RdbJsQDspyGFUNHaiCl9laou3tOebWMBOR7+Abcqe
         +DFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798609292; x=1799214092;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w/WpkpQt6wilIMC/PKtVtWTA2ufYBLIvXD/8jrmBu5k=;
        b=SMdoWNYuaERxHFW+ub0qZRoS4i3GivQbBnh2XhVOZE+fbhcubY1lgmF9YnEcbZNWQ8
         hckC4PfdtpaLpGajk1Prwkhf5xDifwY+utbyHs2fsOkVFomhdnD+ctg7aQUp6VNjbNyV
         iQuJtzujQiS5EfgRp1LZWIDNluiiKvja1DKi171EqtT4M1RpMnP76FcydYYtq3WvVfAN
         uqwfN17d5gf48X4cgeRp5WExxpwbAv2fR7x9s//kb8hpFDdKW0E/KFrAcb69vruuJBgf
         lSPIbPFobWaN6sVrFpfYhOYamytAZMVXn+Y9PPAwc3k8ahS0gEW2F1Br/AUz2ZV0g8X1
         /JTw==
X-Forwarded-Encrypted: i=1; AL+hErEXQ1aam1UHafpTOaeVu2B4VeZTqtb3Ltqd+IseFMRz37NHv3G6h3e7laDM7No/DCeL2LxinIKJCik=@lists.infradead.org
X-Gm-Message-State: AB4q+uGKcdFUy+WXQ4Qrq76FaOdE/K2ja7NeSRd+SWRPhNA2kMyctKam
	blYdLBKHtmMXE6Ohz5GoKuvrYP4fXWSSBu3up69vdjguEr/GkZrRu5gR
X-Gm-Gg: AZFdTZc/Wn8J8FTzMbtxDsjFXBr2wdlbQTNpmBTVvq8+CrH8eekLQjgOGTPXLEEHbJt
	mQ+KtzNwE+QaJ7ru8iUrjwEl4W14U20UPCMUc9AaW85LFyuZEIIlHd0rFUPeQHjPvO/XZ6dgIet
	upId6yvWQAUJIOBwoy0Q3PapyHACKuOiN2d4XJpEyN7J953TwXqdurgUU+VbDN6hsM5QVc0zbUA
	X1xG3pteOJtYwt2pGXbc58jltcww2BxMmSWo+5uog4+ZUM4hWHlLSG8Fc2dpwVVBarZRPgcEEPW
	EniLpySTmXqRM3ThPYWGRNQg54O2DTPtotLgo/a5uFNhjsyS/8KSVoMIdlKrI98uXW/NpVr4Fgy
	hI6EQ3jXTjeBAsea2XjBaU4hrroSxjCzeBLTl/zD4dSvK+vTrqQhXY01pNSiglCaIs5Y5CbsraE
	diTbezSTIY31OP8lBWy3qjnX81KLbpTjEFHBE+xE4AA6im+UEZDkuEX6JBgay4ebB/1OPmdQ3Rv
	1Xiej2G88LweScxcN3lAb2ycLp5SJf75Yah6ikUOVQCbd3w3WlbwTCBKTypAnBU4+QpeNtS1oTq
	fyOP5Y9kYW0n7gka3Ex0yaL4Q0l4+dyED3OlPkpszdoOTTO8xKbNlVOdNc2a
X-Received: by 2002:a05:7301:6181:20b0:38d:5dd4:c83f with SMTP id 5a478bee46e88-38d5dd4c882mr6568333eec.6.1798609291795;
        Tue, 29 Dec 2026 21:41:31 -0800 (PST)
Received: from amd.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm79656863eec.0.2026.12.29.21.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:41:31 -0800 (PST)
From: Priyanka Mani <priyankamani2100@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: rawnand: nandsim: fix leak on malformed module parameters
Date: Wed, 30 Dec 2026 05:41:16 +0000
Message-ID: <d9337fb70a03913dff4b994857dfb6fdbd963b3f.1798608661.git.priyankamani2100@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_214133_716222_8ACA8188 
X-CRM114-Status: GOOD (  13.96  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ns_parse_weakblocks(), ns_parse_weakpages() and ns_parse_gravepages()
add entries to their list while parsing, and leave them there when a
later entry turns out to be invalid or an allocation fails.

When one of them fails, ns_init_module() jumps past the label which
frees that parser's list, so the entries added before the error are
leaked. For example, loading the module with weakblocks=1,2,x fails with
-EINVAL as expected, but kmemleak then reports the entries for blocks 1
and 2 as unreferenced. weakpages and gravepages behave the same way.

Before the commit below, every error path freed all three lists. Jump to
the label which also frees the list of the parser that failed. The lists
are statically initialized, so this is fine even if nothing was added.

Fixes: 73f2b68c51f4 ("mtd: rawnand: nandsim: Manage lists on error in ns_init_module()")
Signed-off-by: Priyanka Mani <priyankamani2100@gmail.com>
---
 drivers/mtd/nand/raw/nandsim.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/nand/raw/nandsim.c b/drivers/mtd/nand/raw/nandsim.c
index e673fcef08d2..f85d8ce9bdf1 100644
--- a/drivers/mtd/nand/raw/nandsim.c
+++ b/drivers/mtd/nand/raw/nandsim.c
@@ -2265,15 +2265,15 @@ static int __init ns_init_module(void)
 
 	ret = ns_parse_weakblocks();
 	if (ret)
-		goto free_ns_struct;
+		goto free_wb_list;
 
 	ret = ns_parse_weakpages();
 	if (ret)
-		goto free_wb_list;
+		goto free_wp_list;
 
 	ret = ns_parse_gravepages();
 	if (ret)
-		goto free_wp_list;
+		goto free_gp_list;
 
 	nand_controller_init(&ns->base);
 	ns->base.ops = &ns_controller_ops;

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
