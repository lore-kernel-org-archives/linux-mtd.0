Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0116A606A33F
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 19:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z52hXBzn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oa9vaauB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dhWw+aFNAjnPG6RQTj/zY+3Hm4lef1yfn2RIhksVuGI=; b=Z52hXBznLToqof6AKHdXZQ3bMD
	BqcwTfWyZm+R1YOMcIcFtDSc5mXVoe9duvy7fp70O3HGQM0H4gAI5R3A8HaGpnvKZqsoYSKcl/8B4
	m0rUDV/HC8FBeM1lW+E7qi0MiTVnDddFw87lr2I1amqYDSbJSEop4h6u3+gLD84U1vh9Vf0MOnz/d
	x4tpgfQCV3t/XJXzIwQ/WMuVmale7CwU18ABUP131KrFXWlBkefMEARQm+mpKi7PvJacYULFCs24A
	DNdZMGQ2HGJ+2hq+fkg959gszU4EU6fLiuxaEcYWju+wxTi6lACPJMyHcFbcRRF9Svgo8UMyWRYTV
	fT3C1BXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNSA-0000000DAQo-49g6;
	Wed, 09 Dec 2026 19:35:50 +0000
Received: from mail-ot1-x329.google.com ([2607:f8b0:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNS8-0000000DAP8-10ff
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 19:35:49 +0000
Received: by mail-ot1-x329.google.com with SMTP id 46e09a7af769-85a5455bd3cso704029a34.3
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 11:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844947; x=1797449747; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JPC0/alPjskYJree2cULHfpEiHwR07N3BJcZzIKJqVk=;
        b=Oa9vaauBOQwt7LJUIK9ZplJhXDdYtJ4nb5kS8wubB2Z+B2L/KNRHSUWbRCjhKuFDmr
         Ae0vjSbRN0fBcMtb0Kea5hU3B+cAd9I1OMLMhrDkgDJKrGRA9T3+m+RulpOASPDreQRr
         wk1Gh3XliM+YmMhBDX1d1QbvuIXr6CoqHloDGUmyyUQK7upePrHLv5NPqsT1taZpYEgU
         l7n1wAv87Lq/XaZJmYtWT/TnZ/JUWA4xNmN3Kog82IAyXY7PjwPFRL405BU9clwAWBmy
         WaU3vnxAkOi8qkADMWzxvIWOYsWAC2aXo9T+qeSI+JVPNkmc2eoIBQtHw3R+DZjvvFef
         2WVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844947; x=1797449747;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JPC0/alPjskYJree2cULHfpEiHwR07N3BJcZzIKJqVk=;
        b=TREnIyrVjb5mrP85LaMHyBnWnkuj0xRpKG8/wZROjXB0uaaZHJ8OBaA4BLmSs3Gc3f
         y2524pILh/PsAwqDasroZcIbgxXVUl+KAG+454y5W3//F8Syu4bDX6XjcV9h31dcM6Nv
         XxjnzrLP8WZ0leJj4xlccB4PZSmbQ5eoDi6RllDy9QAwC3tfKg/I57iuXVTAwc/VJvKE
         TQa6H/EWeByKstZfJIV08I3EOIiLdM24XHRQaxUIuck1eE5vlHSy+e2sB8btSo6ZSuDt
         xjxHFxqRUbcIq+KziTIKMIBdpONFc3uTAd34sJtVAMQqgOoxd+SK630p+XgvLnuq9jHH
         TM4Q==
X-Gm-Message-State: APuU4Z/Ms3bwX7NhlYNlZak9cWFD0pmY1yoiT2OczG8v41TJ8A0kAlJj
	a49EwZQYMQnz2kY4ievfNsBL7IjktKdYJF093Pc6Z29hGJIlx94Hq2GN
X-Gm-Gg: AZFdTZd8l5tS6R1NJueY8zBfJuWeLubpavKxRsH85uTPMs5/Ua3NGKe8r0EFlpyUAl4
	e6zIXZXYcH4ZyiYpwvgXySj5gMy1M5IN4E/Iw0pYZtJUcshnIaWlXxGr8Cb7GU9l2n3B5r6ATuB
	rZJMT7Luw90yve/JtoGtNZbaPfKF+FwUc3ROJq/P+//zhAb1f25KouU2ufvnNFCvsdSRJvOpEST
	hUtF18d71bWMqVabbqITfbJCCQKc0kg3+ukuOJOa2IpiLwjI3oBAMd/6GvJqRnqPZUUhM8jlb4/
	OlFxi/w25raC+um08zV7aUVnkKGUk+6ttYQWkzHcDOHmJSqoLgUnjkkEVVxDnB1y+DxcfHJHwu4
	Zg9PAL/IDLrE2OZUvXtUKu9/EejsVCNvdzi++B5xRTJ5LngIitHTNZTGpGXgYJmPbk4+0zWF0a8
	PKx6hF9XwMWIvXyg/BQX7xwt21TyxI0BybwqqRiLsK5kM0iSwGHrnNQ+nibXtZ5AdVjJIrimagX
	WsAxZVNQoWGRIdThejcnEuty85Ja0KttGi2sRWAwH6f/1hiwmjrV/0sV/A8oO53TPcKOcvO2/ev
	II/DcVSrXj5/BcdK4wXywG8fVRmZciVJcGIHmH+BxvUyA6TgSh4e5oAIEuKu4A0Ugd5p8np0ZFI
	opj5SHFKekL2gONBRm0tJn7PYFeXlTT7PGErJZNk9pewkvDULAq6b+T+0POa2GuOvUjA5Fax1+L
	VS1DoutaJw5CivebTj1H6XAKgE49lUuh1jKNZWE9r98WV38eXmAXOpkeP04/hvCkWFtO/7NKnqu
	ZE=
X-Received: by 2002:a05:6830:44a0:b0:862:af57:790 with SMTP id 46e09a7af769-8643c40ab5emr2917982a34.16.1796844946966;
        Wed, 09 Dec 2026 11:35:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v6 0/5] mtd: keep data and OOB aligned across ioctl chunks
Date: Wed, 09 Dec 2026 12:35:36 -0700
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43PwU7EIBAG4FfZcBYFBij15HsYD0Bpi1q6AbZZs
 +m7C+vBppduAodhJt/83FBy0buEXk83FN3ik59DKeTTCdlRh8Fh35UaMcIkpUTidDGTz3jKXel
 HfNZlxI6X8OXDgBeKpVQSpCHG2Q4V5Rxd76/3De8ff3UhPp3Nla0TRieHTdTBjvWpyC/1BnfNt
 T36lOf4c0+40Mo8HqYcglnbgCYggBr7Nkzafz/beUI1zMK2njr2WPEUKNurFrjRcu/Bv8cIP/a
 g5utBtkJp6VS39/jWe+C/vHjCMLANV00Hau+Jrdcee6J4xpJecMUYaejWW9f1F4tE0Jg/AgAA
X-Change-ID: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_113548_297070_AB942E55 
X-CRM114-Status: GOOD (  16.34  )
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

MEMREAD and MEMWRITE transfer the data and spare bytes of a request in
chunks. This series fixes the places where the spare bytes can end up
on the wrong pages, be returned twice or be rejected, in mtdchar and in
concatenated devices.

Patches 1-2 make a concatenated device pass each member only the spare
bytes of its own pages, and keep the ECC statistics of every member it
reads.

Patch 3 rejects a request whose spare bytes run past the end of the
device before transferring anything. Patch 4 stops the spare bytes of
each intermediate MEMREAD chunk at its last data page, and patch 5
advances OOB-only requests by the pages whose spare areas they
transferred.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v6:
- Add two concat fixes: pass each member only the spare bytes of its
  own pages, and keep the ECC statistics of every member read.
- Add patch 3 to check the spare bytes of the whole request before
  transferring anything, following Sashiko's review of v5.
- Drop the zero-spare-byte guard from patch 5; patch 3 rejects such
  requests before the loop.
- Change the cover subject prefix from "mtdchar:" to "mtd:".
- Link to v5: https://patch.msgid.link/20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com

Changes in v5:
- Limit the series to the two failures reachable with in-tree drivers.
  Patch 1 is the v1 change that stops the spare bytes of intermediate
  MEMREAD chunks at their last data page. Patch 2 advances OOB-only
  requests by the pages they transferred.
- Drop all other patches and the DiskOnChip G3 and OneNAND
  prerequisites.
- Link to v4: https://patch.msgid.link/20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com

Changes in v4:
- Check the whole data and OOB range, including each concat member,
  before splitting a request. Use the backing page column for unaligned
  partitions.
- Use the DiskOnChip G3 write validator before programming any prefix;
  keep the native DiskOnChip and OneNAND OOB fixes in separate series.
- Keep the OOB buffer on later data chunks of a combined MEMWRITE so
  DiskOnChip G3 cannot use a spare area staged by an earlier request.
- Check each member's writability, NAND subpage alignment and known raw
  write restrictions on OneNAND, raw NAND and SPI-NAND. Limit OOB-only
  writes to one page on devices that require it.
- Use each backing member's geometry even on data-only continuations.
- Keep MEMREAD's returned start tied to main data. After a short read,
  resume the remaining stream at its own offset. If both streams remain,
  require a common restart address.
- Return a concat member's short write to the caller before advancing.
  Stop a mixed write if a retry would program the same page again.
- Preserve ECC errors across clean MEMREAD chunks.
- Link to v3: https://patch.msgid.link/20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com

Changes in v3:
- Rebase on mtd/next and preserve the per-chunk MEMREAD statistics
  initialization in patch 4.
- Link to v2: https://patch.msgid.link/20261108-submit-mtdchar-page-chunking-v1-v2-0-838cf8934ba6@gmail.com

Changes in v2:
- Add a fourth patch to finish requests whose OOB extends past the data,
  following Sashiko's review of patch 3.
- Switch to OOB-only operations once the data runs out, including when
  the original non-NULL data buffer has zero remaining length.
- Advance beyond the final data page when OOB was consumed there, and
  keep raw-NAND OOB-only writes to one page per backend operation.
- Link to v1: https://patch.msgid.link/20261106-submit-mtdchar-page-chunking-v1-v1-0-2973a03531bc@gmail.com

---
James Hilliard (5):
      mtd: concat: pass each member only the spare bytes of its own pages
      mtd: concat: keep the ECC statistics of every member read
      mtdchar: reject OOB requests that run past the end of the device
      mtdchar: bound OOB reads to the data in intermediate chunks
      mtdchar: advance OOB-only requests past the pages they transfer

 drivers/mtd/mtdchar.c   | 57 +++++++++++++++++++++++++++++++++++++++++++------
 drivers/mtd/mtdconcat.c | 34 ++++++++++++++++++++++++++++-
 2 files changed, 84 insertions(+), 7 deletions(-)
---
base-commit: 921ae7b784ed3ffc2960c6d84c6f06e88f068780
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
