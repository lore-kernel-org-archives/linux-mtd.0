Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEC6606A32F
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 07:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=38BdsdS2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcVpSYcw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3rWOJdYqTGZ54DWEPym3MCukgazWsEiS5VjpfvbQwhQ=; b=38BdsdS26DA4GVgV9jkL6lIPLS
	GSxb/9xMhD5B58IErPnwpE6Vn733rLkH8DsnDGF8SUUuHbI1LVaTrOVfAek5TxNR6kfxupEKgMV7g
	FDRGBq7/xMw8mZ2TZtRLYedZnx1qNp8HC71ohTbIew4xTfywGykTO4Q0znT97pH0wBUGVx1i8qKl8
	p7EXqg1lbn7TvH9bCUnh5VFFrrJZJ34LvGS/EvAkBHHOtDJ5Ve7RSzo0HeJdWtBoY/mtwoYFp3HQ9
	9EsGO75MxJQlzaZOMPlO8avKyvR9BrEVsApYni0Y2I+ICtlrxO3sytW3cZMS1IezueZX5VRKdB7yK
	bx2QDFiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6OW-00000003M22-35QD;
	Sun, 06 Dec 2026 07:10:48 +0000
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6OT-00000003M18-1M7L
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 07:10:47 +0000
Received: by mail-ot1-x32d.google.com with SMTP id 46e09a7af769-862df509ccbso1493036a34.2
        for <linux-mtd@lists.infradead.org>; Sat, 05 Dec 2026 23:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541044; x=1797145844; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2OtG94WdeDk+QVG8R0PRUnBAbqdZyMD0luhzLmYfpOE=;
        b=YcVpSYcwdPNAIeIPZdzLg9nkzj00bvqmHmuyIjwS8wpHla/chIhyuwlxk3OFYrJlVW
         m4+f+apdqp7TFlzsHUM3VfEFFlwRw1x+bI6pfxp/eLIydcMHHw9C4tTJoVsy5V21B8bj
         z+6oqvoELs3TtMM5jrCk0Gg7HPt9hLSsKjwGrTNWqkiiPP8WoMu4MmDV5g9Nifpn1xDe
         vckKVQ8Tuyne+UTZg0l4r/axId3G2yyn9DwWRmaCFHd6SP+OHlcIFgcl8Nx275kd8gCY
         mNfMSxIiFh8S2yGTzekxVV/W+wx6x/owY0wxNL+K19yb5tPKozuqIuRkVCSxyqDfALKa
         e/wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541044; x=1797145844;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2OtG94WdeDk+QVG8R0PRUnBAbqdZyMD0luhzLmYfpOE=;
        b=aLCmpaXr4qa/zQ66MIArnZtXmr/VIrd2VaOsmfbjVdOGUd01qzXb2CuoNsysIj30ef
         dZVvZ1yJoA3FSfsoFFDHLvMs+VN+CeMe0Bqo0cwwledAxC9gJzBF4X4RQnIsme3kP5T1
         76Ul8s7UKyltbRm+UKUz5YE6MILJgXpYU+UhUZMbcHq01m/BrJlwD7rrHb/SGyXfuHKV
         S1vs5TinJtaIDjvNVwFV8P7v3uqeNB/YOpFFx+SMzg/8sWFeL/gDkpgb2tDz/ia2WdDR
         CELZ1mkProig9BsUetYb1rShtb5dPkf28uvLouoXD414KwBaU7lXNqlpJyYTVRBS3Gv9
         dnqA==
X-Gm-Message-State: APuU4Z83j8yHm27QYrPpJZbVbqbxaIAVa4M3dNdbR6woghiOFcIyLOzo
	DZDUpm4tbGvGe9Gr0TgGadNAZd1IE6uJSthKFWaaG4CovLvbVZFYOU40
