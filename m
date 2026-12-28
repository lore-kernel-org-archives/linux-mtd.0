Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77C4606A69F
	for <linux-mtd@archiver.kernel.org>; Mon, 28 Dec 2026 15:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FwGXqoCI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glm/vr+M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/+XTCKsXoiH+reWZZvDCgbvqssXEevuRigJO7Yj+X6s=; b=FwGXqoCI29xRPNvY1+B9nbqsGh
	/eV2hrkahbVjkd6t9d4NDdePVt1CDyyxTxF//MS/DxRF595Ugb4REN8NguOqW+2AJ26wmdsHBdv+y
	5G6ybtpgZiBwO1LY/VuwbUJRreECiChV2wzapeBix0Km7GTJbtfmh/qEZZGinjq7psnV5/5fPigi+
	u/Paoo9KXJRT+w4M6dIGnCGrMDB+YQH/kfnqAQ9ljROIZ6LrLugDJ2q9dQ2hMTup94h6ru6+qCbLL
	KKCqRNPRY9uTi0Wjpvm7YC4YyHfSWkkBSl/TlfZVex0BiPaMSXEWYx3u1MZgpGKe4vH56xHqlXb1v
	LURB/79A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiCwe-00000002Wrm-2OoS;
	Mon, 28 Dec 2026 15:47:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiCwb-00000002WrW-427i
	for linux-mtd@lists.infradead.org;
	Mon, 28 Dec 2026 15:47:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B6E18430D9;
	Mon, 28 Dec 2026 15:47:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798472849;
	b=BXVzqZBFU3PzVGUx8fKNcZ7pub/fhGcCus0G92sy8TsYIOBPZP6iPI7ZJYdyaFLCoW4V
	 P/qtGGoWA+ccMfmdtthAxfwG6jQv9pKpUwHPS4sWN5u31mWHNBgxHWXTE3I7f1iO/iG/O
	 q7oBSKX4vEaq8ljUb097FG0RiRrHa98a7AMlDBQC8vSu2gnVdRZg2FZL329XHf1fV5aHP
	 +gIyJEc32U6ruPO6fkihQHn+TlWrX+3oLO0CUKfo1omTwdyMfCYsDLzC0gmmZtdDkLmxT
	 cmBktT434txsKTdclGjTYtCZlzeV91Cg/9r0n/lFV43uxofzsUcBjIEy1f/zjddgVpw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472849;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=yJsH9BJJvlczyQsqQFOjPqYOqX6+Uc/IGB80M2UVUZQ=;
	b=m/Q8dffLiw6ShIR9IsJVQ5ppWKe2UkyoTW2e7VgUoDZHJ1qofdTgsxSEEURcha3SU8ON
	 YmQoWRr7fLYLKio2vqD72I/QY2XL4z/67RW3pHuxOHHGIXh7mPayiXSftuf5vwPMm/YV7
	 N0wacKA1yOGLr25Es3fhe2AJ04GrE5KyYntP74XWtBLAynkG7APql4RmtsRmnwKNjxFL0
	 HscYNWpcAxmzhIGIfzV1Kx8zfHC0SR9BdT+irx6XXRgbwpn567JXctxcmq4Evg3ybk9Ps
	 mc6IBLV2eLw7hvemTKNc6WcAdw7gRb5zIvJM1zkJb0CI/0o5b1vs2ZbxOEKlrk1cyPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1D1FB1F000DB;
	Mon, 28 Dec 2026 15:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472849;
	bh=yJsH9BJJvlczyQsqQFOjPqYOqX6+Uc/IGB80M2UVUZQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=glm/vr+MYQLD65vreKOKpiJSgiCCuDuBaX3ZYaLVuf/iu8uXAhyp1CqyFC+E16KXc
	 7q8hqPqdSUxeGBMJzwqAzqKujr/m7YjwxnsihOLh6KGrMCtsgfA0RFJsSya3c9pxEm
	 Kovuc64t3O01oKE13Oj8MWjwxciW/XDCt7V4AzsgZfnexGROMLz6TfBcaB5hR7Sb97
	 mXGSg7zWknREngKYRZQ8yyZHKnkjV30CLaxx1lO++iM5QXsTWRQa5BxsjyVXIQA49g
	 amx8uJHsRWMPHr2fkJDOUPvs38ou9ah43TiqoYOCbXVRl40b5X2ewmlMvT6wAO0hnV
	 Qxp6aRNEcPSeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A372A583B9;
	Mon, 28 Dec 2026 15:47:28 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Subject: [PATCH 0/3] mtd: parsers: qcom: Accept partition tables with up to
 80 entries
Date: Mon, 28 Dec 2026 09:47:28 -0600
Message-Id: <20261228-mtd-qcomsmem-80-v1-0-2c7aaee8ff16@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAJCEMmsC/yXMTQqDMBBA4avIrB1IBq3Sq4gLTcZ2CvEnoyKId
 29ql9/ivROUo7DCMzsh8i4q05hg8wzcuxtfjOKTgQw9LFGNYfW4uClo4IC1wZIqKv1ge1MVkKo
 58iDHfWzav3XrP+zW3wau6wsP3kvjcwAAAA==
X-Change-ID: 20261228-mtd-qcomsmem-80-52725df1b074
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, linux-mtd@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798472848; l=1428;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=qruqK7JBBlp3+ff7vENxRtRCxW1Yfs70oMdNEYCi5WA=;
 b=bL3mgtssgOJYqUfUPc2PpOD8uyHhWt6euj0EFlyzsRHGfkfB4gSpIOTE3n42W/Tu3p9CI5H7t
 zobKQ0NStuRBwbI4Lsa2Zj0zuo708FXxjhtoa67j9wahDLBe4vJqMfB
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: christophergriffin05@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Inseego FX4200, a 5G router with a Qualcomm SDX72, has 56 partitions
in the version 4 table that the boot loader leaves in SMEM. The parser
stops at 48.

Patch 1 fixes a missing length check that is there without the new
limit. Patches 2 and 3 raise the limit to that of the vendor's driver.

This version is only compile tested. What ran is a backport of patches 1
and 3 to 6.18.68, with the same code changes, on one FX4200, started from
RAM. The parser found all 56 partitions. Two of them, and the first 16 MB
of a third, had the same checksums as under the vendor's system. Nothing
was written to the flash.

Not tested: a table that is too short, which patch 1 refuses, and version
3 tables.

This work was written with Claude, an AI coding assistant, from the
analysis to the text.

---
Christopher Griffin (3):
      mtd: parsers: qcom: Check the length of the partition table
      dt-bindings: mtd: partitions: qcom,smem-part: V4 tables hold 80 entries
      mtd: parsers: qcom: Accept up to 80 partitions

 .../bindings/mtd/partitions/qcom,smem-part.yaml    |  2 +-
 drivers/mtd/parsers/qcomsmempart.c                 | 34 +++++++++-------------
 2 files changed, 14 insertions(+), 22 deletions(-)
---
base-commit: d9b68b04256078f8918d9f6bfeabcc85f98aa83c
change-id: 20261228-mtd-qcomsmem-80-52725df1b074

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
