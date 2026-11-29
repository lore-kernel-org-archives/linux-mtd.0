Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF55606A31C
	for <linux-mtd@archiver.kernel.org>; Sun, 29 Nov 2026 17:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kc8pxP6e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YoDgMpwe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=O4grUraeYGsK9U/JUOutODcCGIB35vhQf6RCcEJ6AZg=; b=Kc8pxP6eP4h/o9/OTgqCv4Z5Ho
	Hp8iDLXLUvv6NfCF2/pNiCyfiAGmtZf/7OUz1GCLHupwV4deHGXxzVSx75KK3ZM2kbi7tuRdfeQWi
	g3hH0HH+HSsMPJ+j0E4lzaCEZLgQ1p58Km4ZLeshv4sWCO+BtoayodW2FeyGDY9WX2HxgTgHcaq+r
	cXNBg+rgjH5CUXUnKmv4H+BJpJ64I1sRJ8gCBWgGSF8mgmfn7uYH+CCBBLLdnl2w8AQ1/y7n3tEC2
	joWSVuFJenWeSR/PPlZiW6E10oxN/9L8IfGJ08Nhd2JT/hJUzTaWMGCLdbP5SBHtlAGSSyA0spJVh
	QbVDwhGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiR9-00000002Hpn-2E4q;
	Sun, 29 Nov 2026 17:11:39 +0000
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiR6-00000002HpT-0DXa
	for linux-mtd@lists.infradead.org;
	Sun, 29 Nov 2026 17:11:37 +0000
Received: by mail-dl1-x1231.google.com with SMTP id a92af1059eb24-15ea896ddc8so15876657c88.0
        for <linux-mtd@lists.infradead.org>; Sun, 29 Nov 2026 09:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795972295; x=1796577095; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BeWy5wErF/Ag+o/GKsDX362UkoQYfi6PRmflFzgss7I=;
        b=YoDgMpwe6uYA9HkuN038zmte8N7jsyPgBwLZhb7su4LHFHg7n1zD/1nUxjpadGDVWR
         PkQoDg9XPtF7O6sWnvI2ruilI+LlnKhL1n4Qwr88R9y8y1ijj+h8zvkvMhTrUZSn1QSj
         jTFmTeebhjK//vhciShnoGYlm1olqIOnICyeUEiP+ghgA/6XkDjpvp22o7za0+vn7R0O
         WmMqfnYfDXWEN/g3BZLk7zoMGo1vmV9SLbTFGiSG/72p4nVtnuujdn1QzLAYmt4PpPPh
         x2kkz6cFL3WRdmLb56Jk+TwCeqjrDRelqPxGU0QmdqW8K6jqdB/PJQDbmgBgDXLQft7E
         f2ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795972295; x=1796577095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BeWy5wErF/Ag+o/GKsDX362UkoQYfi6PRmflFzgss7I=;
        b=1sW0NX3CA7bL2FSJbkzEW8BUztfogMopLehjazsJB2I7LWcTngPaYT4g96fkYddyB/
         Y+TcfT0U43yBOFxe/qUznHLeC7PWLH3WaRey1fKwKqhBVJA35Zj9tcbwPcMAahEmBxxa
         Pr+9zRsMxcEDEuWbbFGKdcAe79X8FzeyjxkWQLIayX95WVuethk+Cq55VOa69kL3mUoz
         MApFoe7HGjy/XsAUchpw+oxC4lLgvtGH/zL99SLC3Mb221yZ0cG8pm+ijkI7kRefYxin
         WoJBQej+E/GoppumYI3Lt5gJOW8ooviWd0Wf610S9zD+8Md7dEKrw1AsoQdVCjve0Nj/
         PEtw==
X-Forwarded-Encrypted: i=1; AL+hErGrOw/CAXE1CUWdK4VNjpBd4AOGlJ3e0o/Rntx8zS8LQZBQRaOd95Z+VkreXvxaokU7kf54yPdruow=@lists.infradead.org
X-Gm-Message-State: APuU4Z8f4o8D/RFvkUoFYr+OilpcDJ/1nrmrUN42BRGhLb05QuMBnoNg
	ieXR3CqnuC5iAPPobF4weSq58bOnwuSHMGgxU6OFI+iEBAIsoV9txifi
