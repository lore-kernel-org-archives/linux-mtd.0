Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85D8606A32C
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 12:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T7Ihtp1/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1s9j2IA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References:In-Reply-To:
	Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9FdybWyobEiOBhss8FbQoOvzpvS+GiH2TMdiObHRjgU=; b=T7Ihtp1/PsQnEm+c4C8xmr6/bY
	BIq/Rvg4kMi/bCvqUH6vSnV/b3KWMet2ZLhti/cy/ceC8Qt21aTX2YhveWXy7BCJItsvFXZfuZJRs
	JbROnfm5xmMk5sL62LKi2553FPrxgw58ZBmsHGkFpy+Z8dbqn0YeSJT7AeZw9DT4fFmbj9I2I3gw+
	lV+gEtNDpkZhzPyGL0lrMgUkbvF6XGWGETqPjFacuKlvG+krIZWffx4bhFvnkY+PgL273QKA5VxP5
	w7I8k3FjQyczaULlkNMgJj6Hh0PXJlPgYucQe5nXUJTSjDK34fGkMab/oQjyGuB3yOcc3RDZraYLG
	3eT4GFOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoZj-0000000DnGJ-1zp1;
	Wed, 16 Dec 2026 12:57:43 +0000
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoZf-0000000DnFO-3pbx
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 12:57:41 +0000
Received: by mail-lj1-x22b.google.com with SMTP id 38308e7fff4ca-3b0967fbe4eso20642481fa.1
        for <linux-mtd@lists.infradead.org>; Wed, 16 Dec 2026 04:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797425857; x=1798030657; darn=lists.infradead.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOoeJvboYdt1jOrScOAje8pEDJG4zWWrZnlagyocO50=;
        b=x1s9j2IAGsHNjZ5UkuPDWqf8aJo1xD1EDBlro59wEHHzRdrfz44FcorZMs62UR6Wzu
         8i0EqwdFz3uAU/+vvPTxf4CYqtAithwPkyXTBh4K3FCEq64wDnAeuK7c+o9ZfPYZA3NA
         yH1kh+MRcsdJFUObAN7XQOoEFu/qBZ8stay2oSkYyC5ojnvhg7BNhKdGeXVYTOLSjp9q
         c3CORPezF/3FyxtQJtPxP3ifSVz0beXbeMnkbuqZJIQyo7hQsYUOdznEnXc1kv7q7nHM
         pHHgH95mOxy260xp7noaabpbgrfQAJ3yu55bu3Lo14bY0E2S67jV/JGCdWSU8ffAP3kK
         nVLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425857; x=1798030657;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOoeJvboYdt1jOrScOAje8pEDJG4zWWrZnlagyocO50=;
        b=QWOs4JXx4eGJ0JU/Dm4GgWNuHLgvna8+cVTSbJbST6V616l64u4EH/QJAlpL+xpNhQ
         fDmNOQjfZfj58JqLTJaF2YsE5v05cOOz3x66maui49o8Zdk3VQhWSIsW9R6ADcyBQoZC
         KVkrJyA7VgtT+hJ6ciNifak5ElvUmVNUZyT27OiaNQvglZBi87+mloPEipl9kSco2Hzi
         VKfBYxF51GOli9+Fg2kJM+29UKdkCGjSWiFidrKxTvXy7xtJOvw+kYcA37q36k/+hllo
         LnASHDoCvJvplZIZNT7OCCt1pknmxzER7wKpFQN7g/G8lOT9DFD7r2rUgeq7n4dd70TD
         dlLA==
X-Forwarded-Encrypted: i=1; AL+hErGSRXBSp8HlXJ91tBIxLDBtsCjtEfeDHUT64HJUKjcg9mIhoMK4HQOaoLLyM0Xprtmu0OmXhJqPw7c=@lists.infradead.org
X-Gm-Message-State: AB4q+uGAyIRmVYOUHx4Lw4G73Wpt1FSf0gVAGbdN8k8Gh10KPKK/gLKH
	pXcDO6ta0iLD1nGKAVFR8G2bUh2C4gzwDIXfro5y1TDafwW4WrEWOIkV
X-Gm-Gg: AZFdTZcwIQ35k/XqRpnuHwV6cF8vzMIxqZ5fLP75YxG8PGmUIowuMG2ZxF53HSHaH4M
	8EHMVEl5gAIurl5yU2qxSmzGHLCekas9reRdsdDZ9OcW2XWOcbXSqxBrkfeEWp7DduUBBIZ9Q64
	B1B1Xrogaq9pjduHNA88dunHsZkbudOEMo4MGisBQGv0RN/nCYB7U+AtmbV6lXWFrjCL/cjRD48
	hnsHaGniBOGZLNEqDCYbnQvoISW49fVzDdUtEgSbBO+hT+CowY/8HFw1V4Zq2q4+EdrmaW4N/vw
	sPd9xgKilEmyI1hSrWBdpZwF7PLm7QuFhrKoC/jdf5KMBFuBMYUsnEyTE3ow83VuvCxViGFVRSK
	IASuz/DXspmmupQaqHR6ANy93pfNr3h1gAjRvJNoF8e3aLX+tRAfl/f5YLNDGfVW7t8Yr2Y8wMP
	KO+vWD4w/TILkatVzkBqPwEETTE6P0ou3VVJY1gJ23aUfWRdOgzXgBrnzyMURZAh5/WGe/5zBKE
	8rXhZa2gvm/87j+ScnUKKfIunLCFBH2t0n7L9xf6KiucmFUW3oMpMbq3QAtEAF0Jp89z0ho879B
	ZrD+cMmHVTPs0iAON+d1Kky9RzKjdFCUlUdnEb4WN2dRXMxMte85EfcuX1ysc83L5BYFo/oiLgQ
	W
