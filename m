Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7277606A33A
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 09:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xnau6+tj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkyEpGfU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aPD/tHE+uqePo9eXmIrcgoaBgvwMGsEdhe0ektPA3b4=; b=xnau6+tj6wzYHe6dRZO2MiNUUV
	rtYDYIlWHThbPljk7BJb6Uy69LCB068/rGUi/a5R4OyGeLtFL7VYxXvgj68gjYnNW7VZ4e77eepID
	S14pxucInZPM5okhEU0y0AOmbMW9n7lSGrt0Tk/yL9CoFqm1g6S44Az2l9+QcfYrp6NY1szX9SlIE
	vTD7RkFlqC/yizrDboVFscBdE5aacwMR5q7Sqg2Qcfg+NL0r6oLYJJdRY7NVXo082S8Z3fknIw+XK
	88Hf0U4pOT++azW19S9REmTLvUcVvZbIS2YNSEitsWfHBNlrRrs321YUP7LUC5MiwDslZeS2PCSH/
	xYQdYDMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91j-00000003RvH-27va;
	Sun, 06 Dec 2026 09:59:27 +0000
Received: from mail-ot1-x329.google.com ([2607:f8b0:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91f-00000003Roq-3g1K
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 09:59:25 +0000
Received: by mail-ot1-x329.google.com with SMTP id 46e09a7af769-843b6f8e2c7so3644123a34.1
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 01:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551163; x=1797155963; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fXYHOmI7mHkPbv3QgfJkdwBepOfw1UVkqfT/TnHaEiY=;
        b=LkyEpGfUfET/m1OOGKW1uvkOX11MKTt+bQ3jQRgd2JWoRygImT6lj9mLxJioaNifAX
         vmpu61m8m+YTXg6STzk7woJ8TlfiuE3P92jop9CpifMLR1UM+TzzsspzMAJgZsWpaWUO
         SSfOQ4Y1hinzyoZLgwqjXgoisWOFZP/uec1R6H0InEEENCQ/pxsbwtDl2Ri0Hwp+lE/g
         NuYlJd2mOudHBLuNeoZ5lX3WwLBXmqeMhyqy1w9JJAVvhhqEx2ujClltqiBzRVZKUFDp
         eCADXu06WXIubnLyxzVzQwsE/2hAjAn4jqs6NhJlCUKxDMyI4kfa37E8E8y0T8rrAwoU
         Cprg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551163; x=1797155963;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fXYHOmI7mHkPbv3QgfJkdwBepOfw1UVkqfT/TnHaEiY=;
        b=sOlCH9zQDrVRsdUVb2v5q5RJLrazkgxaDzGznDP0fW0/yVbtl8+BnlnzfAnky+Kl1l
         hD5qRrwVKL5GS8+wbbjcofx0uRUhcsbB2IAu6VvEfvwCKOijvRkhqUv2LSZJKm3pRdef
         UuYa9q/D/EnqU2QYL45mM+xuWHqfzMfFzeFmD2zYPPIQSEbPmpBngqluOgu1SJ8skJXh
         zjGYIE51ouQpjYKu8zQOmjB8pKLNiCYyuAkU7oR2GF/0gMwoJC2v7ebfVz0cyEOmPa2O
         x5htrXK+DbKofw3dAeal75q/vYCiuXpzaIMmwTO/tHNWeeQZKfPlwU5YmIBJZb8tFqPz
         OCMw==
X-Gm-Message-State: APuU4Z8Bvcx8ZbyVIXQL7aWbYd8aG9SXevNKJiIjKINGzYAJWBFqB4zc
	K/7k+dOj/Uc2KA5FUcHF+droMuqMvbgwgkysudj4+GCbWZZiJKneYhES
X-Gm-Gg: AZFdTZfJVlPMoT8OjW/RQPgaSJZho+W9ovUkcgg+8lCpQbDleEPKJM8dAJwYdpy820t
	6I5mW1RtZHtxnkQD7wSYq9OtU1DbFMUtdmB44Hmzxx7jqwllnpacTiUE438yCQxmSIwH0Y3xBcD
	at7fx7hGY3RlYOqNJkRe5Hp1Wb7GOctfi1OZ6FgMmahy9p9burt03mnsLMc5PlrLD+JnoVwZleG
	R70lbeU+cIFjq+rH2iGFQTnolSaBxDcicjUArAh+NqZ/pOCZV9dL1aXFpjF0IGevjyjpZmw4/3F
	csqUwS4PFjrLYpQpdHcuTx9tW7s536dud/IjNQ/bOj5oyZv2QYOEZCrh7b+nNs4GkKXsRCtTs4V
	PreRvkeYMEF5BDKXNChEMrse8fQ8XMZsWhS0yXC8H/bfZ3Ynv0l1Ng4PnY3//pj0tnUsWFJD25k
	e6IWn7OdjnPMtsB1Y8H13azBo7uWi77XKLnW8YBz0iVrq3EYmbjUVIsYy9wG48V83Yw5VSGpkOQ
	QGu5iPVaAPCu3sKz20typcnWDPBwH2P34vDIgQtvPsS0Daq04fjcQGQOH6GCbjvqSiq9iHRbECq
	kl5kB3tvFTVfujBBmzYeK9wgCpUHrtnxDYlsW/mc7T2eiT1oEDF28ZjwKnbPcE1h2oXvsFw2UZn
	MhtQWk78zd4+j+e95OARyLk9O3g4zv/7Fx45lkbx/Oke/aLDOzQNceZlMoKKQgnKg16cSkkmi7e
	yUvwnbz284HEHe0uVhIs4dxpAsS7MgSf3NsF4IO+vJr0J8XAJYOK9ZHe8S/8h+IGw1mmtB2rvpL
	NZe
X-Received: by 2002:a05:6830:349a:b0:863:afce:26b6 with SMTP id 46e09a7af769-863f891432bmr7025501a34.2.1796551162784;
        Sun, 06 Dec 2026 01:59:22 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:22 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:54 -0700
Subject: [PATCH v4 9/9] mtdchar: retain ECC errors across MEMREAD chunks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-9-5b23c7487d38@gmail.com>
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_015924_041546_EB0D0ED7 
X-CRM114-Status: GOOD (  12.30  )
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

A clean read at the end of a MEMREAD request can hide an earlier
uncorrectable error. The ioctl reconstructs the final status from
per-request counters, which need not describe every ECC error returned
by the backing device.

Remember the worst ECC status across backend calls, including errors
reported only through their return value. Keep the actual counters and
let a later I/O or user-copy failure take precedence.

Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 5ff2702d3ac1..c453b199e2c6 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -792,7 +792,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	uint8_t *datbuf = NULL, *oobbuf = NULL;
 	size_t datbuf_len, oobbuf_len;
 	size_t orig_len, orig_ooblen;
-	int ret = 0;
+	int ret = 0, ecc_ret = 0;
 	u64 from;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
@@ -864,6 +864,11 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 
 		ret = mtd_read_oob(mtd, from, &ops);
 
+		if (mtd_is_eccerr(ret) || stats.uncorrectable_errors)
+			ecc_ret = -EBADMSG;
+		else if (!ecc_ret && (mtd_is_bitflip(ret) || stats.corrected_bitflips))
+			ecc_ret = -EUCLEAN;
+
 		req.ecc_stats.uncorrectable_errors +=
 			stats.uncorrectable_errors;
 		req.ecc_stats.corrected_bitflips += stats.corrected_bitflips;
@@ -908,12 +913,8 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	 * adjust the final return code to ensure it accounts for all detected
 	 * ECC errors.
 	 */
-	if (!ret || mtd_is_bitflip(ret)) {
-		if (req.ecc_stats.uncorrectable_errors > 0)
-			ret = -EBADMSG;
-		else if (req.ecc_stats.corrected_bitflips > 0)
-			ret = -EUCLEAN;
-	}
+	if (!ret || mtd_is_bitflip(ret))
+		ret = ecc_ret;
 
 out:
 	req.len = orig_len - req.len;

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
