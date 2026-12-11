Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988748;
	b=Y+OpTkMM1+7wpFhMZGenDiCAO3195nCyubO6pFZWuj+0Oc2ZbcPq21K8GC6C+4qHIQYc
	 b+L9aFH2aJEL5dzjC2aL9jiPJVczq4u8keLthii9WsZncqzIsQQTEKNSRPknR6PV7Xwjo
	 FdRHaJqOwWhkJnG20ZKKGSARBEYaeGRfjs0n1AAwx6CJsoRQTeHkkvsQo6aPOleaTMiEN
	 rybJzsg877XyCcm4tPRlyaIhTB9zmhXMLGWA00OfHsi65MkvHPYEG5Pnoa5KatqnyQ+tE
	 OgxMSD7ZSwF9/eMmmnrD28CFVvhyh4cBectNWbcBW5raxg3bkqOBLscHq1tSQ9iWj1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988748;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ZJ0U8jaSNnyZTP6UM7c7cv9CTzzz/zeSUWoi0r3B/l0=;
	b=hKTbxFfiaugYjvTKoqfdTHWnTIYJdMPQhrHMbKj8GhAeieHp7l5Kz9QzXK+6z27pWMGx
	 4mumb5+X+BejV6PXzRfkb3Hr1kAFswAaC/pzZwdU7AATSiCML1JoYeYhm8vX77ReDu+2y
	 f653W1Kcmf71JcNvxzcrSpG6wQ/kWoCl27A3S0lA9g9bBZJuUlKvVnZGWMQwXi7CRP8Na
	 q8YieGPxfj63fQjUPBpx0XdNmDsV8zQfQ+K6N9zdrEE8jw+Vo4444Wr9M5UY1hIWZhJM+
	 qosBV7cP5fi7t0PjBVzjreEQTVmFxEFXHicpHIbGSuFCrFkxsFDAWxPDiPBg0UNkGyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dz4Q2prn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99465606A31A
	for <autofs@vger.kernel.org>; Fri, 11 Dec 2026 11:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dz4Q2prn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CEB91F0092B;
	Fri, 11 Dec 2026 11:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988748;
	bh=ZJ0U8jaSNnyZTP6UM7c7cv9CTzzz/zeSUWoi0r3B/l0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Dz4Q2prniaDg1jn0Ximbj9j3qINYjDla5vDAgQHFHpZVCOT7l0ohc1Jcf6XoHvco5
	 SNWFT9LOFHCdbrLBiODVdpd5emuXncQ+7VSR8FugSgHa4bXAuye0AJPktDyUT3a1jd
	 Gpgw+xQJR5DqdnM/rkNhmCPo9S4Kk05G5GhTaSAEdVtLO1zK2GRUO6xbV2imYnPt4E
	 QoQyMbGgCEkmiJZF2/oLB3xv2waR+SciOzIkMoHi0P5aG26F3D/Mip4mjKB+E5AywD
	 hAXWdwexEfock7JkdY1ClcIxsAA6KQtjc5VfEe2X1U3I0ltho5822n4d+MtyBxk0hH
	 tmpH6AFhKyKtg==
From: Christian Brauner <brauner@kernel.org>
To: Ian Kent <raven@themaw.net>, Andrew Morton <akpm@linux-foundation.org>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: autofs@vger.kernel.org
In-Reply-To: <179682111576.1891884.11098169350984420946@skku.edu>
References: <179682111576.1891884.11098169350984420946@skku.edu>
Subject: Re: [PATCH v2] autofs: use a generation counter for expiry waiters
Message-Id: <20261211-passt-luftbefeuchtung-podium-ef26c213752e@brauner>
Date: Fri, 11 Dec 2026 12:32:25 +0100
X-Mailing-List: autofs@vger.kernel.org
List-Id: <autofs.vger.kernel.org>
List-Post: <mailto:autofs@vger.kernel.org>
List-Help: <mailto:autofs+help@vger.kernel.org>
List-Subscribe: <mailto:autofs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:autofs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:autofs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Wed, 09 Dec 2026 22:19:54 +0900, Kyuwon Cho wrote:
> autofs_expire_direct() and autofs_expire_indirect() call
> init_completion() on the per-dentry expire_complete each time they
> select the dentry for expiry.  The daemon may issue two consecutive
> forced AUTOFS_IOC_EXPIRE_MULTI calls on the same dentry, the second as
> soon as the first returns.  A path walker in ->d_manage() that waited
> in autofs_wait() for the first expire may have been woken but not run
> yet when the second expire calls init_completion() again.
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[1/1] autofs: use a generation counter for expiry waiters
      https://git.kernel.org/vfs/vfs/c/7264e1a12b1e