X-Gm-Gg: AZFdTZccWUAYXnGvfBF631FmkuNmmAR2La7Bc98/fSjalRk7ppKxdJlv6n+rWhnY2Nh
	Sj2Bt1FooPaQxO4sRDmMS85SabREnDFZpcyUcH8uW+IIq9UThvOqvNi08XZcjfWxRIBaPvYaDbD
	E3BxYBkb3ZCRBf9kiHq9uMllcoHj8HJvD9/b+gd1mTEXUCeXUarCV5GZrpIuAO/c4uup2sX+10T
	oKvSx2+rx0aLEg/xV8kMeIRfpyl+Mw1ioBUPKbRbAdORO2blrQ9UyEe5RdXab6/tXXjqErc34wV
	uV+EyMxI8lT1rQHDB5nRrqoSVcKD+CcPbN8DUpMxFxCPtAOmsaYwb3tHerVOmXHroye8nHPb2JY
	Dwj7eOhcJDDu2nbxzYd4hWA37qky8ZKXLf7X+REz6sPvzAd3eEWdiaxZVdZHwCxl4f+U43h3czA
	EOSZ24KvSbrw5PYrofPP0/T7q/PfeulwSPXtH2DUXJ++wdxkGcfEG9uYl/28dflUifF5rqV8FqP
	gCSLsniNp7z1Ki4CNc7q0fDuhqRQChFk1IPX9cmkogVd8d58O+QKW83F7SVFrKCLURz/mrM5j1h
	+lK0VfcAQMQp3B9iNyt/xDstdzQq0m2/hcks0uQgzaSAuwg=
X-Received: by 2002:a05:7022:3d14:b0:151:6e80:baa9 with SMTP id a92af1059eb24-1b55687f17dmr43344570c88.12.1795972295051;
        Sun, 29 Nov 2026 09:11:35 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm18139277c88.7.2026.11.29.09.11.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:11:34 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Richard Weinberger <richard@nod.at>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: ubi: nvmem: put the nvmem-layout node after the check
Date: Mon, 30 Nov 2026 00:11:28 +0700
Message-Id: <20261129171128.468311-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_091136_124221_4827E5D6 
X-CRM114-Status: GOOD (  11.76  )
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

ubi_nvmem_add() calls of_get_child_by_name() only to see whether the
volume has an "nvmem-layout" node, and never drops the reference it gets.

Put the node right after the check.

Fixes: 3ce485803da1 ("mtd: ubi: provide NVMEM layer over UBI volumes")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/mtd/ubi/nvmem.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/ubi/nvmem.c b/drivers/mtd/ubi/nvmem.c
index 2dade9727cf2..05bf71f66b34 100644
--- a/drivers/mtd/ubi/nvmem.c
+++ b/drivers/mtd/ubi/nvmem.c
@@ -61,6 +61,7 @@ static int ubi_nvmem_reg_read(void *priv, unsigned int from,
 static int ubi_nvmem_add(struct ubi_volume_info *vi)
 {
 	struct device_node *np = dev_of_node(vi->dev);
+	struct device_node *layout;
 	struct nvmem_config config = {};
 	struct ubi_nvmem *unv;
 	int ret;
@@ -68,8 +69,10 @@ static int ubi_nvmem_add(struct ubi_volume_info *vi)
 	if (!np)
 		return 0;
 
-	if (!of_get_child_by_name(np, "nvmem-layout"))
+	layout = of_get_child_by_name(np, "nvmem-layout");
+	if (!layout)
 		return 0;
+	of_node_put(layout);
 
 	if (WARN_ON_ONCE(vi->usable_leb_size <= 0) ||
 	    WARN_ON_ONCE(vi->size <= 0))
-- 
2.25.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
