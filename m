Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F5C606A698
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 10:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JssYej9H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=58WTMW5Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Cc:To:From:Mime-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rJUe1oJDnXndDfBmEYyf4ODNCzNoWWQBxokn55QTSqs=; b=JssYej9HUBwULxEUsVPLpOEood
	CY/M+IDp8inXmOybGo+sHZmCKhKqNB/F8mR/AwASUETw/Q1ZqOKr7GWt0Kb99WjwHOL0Y0ooxuhUf
	b15U0jhxe1eCdfurscQLJI+K7Rv3nf0l12nlh1g/1zmra5rRplxpx0HRVDhh+xzT8qQA+fYK2LA36
	8S1KoAX4W3gt9gWuMbiGY4+igj2FoKiI5yKYhmpNyxc+fQU10SfWfzsWPlzk1zBxJ/nZWUwLLiTjK
	jhSwtkw8PJEV4LvlRUJSfJqPyvnE+LKxCXySMXXJug557eyjNFJUBwgm2lVVbXJBdk9wsTJ6NAZ3t
	1ZCZpZEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmIl-0000000DOW3-1Ams;
	Wed, 16 Dec 2026 10:32:03 +0000
Received: from mxct.zte.com.cn ([183.62.165.209])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmIh-0000000DOS0-2NOi
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 10:32:01 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jq9FY10LKz4x5TB;
	Wed, 16 Dec 2026 18:31:45 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797417105;
	bh=CS4bLJ2YRPyHZqM0pKOuIe7a0T99N7hwrRLmsmvMZv8=;
	h=Date:From:To:Cc:Subject;
	b=58WTMW5QliqHdjs2j6Db8R4riqLPXtMX74rEE/glgglrBa0q4tD/y6yIk25eSGv9p
	 J7gGaiIsNstuzkJUYlaByqaGLkn1l9j+72mdeHUz6sbIEFbEMwHOplYK9V17ZXgkbt
	 29EKfkVA/xTg05LU5/FdMQ9Z808LYRCgLX5ROzeN8oUuTGSCg0dXy9X+iK3YQ9gMKT
	 0zkyPmOXX6eUJstxNlsPr2d0hAgoRvXk8v3fZaio8EO2FVzhJtyhMxpCw6IIV5WeVc
	 txncr6vmkPFYqi0jO1AGHYnQttukvIlltwe92wXpjxKM8DXoMk1e4Yl5jdvAfIAkT6
	 k1xhHx8oobP4w==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6BGAVdXc066317;
	Wed, 16 Dec 2026 18:31:39 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 16 Dec 2026 18:31:42 +0800 (CST)
X-Zmail-TransId: 2afa6b22688e8e1-f1c37
X-Mailer: Zmail v1.0
Message-ID: <20261216183142377rviBoO8N43bMK7K0jQ0Cw@zte.com.cn>
Date: Wed, 16 Dec 2026 18:31:42 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
        <linux-mtd@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIDAvM10gbXRkOiBmaXggZGF0YSBjb3JydXB0aW9uIGluIHBzdG9yZSwgbXRkc3dhcCwgYW5kIHJhd25hbmQ=?=
X-MAIL: mse-fl1.zte.com.cn 6BGAVdXc066317
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 16 Dec 2026 18:31:45 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B226891.000/4jq9FY10LKz4x5TB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_023159_759438_98D53ACE 
X-CRM114-Status: UNSURE (   7.22  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes three independent data-integrity issues in different
MTD paths: pstore writeback on device removal, mtdswap discard handling,
and the raw NAND software ECC read path.  The patches are self-contained
and can be applied in any order; there are no dependencies between them.

Patch 1 fixes mtdpstore_flush_removed_do(), which writes each retained
zone from the start of the cached eraseblock instead of its own offset,
overwriting the records after the first zone and writing past the
eraseblock for a partial tail zone.  It was tested on next-20261130
(253f86660c1f); drivers/mtd/mtdpstore.c is unchanged in next-20261204.

Patch 2 applies the emulated swap header page shift to mtdswap_discard(),
so discarding a page releases the intended page mapping instead of the
following page's mapping.  Discarding a range starting at page 0 drops
the header page from the range.

Patch 3 propagates errors from chip->ecc.read_page_raw() in
nand_read_page_swecc().  Without this check a failed raw read can leave
the bounce buffer and OOB holding the previous page, whose ECC is still
valid, and return that stale data as a successful read.

Testing: each patch was exercised on an x86_64 QEMU guest against
unpatched and patched kernels; the individual patches give the test
setup and observed results.  The series applies to next-20261204
(29beb21c21ad).

Shao Mingyin (3):
  mtd: mtdpstore: preserve retained records when flushing removals
  mtd: mtdswap: account for the swap header page when discarding
  mtd: rawnand: propagate raw page read failures in nand_read_page_swecc()

 drivers/mtd/mtdpstore.c          | 7 ++++---
 drivers/mtd/mtdswap.c            | 8 ++++++++
 drivers/mtd/nand/raw/nand_base.c | 4 +++-
 3 files changed, 15 insertions(+), 4 deletions(-)

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
