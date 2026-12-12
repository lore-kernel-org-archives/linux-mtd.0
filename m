Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AB5606A325
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 06:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0ivOHbnU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyryXoak
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pzbhlZSbKTgR2JizWxWuGRH+XGeF01z+rcvf/PzwWX8=; b=0ivOHbnUl6A165kg+Xy9591liu
	tar/5wc4D2E5PWzoMQJ8moQedvQQOyYOgEq2bGUjpYZPB8buq+4N/AIByfbhg409isIWrSvO9Qpzc
	zTI3pyqIu024huV5XI8lmt95rzcxfRnuhE9FlgRjDt0pqJCcxvI43V0MKEYXNKSwsxL41v+ff/h2B
	UdqfEwSykuaFJ835JZj+aNbC+QmQo1xvOj3soTuDaR5NkbPI//UrcOjUw6FITiKjiqgbsTsRcBMu3
	8hrVJuadrgE1W73xR0vOyxBYqTS154Qug1nf9/YGYLsFKVVSyxfPfcavogpA0Q4yaQPtAaFJwSkyi
	Y5x8qC1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGcS-00000002aom-1TOb;
	Sat, 12 Dec 2026 06:30:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGcQ-00000002anS-3dEX
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 06:30:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 03A65611AA;
	Sat, 12 Dec 2026 06:30:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797057005;
	b=OshgJjAwWWkhpPzoVc8Gs4dOG3L/mE6i3k5JZnxLlI7YVFhA3Wvg4BOXL6mkh9xCKUKw
	 paaYkXE6kWiQ76ZB6Yf7f490XurXkcRFIwfsSaCp+fKbDpJE+zhGC7Hsw4X1cwY4LFsTH
	 8wbgtwUPKJa4V6NXcpgYUVEqEJuQZFOoyQeKUSyfaXRZNcQCTdACy7sx6yUq0DR2o4II5
	 y6numVf0gFFkzYrDdLFdvXy9xNx9+NfeRPuUF6hhkkfgL/PctD2U4Eew/NGHjBZIJs5Ug
	 j4al9b94CKD6FHc9mVNTX7wfVmGwD9aGV7Sn9tPd4aZayWZ8sii2T0xhkE4TRkeWc+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797057005;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=r68myJP87fafKO+lYVnORYWQeLuX9PFfAo86JSXfLwc=;
	b=AIDrjsE5yFAWCT9zV04WSxufdJK2o9C5NVFjDjZVcGCQr9wcOiQU2jU8I/Y6BItgz8Vp
	 HIz0IK9km1igkbJAoD9wjo9w+sSyEj79dlC7JrMFhHC2kw3Uwu5dKkbvgFmvBgylyKXiF
	 Mey6zl1uuyRb4ptbgs4596xpRpFBX1Tqj+D7GIvLPtGtyD1/Jt4BbcryOvXKTbr1YAbSf
	 tSRFMDckpgP/DYr0TQnHpE+I2cFeccgO/5KkWoBRzVTkMEwpSEf2oBMX5EoUSmiAshwU7
	 Zz06/pSJpXa4xeuO77ANkb1Le6QEuDB4hDeR/4I9CAmNqwckqN7E/3bqO7KU2+0H6lg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 32BB61F01562;
	Sat, 12 Dec 2026 06:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057005;
	bh=r68myJP87fafKO+lYVnORYWQeLuX9PFfAo86JSXfLwc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=OyryXoakBzSl0RQ8r6Q3wsTxPQV0d/lg81OQgY0g2Za+o6cQoxEh50EBYLCKhP46N
	 TH9rmh4OMXz5ZNse26kA+IpPGFl7GICzRijXS1BeUXoGU2m4z0AilnD5A9OeUAijEQ
	 jkebOiZghfkHcodOGqlUEHG6wqBPAuOuYXBFtqTueNkNUMsDw4Fi1NOY9ASnQGrWHd
	 qPQmJrRY8D86fGTcjoBBOB17YJAcoVJWyLU/C0CHlcyPfPcnDDRAJc6KMxt6ms6HqB
	 VT2nqi0bxnBiOxX4mrCY3IotMonFCF9Qq+Ti1r2OiqfV88MW6u4cEmcCxfpb+r+dPX
	 FD9hKesFK3QbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8BA0852AE6;
	Sat, 12 Dec 2026 06:30:04 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH RFC 0/2] mtd: Keep the owner pinned during device callbacks
 and review unregister
Date: Sat, 12 Dec 2026 09:30:03 +0300
Message-Id: <20261212-mtd-callbacks-v1-0-66268d573fdc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mj3dySFN3kxJycpMTk7GJd47S01CRLo0TDpOQUJaCegqLUtMwKsHn
 RSkFuzkqxEMHi0qSs1OQSkElKtbUAc2bdWnYAAAA=
X-Change-ID: 20261212-mtd-callbacks-3ffeb92a1bcd
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: James Hilliard <james.hilliard1@gmail.com>, 
 linux-mtd@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797057003; l=2284;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=NyZDMUzdAW17vP4rbDOr4SSCMnfMI4zYwiQfqsimazY=;
 b=b/hfOS7nMssmjR2Ay/I2TCot3KvlTOf40DiXiEKI3GxbZWEVT9phQTQ1HBNF74GJr4UtpwwWd
 vjaUYHiXf9eAVh/9PokuI60TlZksEik12ibw1saFuBBWyvdDyoIsmpj
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This RFC grew out of the CS7542 NAND review [1] and the discussion
about retaining an MTD object across unbind [2]. The controller has
managed hardware resources. An open partition can keep a separate
reference to the chip state until the last close.

Patch 1 moves the existing module reference around both driver
callbacks. This lets a driver drop its last private reference in
_put_device() without having to manage a second module reference in
the callback. The driver still has to stop I/O before its registers
and clocks go away. Is this the right contract for these hooks?

Patch 2 is a separate question about error handling. When removing a
partition returns -ENODEV, the partition walk continues, but the
caller skips removal of the registered master. Should we finish that
step and preserve the partition error, or treat a missing partition
as an invariant violation? I have no reproducer for a missing entry
in normal use. This path was tested with an injected return value.

Neither patch changes virtual concatenation or converts drivers away
from managed resources.

Testing on v7.4-rc6 included ARM builds and a host harness compiled
with GCC and Clang. It exercised the three MTD core functions with
stubbed module, reference and unregister operations, including failed
gets and the two partitioned-master settings. On a Securifi Almond+
the combined RAM kernel with the local CS7542 driver removed and
restored 16 read-only partitions. Samples from two partitions matched
after rebind. All files were closed before unbind on the board.

OpenAI Codex helped review the lifetime rules, draft the changes and
this message, and run the build, harness and board checks.

[1] https://lore.kernel.org/all/sashiko-outbox-258556@kernel.org/
[2] https://lore.kernel.org/all/878q26k5g0.fsf@bootlin.com/

---
Fil Dunsky (2):
      mtd: Hold the owner across the device callbacks
      mtd: Finish removing the master if a partition was already absent

 drivers/mtd/mtdcore.c | 35 ++++++++++++++++++++---------------
 1 file changed, 20 insertions(+), 15 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261212-mtd-callbacks-3ffeb92a1bcd

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
