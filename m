Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E84B606A336
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 03:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MFEjEzrg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wk8+kJwb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3ai82cIHQAR5SC/U4xeIm4hGDtn/s4Tvq8DcEHjKHHg=; b=MFEjEzrg7N0hvVQYu7h/Cb7F3g
	UXdk35gBj3bmW52UDw5OcKEda9xI14I5kCeTZIwkrwqgrnfqEUtP0HduTNzVMJlzQVu2I++JB2FMt
	fTRUzAl1XQAn7zMZmfsW8NPIFPekbGW9PqTxH9r5kCAyUMgnRhGDJpWphsDZ+6sEL9y8FbxNWr+5U
	oO9PYSzQ/pp7l1dXDB8oMZYuV9eT10jyhZQ0depAfGzYXHtEOuMwSgpeopkVl76B2+/1qMvq6LDkZ
	75HodP9w3mFnJKkGK0ghA4UswJY+ajEdCmHjFxtzpO+G9Ggd3hXUjI//iG0HgWSF6tkT4b5TnQuva
	gL1Uj7Kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx6c-0000000DItM-06UW;
	Thu, 03 Dec 2026 03:03:34 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx6Z-0000000DIrU-1xl9
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 03:03:32 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso4250177c88.0
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 19:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796267010; x=1796871810; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ja74287Cqdko3N7gipo0TvCyklCsJxvOxWyK3rFrAJw=;
        b=wk8+kJwbxYz9DyV8uaYKaNVnfzU23nnBcjVEUJ1+yf0M1xu7OVBAtBG4/Fvc3m0hp2
         YuLi+YnxG/1llfJmBNJ7bKqYRULgdHYkxjVL5mg83pKSYrKlXpci92areMNiN9CCN3Wz
         UVrHcNyCvJMv/VS4v/0/cPcXSJvn41OCDWMJjJgO00+6soudguechJ+5ZoNwPKetEe6G
         bYzAxG3gvCL3rk5/XLXc67RDESFcUO1ftheN5pHrSAQ4lMxCkv9F4D/Ex3QcX9mmxmx3
         38Aibylt+WjcfRHShzgm5kuWlXR0otakRdSxP/J884+Vouv2a23vogkGLM/6vNiWHLNS
         nDLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267010; x=1796871810;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ja74287Cqdko3N7gipo0TvCyklCsJxvOxWyK3rFrAJw=;
        b=LHQxnQzEbT/aj4y8VCJHurS7GOXpd6PMj47lCVB2AwTGILEeXCLankEQFRxD3SMex6
         xOR4RGTv8BYa9Vmfh4MDdoZ20qhcPgoFABNmFQCPuDH1B95LD0lbtTOM3q1wL7+BElRO
         pkzgz1zI7P4OMZiDgYnFCsA5tLljItJtAYU8gAyG4cUoLWVVsNp0OqKbM61b3QOweuEe
         bXQpvLCB0T2AAk3sHsJUxb2adouGLEp5RzUG41HE4IFroxf4CIpFxpc4guFw6nxaVW0v
         Cbj/00QMBNaik/40qnI+g/pZSu9bKLdCXXTcbzaGO1Rk8UlbQD4ncOPB/NbnjSw2I/DF
         h9WA==
X-Gm-Message-State: APuU4Z/ruH9omaQFNWLWxolu0g/on7J7zfYdMUa7M+koztPm3pG+yl1m
	NGhvLSSGpI0+TjJYHIwy/cspDpNbljTDtcXYaXuOXH7fqX3C5lzPq6HPGXhPedO4
X-Gm-Gg: AZFdTZeBS1hzHhvl5xWmtqq5BeiLAsyBHrD9l/e2C9ZZRKD/ZRo6f/1bueKpVgs1NOJ
	kqMeBZUvadv+EOJR/x06PL3BZGsgUV64N7hpFb+uIc1XnISit+PMRJtXt9O3+2tL0YxkK8SCpq7
	9rZq9Vy+Z2xkBXqC8GSkNzjEg6q6liXyFu+CQEZxF9itHxNQelUqpnbtwoMj742RqJ/cCVxkzf9
	fbzm//SdVdLvBO/8N5ztwhXTqngPL5XPPS0XHUnxoK9DtxFOpbXBEOeP70NSIobdFp6/MdZUInJ
	jyCSUu9ltyIyaUnUWM0b0az1WPbE9//u5kovNdeY6U8XQiFhs+RlR0NjH74XIYp6YRMl6pvDIm7
	niDtYZKRoelMY8rQNW7KlgyCUdtyOjy28RCIWtPEkdiM/RoiQZ7f3ZohrcWypsngAApnZh//zSl
	IZmkcrrSr9Nw52q5N1TYt1sot0eodFXGtB5euVgS1gALdPECuga/A0FITiqEqN7qaCItmtbbQ1Q
	V6JuyrERsyHLES4RiZoLeFP9cP4rtTTgg0uhKCzuF9D7Evt0hQoI0zgM1o/a10YaS3G6IBLc7Gq
	OGkP+/kQFB1uzwzKxZ7EMJzZ31pCh+8k6A4uTubvtEy39AmB7WDRH/HsSd5qT1EARhwqzgh3WPd
	yLHggWjMual094G4qPRHMOmWeFLPZ2Co5Xs4zVBmT5Zcg+3n4VYGa/8qn4xK4BABP7U8jOsj1rn
	W6
