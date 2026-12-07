Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55621606A31F
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 14:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cCN1i05K;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=PknQ5OZh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Cc:To:From:Mime-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Jp55HW7LeHxe9Uefn+zA7ombp2+mlvhAch3h2kBsuus=; b=cCN1i05KtOzgS6Xh6ULnXiRYyG
	zms4oNs/k0oNCYp3boILISn5CuC6lC+xyVzEWwEVeLdRtgYi4Qqykwvq68X+PVmM0s1vLqI9eEGc2
	yANXxwi7ZDq265ei9mZ5EKtgcwhlwE+PIrDKQTNkvStxc3ev9JPARmA5LEhT2VTjYZ35rEDkWhf7y
	rO6heBaYJjngYurWxk5StXgJ1ItTHjWfUG2hbvUfHSPZer/SPetOQprHOc0d5Jbvi/4HEAEnEC/cg
	ortn03nfw8yGxJN0MoCtGUNQKF34dcrBFHojUXhiNvs8o9OqWeaP3w7WWXqgX/FaENhID0S8LSqZl
	tKgR3dAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZmK-000000060MC-2CC8;
	Mon, 07 Dec 2026 14:33:20 +0000
Received: from mxhk.zte.com.cn ([160.30.148.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZmH-000000060IR-0l0P
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 14:33:19 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jjl252Dh1z5BNRx;
	Mon, 07 Dec 2026 22:33:01 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796653981;
	bh=uP5SBA6Nlt63+63TAVVJFhJ8iMYE/+dGMucxWvnywHE=;
	h=Date:From:To:Cc:Subject;
	b=PknQ5OZh79vmKxOBp+w1zy5GKBdxAprqGLhTR+9Bv89vHI6yCD8f18Ogwfvo8a1Nm
	 GhWahj0K17dy83kaAuxMV8eH+Nhop+PC9IMDQh5vrikP+2Go2styFHEFyfRClUWe8N
	 7bXhMz1AyC6g/Gh16natxwKicuj359Ttj/V6xrg9AT3IEtSAC0KLHJS/lxrbdsDHjS
	 IDC5SSmqcMvVREqm99Z/fRc3qJEwaNfXWhczuBx+WV6/NK9qufpilxpkRr3OfkK+YC
	 Q4sC2LAZqKqUT7D1zpQTkFEf58MgtYwtIe/fycPxtgc3eUWT8Ug0Jxq3Az0VeJFSc0
	 Fjd0uWEh+94PA==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl1.zte.com.cn with SMTP id 6B7EWtjj007699;
	Mon, 7 Dec 2026 22:32:55 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 7 Dec 2026 22:32:58 +0800 (CST)
X-Zmail-TransId: 2afc6b16c39acd0-0a1d1
X-Mailer: Zmail v1.0
Message-ID: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn>
Date: Mon, 7 Dec 2026 22:32:58 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
        <linux-mtd@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>,
        <linusw@kernel.org>, <pengpeng@iscas.ac.cn>, <fthain@linux-m68k.org>
Subject: =?UTF-8?B?W1BBVENIIDAvNF0gbXRkOiBmaXggU1NGREMgcHJvYmluZyBhbmQgQUZTL1JlZEJvb3QgcGFydGl0aW9uIHBhcnNpbmc=?=
X-MAIL: mse-fl1.zte.com.cn 6B7EWtjj007699
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Mon, 07 Dec 2026 22:33:01 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B16C39D.000/4jjl252Dh1z5BNRx
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_063317_425436_22E66B08 
X-CRM114-Status: UNSURE (   8.67  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes four independent issues in the MTD card-probing and
partition-parsing code.  Each change is self-contained and can be
applied in any order; there are no dependencies between the patches.

Patch 1 restores the bad-block check in the SSFDC CIS probe.  The
negation was lost when the direct block_isbad callback was replaced by
the mtd_block_isbad() wrapper, so the CIS was only read from blocks
reported bad and a healthy card never attached.

Patch 2 rejects an AFS v1 image name that fills the 16-byte field
without a NUL terminator.  The existing bound can never trigger, so
kstrdup() reads past the image information structure.

Patch 3 stops the AFS parser from counting hidden SIB entries as
partitions.  Such an entry is returned with a NULL name, and the core
then aborts the whole registration with -ENOMEM.

Patch 4 reports no partitions for an empty RedBoot FIS table instead of
dereferencing the empty image list when
CONFIG_MTD_REDBOOT_PARTS_UNALLOCATED is enabled.

Testing: each change was exercised on next-20261130 in a QEMU/TCG guest
with a RAM-backed MTD device, against an unpatched and a patched kernel;
the individual patches give the observed values and the test setup.  The
series applies to 253f86660c1f.

Shao Mingyin (4):
  mtd: ssfdc: fix inverted bad block check when probing the CIS
  mtd: afs: reject unterminated v1 image names
  mtd: afs: don't count hidden SIB entries as partitions
  mtd: parsers: redboot: avoid NULL dereference for an empty FIS table

 drivers/mtd/parsers/afs.c     | 13 ++++++++++---
 drivers/mtd/parsers/redboot.c | 10 ++++++++++
 drivers/mtd/ssfdc.c           |  2 +-
 3 files changed, 21 insertions(+), 4 deletions(-)

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
