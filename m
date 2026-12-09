Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E27606A681
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 19:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hf4yz2CW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JrxKGJwK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fsb9xNoUB/xQF3aODf4gPVt9eILjMnHq5EwlNErQbnw=; b=Hf4yz2CWRrjSwak9VOlcL0bNc4
	+42Kys/jvAQaMvsKw0WAkhMvBbc47Rf1Fl90ZBUA/LDSKLJ2aezjYF9zxff41MU/syYtkj0Fpi13M
	VW83/SAvvmnMgrGOh8e0GbZ/kb7CfK7fhPQAfaoUrs3W8NxZWD/ROnNqxlwaupkasx4CW29NYyAP1
	3++NFhebXKH92jF+0bUm5CpF+zuhWqYp8Yak36wcDhpCdY0wioV97qKmNGQKgypRxj5+Y0g5Yj+RI
	3yn4bRkPk2t8cx3vL1TIGa6sjK29NcNc8vl3y69kSVqlpnxEwwJbDX4geNBtu3kBG4FsOkI+KSKbY
	ox0fWiBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNSB-0000000DAR1-0U72;
	Wed, 09 Dec 2026 19:35:51 +0000
Received: from mail-oo1-xc35.google.com ([2607:f8b0:4864:20::c35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNS8-0000000DAPF-41kf
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 19:35:50 +0000
Received: by mail-oo1-xc35.google.com with SMTP id 006d021491bc7-71c03f0e077so569889eaf.0
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 11:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844948; x=1797449748; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IT0cM6qmQ/l4rvJ56pyF2MGNOHf8loMf81MDDye2HME=;
        b=JrxKGJwKKvNVJGWD1AK2XS/gWCX/G3sNNMRJlsf+doR8lD+CS0uOl8mGwATlI46Iyy
         f/hVB/TV0Ev+HaRPgARp9xa63kUpQfi7fYB42sDH8LW/GHCy5kxFHIFN8jhqzpRLmehb
         SSawETpBtHZYonNrDbyvO+BQDbx1+5yH4JkBdk5NNAXzv2n2D78WyUwJ8NuiWyTncv4L
         kevSeDAhnTVYhUHPQyqmZbKQmnZ+F9Nb8XNHWy3IM0ygwcFmKgKOhmN5a/Jyf4lH8WMI
         COKJBmyeC4JmUEd7ds5IvxaglVNdO806KcSC8qgVxGpEtc6hkcJXpyoPy26mTAlP44Cz
         mFHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844948; x=1797449748;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IT0cM6qmQ/l4rvJ56pyF2MGNOHf8loMf81MDDye2HME=;
        b=vw5kRFz+rQDJW9kmF8ynPdPtvXAPBzXFpqJeuMtPl/t9AFzLRz+A+LqWT90Tvo8wuM
         tBdDznY4FVC6S36XQreIu+y8i+Hw67j4BDHR3H6HItx3EH9W6p+EC+XKrWTALx6/cDjB
         kB3XMtUCrGmft3+1/s2EJ8TDCmGmPnJ/+AjKvFZIXFaRIwQcwcVQoxMf5wp8FNLxmrKI
         V/Hx71eDsBEuO1i2ca1uzjJU8k1kFAI1fkFL5BlAtAv9eDod6HmxyGBPHSanW3d6pH3v
         usft6NvC18oQ5vKOS7BTObBAb1tDzuDdrhvx3lZB4EKWCtSBLPjD9IXsX785qmiTKdDm
         MDJg==
X-Gm-Message-State: APuU4Z9JLEzARDx3febHEIMJsvMAReCCmcucz9jiaEKmzqiburyai2Dp
	tJm3ptaFNCIjEkawhlqcZt7HPGV7AW54bgkv530c7XtmqBtnYmUG+jIa5UHdTGyk
X-Gm-Gg: AZFdTZdC7AsI7v3tIxMsGtolqUnbHTpyeozESfCMijQPDF1mVpubzhyxagxgO42W8sL
	WeKwW+pqwMR7U0WzAkEKkKHI09iq77qdm7EDHAvi7+NsvZAcoCUi1SlMT5ot3HsOuSAz9d0EWug
	d+AfiYL4yUdlLJM6LFxEaU0GZvCsxrR5EPg4jHSW0uzuxbPCliklDE+Iq/dbcpXTwE6ob/w878Q
	XEbAgR2n6A+WdAZMnruy1RKbmuCWTaQz0o8YXBnRNKlO0A+mid8irOEbrTwqff/+9AR+AbbkbZG
	XM4316IRAeBR/kDSEzCl+Jl2K9O37hn2RU8zNPzGnKeH068NO+KeFWY9h6WdhfyXrIR3s8XsQvC
	QaHKedd5qBpCEJdQ4C7HQT5SvM1jUib7mjluN/nSEgDVU7rZNgasTJHJv0XL/wvEClDvLiF4cHk
	8RtuzYXBVoFFnEIS0rCnh+7PiFwLVJdtWwLKZOebzBWLV58VRqd8SW1YlB3J4fpN6FXCzJSTNsf
	DIKWnRYJUDyZvRbuX3ySqLmGaxqyqc2SNQts1asxwXEXpEUua7HhaoIf68eAJ0l+bD493ZkYBet
	wNQdvIN36i41mghR4djcAT0A43SKIipiCEFihdOleyHHXO12VhwRcKZAN7YCtXapDSX/pa8qOu8
	pl6S+unDYJ242axZugU3TL6BO5bpscfzARXuKGGYjcP5Bazp/OYfHCIl2JDldJ7fBVZUhXrAe0S
	ICqI3BPWk06RrscQB8kiVzHvUbUOdotr6xvJLENEtIJqw600v9stZf5A==
X-Received: by 2002:a05:6820:c751:b0:717:da:ba24 with SMTP id 006d021491bc7-71c29b95a63mr2173350eaf.76.1796844947701;
        Wed, 09 Dec 2026 11:35:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 12:35:37 -0700
Subject: [PATCH v6 1/5] mtd: concat: pass each member only the spare bytes
 of its own pages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-1-1889f63bba04@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_113549_011278_A927E00B 
X-CRM114-Status: GOOD (  19.74  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A read or write whose spare bytes continue into the next member of a
concatenated device fails with -EINVAL, even though the request fits
the concatenated device. concat_read_oob() and concat_write_oob() pass
all remaining spare bytes to the member holding the start of the
request, and mtd_check_oob_ops() rejects them because they do not fit
in that member's own spare areas. For example, with two NAND partitions
joined by part-concat-next, an OOB-only MEMREAD of 64 spare areas that
starts 32 pages before the end of the first partition fails.

Limit each member to the spare areas of its pages from the current
offset, so that the remaining bytes continue on the next member. Once
they reach a third member, concat_read_oob() would advance its buffer
by the running total rather than by the previous member's count, and
write that member's spare bytes past the end of the caller's buffer.
Advance it by that count, as concat_write_oob() already does.

Fixes: 8593fbc68b0d ("[MTD] Rework the out of band handling completely")
Fixes: 7014568bad55 ("[MTD] [NAND] remove len/ooblen confusion.")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdconcat.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index 354cc71cd722..5f53bebe3629 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -244,6 +244,20 @@ concat_writev(struct mtd_info *mtd, const struct kvec *vecs,
 	return err;
 }
 
+/*
+ * Pass a member only the spare bytes of its own pages from @from. The
+ * rest of the spare bytes continue on the following member.
+ */
+static void concat_limit_oob(struct mtd_info *subdev, loff_t from,
+			     struct mtd_oob_ops *devops)
+{
+	u32 pages = mtd_div_by_ws(subdev->size, subdev) -
+		    mtd_div_by_ws(from, subdev);
+
+	devops->ooblen = min_t(size_t, devops->ooblen,
+			       (size_t)pages * mtd_oobavail(subdev, devops));
+}
+
 static int
 concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 {
@@ -265,6 +279,9 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 		if (from + devops.len > subdev->size)
 			devops.len = subdev->size - from;
 
+		if (devops.ooblen)
+			concat_limit_oob(subdev, from, &devops);
+
 		err = mtd_read_oob(subdev, from, &devops);
 		ops->retlen += devops.retlen;
 		ops->oobretlen += devops.oobretlen;
@@ -293,7 +310,7 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 			devops.ooblen = ops->ooblen - ops->oobretlen;
 			if (!devops.ooblen)
 				return ret;
-			devops.oobbuf += ops->oobretlen;
+			devops.oobbuf += devops.oobretlen;
 		}
 
 		from = 0;
@@ -325,6 +342,9 @@ concat_write_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops)
 		if (to + devops.len > subdev->size)
 			devops.len = subdev->size - to;
 
+		if (devops.ooblen)
+			concat_limit_oob(subdev, to, &devops);
+
 		err = mtd_write_oob(subdev, to, &devops);
 		ops->retlen += devops.retlen;
 		ops->oobretlen += devops.oobretlen;

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