X-Received: by 2002:a05:6512:2525:b0:5b7:f75a:ea68 with SMTP id 2adb3069b0e04-5c54c02d588mr683251e87.35.1797425857146;
        Wed, 16 Dec 2026 04:57:37 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5400dea38sm1222603e87.0.2026.12.16.04.57.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:57:36 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
 linux-mtd@lists.infradead.org
Subject: Re: [PATCH v15 3/4] mtd: rawnand: Add Cortina CS7542 controller support
In-Reply-To: <87y09pcw6z.fsf@bootlin.com>
References: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
 <20261212-b4-cs7542-nand-v15-3-178a2b9d060e@gmail.com> <87y09pcw6z.fsf@bootlin.com>
Date: Wed, 16 Dec 2026 15:56:48 +0300
Message-ID: <179742580858.122.5130527020795463880@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_045739_987300_1773A39B 
X-CRM114-Status: UNSURE (   9.08  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="fixed"
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWlxdcOobCwKCj4gVGhpcyBkcml2ZXIgbG9va3MgbXVjaCBiZXR0ZXIgbm93LiBUaGVyZSBp
cyBzdGlsbCBhIHBlbmRpbmcgY29tbWVudCBmcm9tCj4gU2FzaGlrbyBvbiB0aGUgYmluZGluZyBh
bmQgb24gdGhlIGRyaXZlciwgYW5kIHRoZW4gSSdsbCBkbyBvbmUgbW9yZQo+IHJldmlldywgYnV0
IGxvb2tzIGdvb2Qgb3ZlcmFsbC4KClRoYW5rcyBmb3IgdGhlIHJldmlldy4gSSd2ZSBhZGRyZXNz
ZWQgYm90aCBjb21tZW50cyBsb2NhbGx5IGZvciB2MTYuCgpUaGUgYmluZGluZyBub3cgYWNjZXB0
cyBTUEkgTk9SIGFuZCBTUEkgTkFORCBvbiBlaXRoZXIgY2hpcCBzZWxlY3QuCkkgdXNlZCBvbmVP
ZiB3aXRoIHRoZSB0d28gZmxhc2ggc2NoZW1hcyBzaW5jZSB0aGlzIGludGVyZmFjZSBpcwpkZWRp
Y2F0ZWQgdG8gZmxhc2guIEkgY2hlY2tlZCB0aGF0IGJvdGggdHlwZXMgcGFzcyB2YWxpZGF0aW9u
IG9uCkNTMCBhbmQgQ1MxIGFuZCB0aGF0IGEgbWlzbWF0Y2hlZCByZWcgaXMgcmVqZWN0ZWQuCgpU
aGUgZHJpdmVyIG5vdyB0YWtlcyBhbiBJL08gbXV0ZXggaW4gZXhlY19vcCgpIGJlZm9yZSBjaGVj
a2luZwp3aGV0aGVyIHRoZSBkZXZpY2UgaXMgZGV0YWNoZWQuIEl0IGhvbGRzIHRoZSBtdXRleCB0
aHJvdWdoIHRoZQp0cmFuc2ZlciBhbmQgSGFtbWluZyBjb3JyZWN0aW9uLiBUaGlzIGFsc28gY292
ZXJzIE9UUCBvcGVyYXRpb25zCnRoYXQgYnlwYXNzIHRoZSBjb250cm9sbGVyIGxvY2suIERldGFj
aCB0YWtlcyB0aGUgY29udHJvbGxlciBsb2NrCmFuZCB0aGVuIHRoZSBJL08gbXV0ZXgsIHNvIGl0
IHdhaXRzIGZvciBhbnkgdHJhbnNmZXIgdG8gZmluaXNoCmJlZm9yZSBtYXJraW5nIHRoZSBkZXZp
Y2UgZGV0YWNoZWQuCgpJIGFsc28gc2VudCB0aGUgTVREIGNvcmUgZml4IHNlcGFyYXRlbHkgWzFd
LiBJdCBub3cgY292ZXJzIGp1c3QKdGhlIGdldCBwYXRoLCBhcyBlYmUwYzQyZGMxNWEgYWxyZWFk
eSBoYW5kbGVzIHRoZSBwdXQgcGF0aCBpbgptdGQvbmV4dC4KClsxXSBodHRwczovL2xvcmUua2Vy
bmVsLm9yZy9hbGwvMjAyNjEyMTYtbXRkLWNhbGxiYWNrcy12Mi0xLWRhNTA4ODdhMjkyOUBnbWFp
bC5jb20vCgpUaGFua3MsCkZpbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
