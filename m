Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E81606A339
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 22:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2noc8RCh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jgAFDJdS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vxfAt4cLWc//8TvfeUFj+QeowVgqxb4CxSjpdlw8s/Y=; b=2noc8RCh2SBSVJBdOKeWoG6N5j
	ejtWTVEnHTFW0KFpPJ8Bd41QLfQ7IyU1z6QtCGtjX4Cxdy6AtiDzrFn69DfrEZnXu4GtdWPJS7smk
	NSYOmDLgoNhJSkwQZYq2ByMAFyVBQLLW1JOqa8R4Pee8BEpwKf/QasdXayRYdgL3MSx8NgVo4Wujl
	9gulHji+MCwXwHHywoPGNQzYPlUWnuHpPEZ45kQmeOdAqS9NR6KgzpnZJ9kPL0OLXBfvd/352Osuj
	NFXPkMy4tSbU63Cc88XvwZ/dY8krdTaXeMk9+w5NTQbQUsmvJfk4Qd6B6lh7iw5pZnIOBlsRnJTjm
	Bq246Pzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZblw-00000001ffA-3fuM;
	Fri, 04 Dec 2026 22:28:56 +0000
Received: from mail-ot1-x329.google.com ([2607:f8b0:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZblu-00000001feI-1Nf3
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 22:28:55 +0000
Received: by mail-ot1-x329.google.com with SMTP id 46e09a7af769-86156cf8a7eso1927643a34.1
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 14:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423333; x=1797028133; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nuIGcyxmSpNXOHo2KMHjzufZDILVm9+cs2o1aI45GKw=;
        b=jgAFDJdS4SPMu9dfygaJkgEQk/eRBl1G7Yj/5iqXl+KZqRgWhkOxk9ZmhuRu+hF9nh
         mIvzjfu5hdN92oKGvulp9zN+wIlnpUKHjpugev3Id+T54yYSLGp8+ZcwiyiNYMJUgku7
         DnmbXGWWYfPPKOs2D+SDX6M+k0aEkVwkXfSJ1XCPiV+Yfe7GoB+TQ9W8WSXtemfWxL8n
         eOFf5cgsdQJRc729ec43AnZEfsStSVFYguVW24V1fgkeGHyOMg5itzT2APOEqIHgodWR
         8ATGlDKSqCWdzuATG7A8MUkR/KhmYZHgvPvSWG/Uc6rRxOr7LgOWqXAt9eJf7iUoZOvi
         NrXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423333; x=1797028133;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nuIGcyxmSpNXOHo2KMHjzufZDILVm9+cs2o1aI45GKw=;
        b=rlqEacp8nYe3Kr++9g+cTSzch5+uQAmBVXTl8KhrxM634nxJnfaNtpk0CAzPtu1EgL
         hXeDIHVYyBIT8yiLtPkuMGqvfIW1afHuFLdkIr5PN2/1ebYTowmR7iBtG6wm8OHsr+eq
         cc8WwDd4Ciunu9hMjv1R9dOcD02vOr6keHJbIFqUZ+6geOblNt7+98+6/s+5Zw3ZhOlI
         EsgWKtBBLNBtP0qO19GE085dSiMZgRwDfN7N7VYwkEG2VZ7sMvwBFPuD0xWYoaITfBmT
         JiSk5xJ41az0YnAMJMsvIxdE4pexxgQHIdcAadS0ABGtoHqe9rPbbHMI9yZ4ZyqaHSao
         YroA==
X-Gm-Message-State: APuU4Z/GyG99tlG0qS7V8VOie5+csOgDonvrbM50mulyDzjNkDAbHv9Z
	rS7FefFasCL2Muvo48XEUJUUgKUTRsFpELRiR/jeNoCsabszXMGEg66v
X-Gm-Gg: AZFdTZdX74tIiRjixLFKcLKdFmLa4pwPuwqzMm04wRKYC9Kl+i1CsWoHA8oQzR8lHZx
	Vj+I0gPqjDMSoIiDzrt2Zs0PpbopHeOaPmo1Y3WjFdfATKmvMoWV3R63yo4Yeo5rsYcaYrkb3mU
	A+ZjGDnNf5OFYWn9mVJCjXRBzX2ud5Ddv64MIsKfGAHKJhbh2BD+24w/YLEXoGeZuDfkAS3tMJE
	C6KVvDQ7/dqv99I/lrQ+t8y9BF7YL2voDmKLGNePh3LIfkO1eYzpfV/vr9wIKnGS28tfj3D3UWA
	09Ivj/Q1gUih/lEjCpO7Fay0DRsc3m+93PE65dQoOrPTKEf6SxG6MCmQs8qh7rLYvxa6rhnnE8A
	LuSepFrb4cs/Od8MUn2vraEeoGXQ5tbN+BRgD0/Eii0QVmbRDLhjcrFgV5QuDWV5DivuRtgZREG
	3OvE3ZlhyDHqt0PTNEH5WHqix42I6ePY3MkbACJXtXj2sWkisAG49S6twXTXLoninrIB7ivyUpc
	ZW35o3JOX/OOLK4oBSDnT6f1WPGVRRXCk7BfCEPw5JP4OEC183t7J4EwpkvQm+6i2iqM3YUr3DD
	3N1tVReOSdhEaHh6X1vKPaxaj96++dB9QE6qCAVwtgqVPPLB1zVzlB5ruhEQM8iFLliF0shljX5
	+8nXMLANzsHg5jeIwSkj/NBl0N8ELruNCUoYAAL1MSX6mXz4JdD91OjDNW/4T+tsdIEX2Pmn2Rx
	GpYHQUv8sBTpm7FoZ1W0aGwQ4BKWV76DaywTrzBnsR636oiWzZzJFaxA==
X-Received: by 2002:a05:6820:81ca:b0:71a:f4ed:7022 with SMTP id 006d021491bc7-71bdf734545mr4953162eaf.52.1796423333147;
        Fri, 04 Dec 2026 14:28:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f815f267sm3422501a34.2.2026.12.04.14.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:28:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 15:28:36 -0700
Subject: [PATCH v3] mtd: leave the device type unset when naming fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-submit-mtd-devname-retry-v1-v3-1-fdde839e3d32@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOuw4CIRAF0F8x1I4u4D608j+MBY/BxQhrAInG7
 L8L2lhqwhQXhpP7JBGDxUh2iycJmG20ky+BLxdEjcKfEKwumbCGdZQ2A8SbdDaBSxo0Zi8cQsA
 UHpApcNMryVAPzcBJEa4Bjb2/9cPxk8v3M6pUybohRUSQQXg11quirut4vKf6PNqYpvB4t8u0M
 r8VKYeC6HrDOVPtRuv9yQl7WanJkVoksz8sVqxma9q+k0q11Hxb8zy/AN3Df0ZDAQAA
X-Change-ID: 20261108-submit-mtd-devname-retry-v1-3f7cb2ed8083
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Jens Axboe <axboe@kernel.dk>, Jan Kara <jack@suse.cz>, 
 Edward Adam Davis <eadavis@qq.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_142854_376863_17D0D894 
X-CRM114-Status: GOOD (  13.62  )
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

add_mtd_device() uses dev.type to reject a second registration of the
same MTD. It sets that field before dev_set_name(), but the failure path
for the name allocation leaves it set even though no device was
registered. Retrying registration then warns and fails with -EEXIST.

Set the type only after naming succeeds. The later registration error
paths already clear it before releasing the device.

Fixes: 6697dae1e2da ("mtd: capture device name setting failure when adding mtd")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Rebase on mtd/next after the partition-node lookup change.
- Link to v2: https://patch.msgid.link/20261108-submit-mtd-devname-retry-v1-v2-1-09f576bcc51f@gmail.com

Changes in v2:
- Correct the Fixes tag to identify the commit that added the
  device-name allocation error path.
- Link to v1: https://patch.msgid.link/20261108-submit-mtd-devname-retry-v1-v1-1-a67f332c54dd@gmail.com
---
 drivers/mtd/mtdcore.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index 0d041892e173..50f63a86de49 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -790,12 +790,12 @@ int add_mtd_device(struct mtd_info *mtd)
 	/* Caller should have set dev.parent to match the
 	 * physical device, if appropriate.
 	 */
-	mtd->dev.type = &mtd_devtype;
 	mtd->dev.class = &mtd_class;
 	mtd->dev.devt = MTD_DEVT(i);
 	error = dev_set_name(&mtd->dev, "mtd%d", i);
 	if (error)
 		goto fail_devname;
+	mtd->dev.type = &mtd_devtype;
 	dev_set_drvdata(&mtd->dev, mtd);
 	mtd_set_of_node(mtd, mtd_find_of_node(mtd));
 	error = device_register(&mtd->dev);

---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261108-submit-mtd-devname-retry-v1-3f7cb2ed8083

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
