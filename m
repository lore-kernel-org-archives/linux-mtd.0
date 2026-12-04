Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2365E606A334
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 22:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l2Nb3E0E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/L/8fA3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MlowU/AHTUjdr7T6c1aHglg/1+wR9WsYD242S6w1XPk=; b=l2Nb3E0EouDLqxHlwVkSI3kI1u
	JLMEd/VDSKTbI3GYxfuvnpidfpLUJhqi8R1LCzCchNUXw3urD1e6FN9KD2YxSL4mWgMUQTn+JcGGV
	3NGPEQNHsQU7e/gXxT0qI84xHRCiwlbYJjedmXkDh/+HcMcStcBROwQoIJCvbT+PhFSNtlCe8rUK4
	s4DdL8p+Ed1O3aMlGN16lbkJUiKHfgYcFDNDf8Y322+loB5MPHCjiIyky9z3tDuo6Vm7q+IEBsvmA
	8lnf2/9g2zqPzJQe3tuc2GES3hjHvjaaqlJcRDa185TY38bwD4U+gGQ9f9whVC2bOwkzVS098pN5w
	/30+NqKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZblE-00000001fVL-3SV6;
	Fri, 04 Dec 2026 22:28:12 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZblA-00000001fUT-3npu
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 22:28:10 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-86210f31496so960848a34.2
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 14:28:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423288; x=1797028088; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2gjuRXdRg3Ue47V394WvSlgLvU4ndEdoBTZjHHjsEwA=;
        b=V/L/8fA3DQSdhrJuP1hYnPzvOPh4RxONv/q3Kc+7YpJoTUNEmK6PYqh3kNXqCLz7sB
         lEce8vApxN3yUASaOVfzB71VCEmIwykikhAqXRbDZ9Xssyk+BPXgcvDrqtfoDDflDCuF
         ZcxQNJLeuexQC/Zuu1myrbD1hOBPqIDvYWkTc0rkFCLh9Sa6FqMtV08rqgu0KF51v4F3
         iHGachS/3eIYuNF1QGjLA5ZPZCMtsE7UiVgGEUXmqJn7TCMb2gxCi7+yqRAMt1Yzwkh3
         /SFV59PJPuXs5b7QcjSs0M9/FPrE4idt0c5E4ZD2P/kM6QeKs/r6v2SqC9/WOxn5sFri
         Fnsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423288; x=1797028088;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2gjuRXdRg3Ue47V394WvSlgLvU4ndEdoBTZjHHjsEwA=;
        b=Su8uR7tb4HGx9tZscNYGrb++IsWJEqj9YkvgKvK54tlglPqlpZ8vlQvzgvECiRXrAf
         jRCQWDZbylnPbb9K2xHMT3p0q/k+5XFF02bQnjzIBIHmr8OQdFw83+svxscJy7gb7VoE
         G2uIMI6TA3Zx4OsdNjRg4e7zaOS3e8iZiMnV6qG9zP6+V1ts6IKtK+9i87CC8Ok4BJPp
         ZZwwKPnyC72eCuQXJrbf6EX5KqC70MHhYwj9tBXi0bguvQ2kyOCyJAcDu0YmnUBvTCMF
         L29DdsSKEDFCY3uyB4zxBrjK+3V7FMAL6r93RY3fenWFbqmqV/NjHsCpvk3WsL8+KBxE
         tBWw==
X-Gm-Message-State: APuU4Z+ksuDIqvWSuLdgxUP+Hb97LpGTU/u5AB9SQZd4/qdVlPPsWfju
	5K9sZF22XSF0VPPbi/BZZNSS43WsO4TBesDEFYtk1FNOI1mZzMVQ/uMH