X-Gm-Gg: AZFdTZfzXbPpt7kKyKT/7O1mCbOW0lzOKOYOX20SZqr6WebLJAHQdtkQpoCvtR9rV3r
	Q7glV6o9VYHCpAL933/o13+aYj9HRpdiC6L0OSPvM8xsbdKjLV/Nv4DQbGXGLMFLiUDi3/Xu55Z
	UScM7/EmYYzUsUjTolFbuMDSgOBA0A2IrCWfgwvfFfo+q0etyiZv7XPE1j7cPmjvlKhOlWv9H4+
	NhAlie/6HucAACLOYEp+LpHADQUqtCCv3QSE95sQt0oTKx46rG2m8TAFzZLExN3aYOqvH7+jjA8
	eIXsDdEaVt0D41KLmZJgIFDwd9Yte+W2bRIL+l0keSvxiEyfPsBSQrg1NZXQrCSEleMsEOF/alp
	3YXAQUAvOglkgz9JlCGnGM/GVpvrns/CgahRXBIYk70jaUQKYuxdNtrdvqXVEoh4mUUEpHc2nKN
	q1RgollmrS4E//aj2fb9hybESFaF3oWdby39CN9qG/0U+HSCSbaj5FcJEKz/SPLqdnAwv/ymVcz
	mjZNCWdzK7g3jSWMZXeiVmAI1GMrTjLTctr8MQKzYJJNc/K1x7w38mRjQmhTY6cRswCfJXZDXRX
	xE/C9hSRJKUYRRzOrtIZxRTmCIdi+yC1aFvcQka6NG8VUGqAF+KQQHqfkOO4z+PLpSHEVia6qUp
	4AAcNh4sq+NzshfwtVsI5+Wqa9L9NVj4MD7cqRvHzD4WZiQkOrNOQlOUq2+rJD0nqukzfE47VYH
	riweU4lVv7KmgtbwetCnVUrrYJ0R9XsoUHtuKblxx7QrjBtfGZe/192w==
X-Received: by 2002:a05:6830:4428:b0:80c:6371:21fb with SMTP id 46e09a7af769-863f89ee5a7mr7821248a34.16.1796541043857;
        Sat, 05 Dec 2026 23:10:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm7217226a34.16.2026.12.05.23.10.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v2 0/5] mtd: docg3: fix spare-area transfers and ECC
 reporting
Date: Sun, 06 Dec 2026 00:10:33 -0700
Message-Id: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OTQ6CMBCFr0K6dpQWwZ+V9zAs2jLAGNuathIM4
 e62eAGTmcWbN9/LW1hATxjYtViYx4kCOZuE2BVMj9IOCNQlzUQpGi7KI4S3MhShc3qowDkFPc0
 YYOJQSc2RX0R/PgmW+JfHzUv4vf3pBD9QxxyYP5QMCMpLq8d8MrE75LU4x2yPFKLzn63bxHPMP
 zXSlICyVH2j66rW8jYYSc+9doa167p+AYkK4ObzAAAA
X-Change-ID: 20261204-submit-docg3-oob-fixes-v1-3ac1e192f872
To: Robert Jarzmik <robert.jarzmik@free.fr>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Ivan Djelic <ivan.djelic@parrot.com>, 
 David Woodhouse <David.Woodhouse@intel.com>, 
 Mike Dunn <mikedunn@newsguy.com>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_231045_406913_7E2FE4C5 
X-CRM114-Status: UNSURE (   8.51  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DiskOnChip G3 exposes eight free bytes in its 16-byte spare area. An
AUTO read can return ECC bytes instead of those free bytes; an OOB-only
write of all eight free bytes is rejected. A later page write can also
pick up stale spare bytes instead of the bytes supplied by its caller.

Use the selected OOB layout for reads and writes. Retire staged bytes
after programming their page or when issuing an erase for their block
pair. On full-page reads, correct BCH errors in the buffer containing
the affected byte. Report the highest bitflip count across all pages read.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v2:
- Keep the requested ECC mode and default spare bytes on data pages past
  the end of a combined write's OOB, including across MEMWRITE chunks.
- Invalidate staged OOB when the matching erase command is issued, even
  if the subsequent status check fails.
- Link to v1: https://patch.msgid.link/20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com

---
James Hilliard (5):
      mtd: docg3: check whole-page OOB writes in the selected mode
      mtd: docg3: invalidate staged OOB on page write and block erase
      mtd: docg3: correct BCH errors in the buffer holding the affected byte
      mtd: docg3: return the requested spare bytes in the selected OOB mode
      mtd: docg3: report the maximum bitflip count across read pages

 drivers/mtd/devices/docg3.c | 276 ++++++++++++++++++++++----------------------
 1 file changed, 135 insertions(+), 141 deletions(-)
---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261204-submit-docg3-oob-fixes-v1-3ac1e192f872

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