X-Received: by 2002:a05:7301:4b10:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-386ab5ad528mr32160084eec.19.1796267010272;
        Wed, 02 Dec 2026 19:03:30 -0800 (PST)
Received: from LAPTOP-97G9G880.domain.name ([106.222.201.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm46555084eec.12.2026.12.02.19.03.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:03:29 -0800 (PST)
From: Karthikeyan KS <karthiproffesional@gmail.com>
To: Richard Weinberger <richard@nod.at>,
	David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Haris Iqbal <haris.iqbal@linux.dev>,
	Karthikeyan KS <karthiproffesional@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] jffs2: return -EIO when a zlib node does not decode completely
Date: Thu,  3 Dec 2026 03:03:10 +0000
Message-ID: <20261203030310.261227-3-karthiproffesional@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203030310.261227-1-karthiproffesional@gmail.com>
References: <20261203030310.261227-1-karthiproffesional@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_190331_516752_67337B4F 
X-CRM114-Status: GOOD (  17.89  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

jffs2_zlib_decompress() returns 0 when decoding did not finish: when the
stream breaks, or when it ends properly but produces fewer than destlen
bytes. The caller then returns the unwritten part of the buffer as file
data. For a read of a whole node, that is old page contents.

Return -EIO in both cases, as lzo already does for a short result. A
valid node always decodes to exactly destlen bytes: jffs2_zlib_compress()
and mtd-utils' mkfs.jffs2 both store total_in as its data size.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Karthikeyan KS <karthiproffesional@gmail.com>
---
New in v2. Independent of patch 1: it changes different lines of
compr_zlib.c and does not need patch 1.

Examples, both with a valid data CRC:
- A stream that breaks after 2240 of its 2560 bytes. Without this patch
  read() returns all 2560 bytes without an error and the log only says
  "jffs2: inflate returned -3". In a test that read another file and
  evicted its page from the page cache just before the read, the last
  320 bytes were that file's bytes. With init_on_alloc=1 they are zeros,
  but the read still succeeds.
- A valid stream that ends properly after 2240 of 2560 bytes. It is also
  caught, by the total_out check.

Tested on qemu ast2500-evb with crafted flash images (details in the
cover letter): with this patch both cases make read() and pwrite() fail
with EIO and no data is returned. Nine valid zlib files (58 zlib nodes
written by mkfs.jffs2) read back with the expected checksums.

Behaviour change: a node that does not decode completely used to be read
without an error and now fails with -EIO. Nodes written by
jffs2_zlib_compress() or mkfs.jffs2 are not affected.

 fs/jffs2/compr_zlib.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/fs/jffs2/compr_zlib.c b/fs/jffs2/compr_zlib.c
index 856728ed3..282811da1 100644
--- a/fs/jffs2/compr_zlib.c
+++ b/fs/jffs2/compr_zlib.c
@@ -179,12 +179,16 @@ static int jffs2_zlib_decompress(unsigned char *data_in,
 
 	while((ret = zlib_inflate(&inf_strm, Z_FINISH)) == Z_OK)
 		;
-	if (ret != Z_STREAM_END) {
-		pr_notice("inflate returned %d\n", ret);
+	if (ret != Z_STREAM_END || inf_strm.total_out != destlen) {
+		pr_notice("inflate returned %d, %lu of %u bytes\n",
+			  ret, inf_strm.total_out, destlen);
+		ret = -EIO;
+	} else {
+		ret = 0;
 	}
 	zlib_inflateEnd(&inf_strm);
 	mutex_unlock(&inflate_mutex);
-	return 0;
+	return ret;
 }
 
 static struct jffs2_compressor jffs2_zlib_comp = {
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