X-Gm-Gg: AZFdTZe8OK8sXQfDzg6OAuMDUrxmxLYZQXtsKqMXfM8z/FaTnzNTlRObw6WvfmgZWuN
	jxS8s2bMTSfOFN5DPbyWz8MrMj0yzXEulz2buTnj/s9vkh6d2JJ/MFzd3mD+EXyRbz29nk8k25L
	HAhfEeeWY5lh4B/Jjx8yaWq9Sv3ANBkaMrPeIgi/VL2d2cz8U3UsF8o4oBLL76S36d+kEOhOvUs
	a9yQOf1inl+KOFKxua8cDK0Zi9r82lTm3LyvqLV0b2LNp57Oa9BQwJE7f9QUVFBZPAnNgRQyzgm
	8Lk4df2mjg1TPRnV9MxZU42S4IfUNxJjriEkbNuPAfjw1Pk2j/BbIu0P6V8j2mqk025OWWmPBQQ
	aLrMON0gLWcx3h2ADSogCFnX+7SMhypxzj7hgKqIYof8AKj164+PJthTt+IBWQSldITrB8Lrxz2
	B2s5KXITwCZVAziASbdLggVE+Aa567nVU6OPCX8E4g7khDiLtTbe+di124yB9A0zy4WJRvomueh
	ntTk2xTHVw6RfA9OovIflZYvGOfmw3ThXNcH6zMbYrBoGygbXHucBrb9+CmhNH25YQu1Aw8yeie
	drOwRjk+91G3UJF9f30bIiVempDBGC6zohJidUSJAAAyEDGJjsQ8QAYudm2ihBP1uMVM14x9m9/
	DDRXI+ndHovRtLbocqsONbDVBnLUS1uVr8SPiL/kXwf389H/lU2/pVf/ehy8G2IGv0+kvn/zqAN
	TanSi4qJ5KkMDLE57lSi+7cCkgjWRhjDyZHe+T7B8nJSVPy0xUV3WtZBwB3l/uh1R7dGxzRPWyy
	4ks
X-Received: by 2002:a05:6830:912:b0:863:f35e:bf85 with SMTP id 46e09a7af769-863f8993cc9mr3831507a34.8.1796423287656;
        Fri, 04 Dec 2026 14:28:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f815f24dsm3380060a34.3.2026.12.04.14.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:28:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/2] mtd: rawnand: serialize OTP and BBT recovery
 operations
Date: Fri, 04 Dec 2026 15:28:00 -0700
Message-Id: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XRQW7DIBAF0KtErEs1gI1pVr1H1QXGgzNtDCkQt
 1XkuxcnXVhdpRKbLw3vo+HCMibCzPa7C0s4U6YYamgedswdbBiR01AzkyC1EGB4PvcTFZ7sZ7B
 h4PGEyZZ6iR+je6cw8llwYaE3Hjujh4ZV6ZTQ09e15eX1livzhq6s9DpxoFxi+r4+Yxbr3P8a6
 wHe6hYEeNd60z+Pk6Xjo4sTWxtnuTGlvM+U1QQFvTO68+C6v6bamvo+U1XTDap7apSSXqqtudx
 Wk/DjXP+h/O5rWX4AwgHGq6UBAAA=
X-Change-ID: 20261108-submit-rawnand-operation-locking-v1-1a0b8fe786d4
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Kyle Roeschley <kyle.roeschley@ni.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_142809_028524_5661965F 
X-CRM114-Status: GOOD (  10.10  )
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

Macronix OTP reads and writes switch the chip into a special mode.
Another NAND operation can reach the chip before it leaves that mode.
Run OTP callbacks under the same chip and controller locks as normal
I/O, including the wait for a suspended chip to resume.

Bad-block table recovery also issues NAND commands outside the normal
read/write wrappers. Take the same locks when writing a bad-block marker
after a table write or erase fails.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v4:
- Rebase on the accepted Macronix OTP error fix and drop the external
  prerequisite.
- Link to v3: https://patch.msgid.link/20261126-submit-rawnand-operation-locking-v1-v3-0-cd3794332f23@gmail.com

Changes in v3:
- Run raw NAND OTP callbacks under core-managed chip/controller locking
  and resume handling; keep target selection in the device-specific
  callbacks.
- Keep helper visibility changes with the BBT recovery patch that uses
  them.
- Link to v2: https://patch.msgid.link/20261122-submit-rawnand-operation-locking-v1-v2-0-030bc867f0c7@gmail.com

Changes in v2:
- Rebase on nand/next after the BBT logging change.
- Apply the Macronix locking change on top of the posted OTP error
  propagation fix; both touch the OTP cleanup path.
- Link to v1: https://patch.msgid.link/20261108-submit-rawnand-operation-locking-v1-v1-0-565010fc5f8b@gmail.com

---
James Hilliard (2):
      mtd: rawnand: serialize OTP operations in the core
      mtd: rawnand: serialize bad-block marker writes during BBT recovery

 drivers/mtd/nand/raw/internals.h     |   2 +
 drivers/mtd/nand/raw/nand_base.c     | 110 ++++++++++++++++++++++++++++++++++-
 drivers/mtd/nand/raw/nand_bbt.c      |   2 +
 drivers/mtd/nand/raw/nand_macronix.c |  32 +++++-----
 include/linux/mtd/rawnand.h          |  24 ++++++++
 5 files changed, 151 insertions(+), 19 deletions(-)
---
base-commit: dab547f4666f6649360053a95104b8c4480f46a8
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git nand/next
change-id: 20261108-submit-rawnand-operation-locking-v1-1a0b8fe786d4

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
