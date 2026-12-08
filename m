Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717778;
	b=ykFSYG0DWVPfSqNZ2lknLBXvSLQssYUa7zfJiwzcMQ+WJzavSQpy4EnAFmZ+/4bkzyfI
	 tvG/XKiSWGh+YgCKa99eNbKBlqgCUCeEzetmhgPPVuWHmCJ6e+9IuZNadBqZAsR2enYAf
	 gXEhX0AEemefcQsz4HuseurCDDFAbT9IgoTTKE6IBcIcRTzd0C5dCkcYYYBb+rVQXCXhV
	 lRAVOQxdtXa9PN2Wdx2h8XgpAmwqaBG7BKgvqYhmNTNH2ixUqUupAYMQEbHHOFI1V5oxA
	 7QuZ+87jKQAhtRayUR+jqQfV/YWbrDdMTWbcki4E09IctNETDA1B7sOS1qRVadXHWCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717778;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Autocrypt:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=xD7bJjmunbbHELKNiKfxxI39rgHyDB83tYOdGFFOg/U=;
	b=fyIkgbDN8E4gVR2/mYmZhQc8X7yRhd3TBucdKVBtzMwQ6u8pWFjABldN2g8ZVVKOUTN6
	 62s3LilxM4pPAm3JtCYboR0RL6M5cg52VkGQS9djK92Zr0SlkRrsNgJlkfYanzqQPZ/id
	 /TCkc521p5BNaN9D3g+jMfUIC1PzPoU1jDyv079c7CbwSsHiNxZVFyP7/IlVNRtXa5q0s
	 r15qGNpPAYLHg6pXZpWBxqjsaHjnRoaXL6zH/16Nj4RGidYWLuqUNZUTHAZYD0lb3jvFi
	 bpXSzvSMoP72exeLeTUTACbfYjrIS583A/oAe4MIixQChRl9MWTt+iBRj8qqWaRFS+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=themaw.net;
	spf=pass smtp.mailfrom=themaw.net;
	dkim=pass header.d=themaw.net header.i=@themaw.net header.a=rsa-sha256 header.s=fm3 header.b=Zr6ViMCK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xHe2t77t;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3AB606A31D
	for <autofs@vger.kernel.org>; Tue,  8 Dec 2026 08:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=themaw.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=themaw.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=themaw.net header.i=@themaw.net header.a=rsa-sha256 header.s=fm3 header.b=Zr6ViMCK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xHe2t77t
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 02EF2EC01B0
	for <autofs@vger.kernel.org>; Tue,  8 Dec 2026 03:16:17 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Tue, 08 Dec 2026 03:16:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=themaw.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796717776;
	 x=1796804176; bh=xD7bJjmunbbHELKNiKfxxI39rgHyDB83tYOdGFFOg/U=; b=
	Zr6ViMCKR4Kj3l+VG0cl4HKDVM9sfc44aEf6++bYZaTBcqQqsn0norcNPWHinGFw
	luihWaqA4EVBEJndkio0fITH4XoaYZGuCX7Dw7ye7W5d0STB2MJfDSAHUl2P8EkD
	cGylyjNlx2xDyoJ7GQF6wIMlQ5tZokLSH+nZbTTsAh+sG4D28H2wloLbH5kST+PM
	1wpvYYkJZecBBmlhdU+9/Y4gn8bXhFVCVOSjCEeSkX5kBdY1qF6W2Pl8eN8UWjHX
	EKqlddUtg2yohUSujfvzUIe7QEkl2CmsF1hffidzQGm64Zkn8XMH+YbMiaIYppae
	mUYJDASttnnCTVheG+iwRw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796717776; x=
	1796804176; bh=xD7bJjmunbbHELKNiKfxxI39rgHyDB83tYOdGFFOg/U=; b=x
	He2t77tVzxRLJTyzJrtpowQVuY1dLfHioeQukKWzReeWm8+rE+eV9WDu+DlCW32y
	1gBVFgw1jl7S4JHfSCw9KY/z5cI2qhlovQy6R7asIg/A77DiVI9DUOr9Kp7ob0q7
	eK5mJvdZKPS75Op9sHRQjfL+13V/YP36y7o2/MJqgRK/czc8Q4b+pCNsBGhPSpoB
	rzjrXfNZFq88t9EehiY63B1wClwJ7d1L3I4sseZcvz3fHvFpINqPzB5hAAyKtmf/
	4sYG1tBVDjA0NeM1sRTPdwbas8te7mx1S1/Pe0fTH15exzc3AKBczG/tVtlwHSSP
	cMJtk+HDyIwHuuUHbV7wg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=themaw.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796717776; d=themaw.net;
	mf=PHJhdmVuQHRoZW1hdy5uZXQ+;
	rt=PGF1dG9mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:M2Q9iqUdVGIDTyblySORVcems53uWzkHkA+ZPFT98QhiXif
	SSF3PTQ9kTKP/H8uwaxMy4eeydmBv9kwHtMMKtTGGD+ddtXYb8KYxCnxyeMKCrRj
	e4+IZoB9CW2JBSuAG+QRs7DvkgXGgaBA+3FHPuquqPf1gaWXnMpweg6AxdmSMKGj
	EtD42FACG2ZYvzTnSpf31d3PUE5A3O3HTtjRbEEOCsdsPfCRf3eJ1nKSOpQdZNHA
	w7rymQI8pxLMgL/CPfHdWym5q3FQQN3d7dF01y4yzYL7vaMbotRPUmcH9iYmuT9V
	G3o5eSa6G55hEIjgwNzxfGYSN1NcOxTHLEUmkgg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=autocrypt,cc,content-transfer-encoding,content-type,date,
	feedback-id,from,in-reply-to,message-id,mime-version,references,
	subject,to,user-agent;
Message-Instance: m=1; h=sha256:8I2pxlXXBKCfGOhdxOqogRwJT/CxEuoP42hTTffyGWc=:xD7bJjmunbbHELKNiKfxxI39rgHyDB83tYOdGFFOg/U=;
X-ME-Sender: <xms:z7wXa36N4Ia-NX1YV3DVwVxpw-ua5NMuVMD-9D3DdKYpqDlsfFTEVA>
    <xme:z7wXa0VqtZK3OU7dp0NXXy3_9cIrVNalupdOdvfyy4oIsYZ6aAm1dN8-i59OP6zW-
    VTOe95xitBIxdrYe_zyq9dKiLH74e81wZ_BeJ9YcGaI_8VGeA>
X-ME-Received: <xmr:z7wXa71F0nYOJ10oTGbcxvTBarQQRvC5IKdhtaShgn63N6ZMLx0bvASqZmkpo1uZ9AVU6UqdNztpyS4nfun-9d2nkqk8adb_vFe9ZeuXFdyq9Un0ROGG4wdeKg>
X-ME-Proxy-Cause: dmFkZTGAMFLEOrzngsPhd28jguzsLXdV6htT9IFIdM2ijjLXrqWbAhYzwuEAR4YvrSnZ+H
    zOti6IzKzMAJGskOoTHzGFKpFTZWEcd7rML491ndBfWlGQF1vcUuHCQ3yrgKoLCirnmr4j
    6wx2SLZ/PMlMKDmtv+9kfSYEgGffVa2DsU6Wuqt3VIVsBf/pSC4qF6vS+H4lI+8NxKieON
    ZtAHjF4fMopiNnuMsBGViESMhS15k+xrHVT3uh6K7VTAulbc7U9kfRtpQCD2uIG9uc97ue
    6lQC6o4zR+rk3m5TyoaGUssVhKo6tOwoI7xjWPRHyH4Uw80eGAl/pjyYC8mHrVnKO8ZKAI
    CKxpLsCLe0/wjoV7AYYnQQfYrp4WZd+WbJ0Zw3dfFZCD/nKHcReIOD7sVdJMp3g4Ajrofe
    7sHOk9kNFFi6Jdc6yO2dx1OjT7/VRgNJUY39tumQZaMwxUhj4rLWW1tEwXRZsX8D+VfMFR
    fiCotQ2Z4a03Y3672wAgxafMi26RRtlPjg16x7gCskiXrLAMm47AHvp4jOmAGkLw9WFLcU
    d2NocFxj05k8BvH+yPUOBfnSgRTOHQjwQRrLy91Vuew0akl6jcRBnhbf7J7LtJGwzDGi42
    EjQ2/cpkuLvRDIPHZsXT7r+DIEj7Toc7Yfnxt9zjL1OlRWdw/uDCMsIw+tHg
X-ME-Proxy: <xmx:z7wXax0DNpsA7suzHocQOSVtw-462U4B39NjtImAwzs51jxMlwTJcw>
    <xmx:z7wXa-_c6As7Fy9yaeuEXX2ueBRLh0rGcR_KhesrpczQzwQlJIK18A>
    <xmx:z7wXa-1MikGO3exEBZq05K5lWjd9l_nxpfMDqJf0hpiDbEylI17DwA>
    <xmx:z7wXa7-4TgfGjjlWQsaftx0aRLDbknFOik5aCGV0nJk2I1mLlE5ksQ>
    <xmx:0LwXa8W8j5Zwgc_-0lfZvAxYPbFRCGj0qPZCsLb0Vo6wjpEOXxdPXJT_>
Feedback-ID: i31e841b0:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 03:16:14 -0500 (EST)
Message-ID: <5579fd16bb285fcc0a038c92614215e99c1e6a9a.camel@themaw.net>
Subject: Re: [PATCH] autofs: use a generation counter for expiry waiters
From: Ian Kent <raven@themaw.net>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, Andrew Morton
 <akpm@linux-foundation.org>
Cc: autofs@vger.kernel.org
Date: Tue, 08 Dec 2026 16:16:11 +0800
In-Reply-To: <32310399d247d46ba7e431989af5517135a602ef.camel@themaw.net>
References: <179614474316.1073622.11322846050700317549@skku.edu>
	 <32310399d247d46ba7e431989af5517135a602ef.camel@themaw.net>
Autocrypt: addr=raven@themaw.net; prefer-encrypt=mutual;
 keydata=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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45app1) 
X-Mailing-List: autofs@vger.kernel.org
List-Id: <autofs.vger.kernel.org>
List-Post: <mailto:autofs@vger.kernel.org>
List-Help: <mailto:autofs+help@vger.kernel.org>
List-Subscribe: <mailto:autofs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:autofs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:autofs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-08 at 14:46 +0800, Ian Kent wrote:
> On Fri, 2026-12-04 at 01:43 +0900, Kyuwon Cho wrote:
> > Every expiry calls init_completion() on the per-dentry completion.=C2=
=A0
> > A
> > waiter woken by the previous expiry can still be linked to its
> > waitqueue
> > when the next expiry resets the waitqueue head.=C2=A0 A waiter can also
> > return
> > from autofs_wait() after complete_all() but reach
> > wait_for_completion()
> > after the next init_completion(), losing the completion and
> > blocking
> > indefinitely:
>=20
> I'll need some time to understand what your describing.
>=20
> At first glace it sounds wrong but it's also possible a bad actor may
> be able to instrument this or I don't quite get the problem, not sure
> yet.

I still don't understand the case that's being described but, after
re-reading the above paragraph, I will say that expires for a given
mount are synchronous as are mounts (because it makes it simpler and
it fits in well with expected operation behaviours). I really don't
know where these next and last expires are coming from as all waiters
for a given expire wait or progress together and should be synchronised
under a mutex. If you can describe the scenario clearly there maybe
races with path walkers (->d_manage()) prior to talking the lock or
after the lock is released which may be what I'm missing.

Unfortunately the description is unclear.

You haven't provided a reproducer that I can look at to understand
the cause of the case your describing.

>=20
> Ian
> >=20
> > =C2=A0 INFO: task test:117 blocked for more than 2 seconds.
> > =C2=A0 Call Trace:
> > =C2=A0=C2=A0 __schedule (kernel/sched/core.c:7437)
> > =C2=A0=C2=A0 schedule (kernel/sched/core.c:7529)
> > =C2=A0=C2=A0 schedule_timeout (kernel/time/sleep_timeout.c:75)
> > =C2=A0=C2=A0 wait_for_completion (kernel/sched/completion.c:153)
> > =C2=A0=C2=A0 autofs_expire_wait (fs/autofs/expire.c:521)
> > =C2=A0=C2=A0 do_expire_wait (fs/autofs/root.c:275)
> > =C2=A0=C2=A0 autofs_d_manage (fs/autofs/root.c:445)
> >=20
> > The detached waiter-list manifestation was also observed as:
> >=20
> > =C2=A0 BUG: spinlock already unlocked on CPU#1, test/135
> > =C2=A0 Call Trace:
> > =C2=A0=C2=A0 do_raw_spin_unlock.cold (kernel/locking/spinlock_debug.c:1=
41)
> > =C2=A0=C2=A0 _raw_spin_unlock_irq (kernel/locking/spinlock.c:229)
> > =C2=A0=C2=A0 wait_for_completion (kernel/sched/completion.c:153)
> > =C2=A0=C2=A0 autofs_expire_wait (fs/autofs/expire.c:521)
> >=20
> > Initialize a waitqueue once with the autofs inode info and track
> > completed
> > expiries with a sequence number.=C2=A0 Waiters snapshot the sequence
> > while
> > the
> > expiry flag is protected by fs_lock and wait for it to change.=C2=A0
> > Starting
> > another expiry no longer resets shared waiter state.
> >=20
> > Fixes: 6e60a9ab5f5d ("autofs4: fix direct mount pending expire
> > race")
> > Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> > ---
> > The issue was found by an LLM-guided test generator that we are
> > developing as a research prototype.=C2=A0 The reproducer mounts an
> > indirect
> > autofs instance and schedules two expiry generations around a path
> > walker.=C2=A0 Without the patch the walker can miss the first generatio=
n
> > and
> > remain in wait_for_completion(); with the patch it observes the
> > sequence
> > change and returns.
> >=20
> > Found and tested on mainline fe6ff8d5d675 (v7.4-rc5, with lockdep);
> > the
> > patch is against mainline 19cc08c1a6a6.
> >=20
> > =C2=A0fs/autofs/autofs_i.h |=C2=A0 4 ++--
> > =C2=A0fs/autofs/expire.c=C2=A0=C2=A0 | 13 ++++++++-----
> > =C2=A0fs/autofs/inode.c=C2=A0=C2=A0=C2=A0 |=C2=A0 1 +
> > =C2=A03 files changed, 11 insertions(+), 7 deletions(-)
> >=20
> > diff --git a/fs/autofs/autofs_i.h b/fs/autofs/autofs_i.h
> > index 4fd555528c5d..7729a876545d 100644
> > --- a/fs/autofs/autofs_i.h
> > +++ b/fs/autofs/autofs_i.h
> > @@ -23,7 +23,6 @@
> > =C2=A0#include <linux/mutex.h>
> > =C2=A0#include <linux/spinlock.h>
> > =C2=A0#include <linux/list.h>
> > -#include <linux/completion.h>
> > =C2=A0#include <linux/file.h>
> > =C2=A0#include <linux/magic.h>
> > =C2=A0#include <linux/fs_context.h>
> > @@ -59,7 +58,8 @@ struct autofs_info {
> > =C2=A0=09struct dentry=09*dentry;
> > =C2=A0=09int=09=09flags;
> > =C2=A0
> > -=09struct completion expire_complete;
> > +=09wait_queue_head_t expire_wait;
> > +=09unsigned long expire_seq;
> > =C2=A0
> > =C2=A0=09struct list_head active;
> > =C2=A0
> > diff --git a/fs/autofs/expire.c b/fs/autofs/expire.c
> > index 5c2d459e1e48..de7d3dc7c137 100644
> > --- a/fs/autofs/expire.c
> > +++ b/fs/autofs/expire.c
> > @@ -296,7 +296,6 @@ static struct dentry
> > *autofs_expire_direct(struct
> > super_block *sb,
> > =C2=A0=09=09if (!autofs_direct_busy(mnt, root, timeout, how))
> > {
> > =C2=A0=09=09=09spin_lock(&sbi->fs_lock);
> > =C2=A0=09=09=09ino->flags |=3D AUTOFS_INF_EXPIRING;
> > -=09=09=09init_completion(&ino->expire_complete);
> > =C2=A0=09=09=09spin_unlock(&sbi->fs_lock);
> > =C2=A0=09=09=09return root;
> > =C2=A0=09=09}
> > @@ -481,7 +480,6 @@ static struct dentry
> > *autofs_expire_indirect(struct super_block *sb,
> > =C2=A0found:
> > =C2=A0=09pr_debug("returning %p %pd\n", expired, expired);
> > =C2=A0=09ino->flags |=3D AUTOFS_INF_EXPIRING;
> > -=09init_completion(&ino->expire_complete);
> > =C2=A0=09spin_unlock(&sbi->fs_lock);
> > =C2=A0=09return expired;
> > =C2=A0}
> > @@ -491,6 +489,7 @@ int autofs_expire_wait(const struct path *path,
> > int rcu_walk)
> > =C2=A0=09struct dentry *dentry =3D path->dentry;
> > =C2=A0=09struct autofs_sb_info *sbi =3D autofs_sbi(dentry->d_sb);
> > =C2=A0=09struct autofs_info *ino =3D autofs_dentry_ino(dentry);
> > +=09unsigned long expire_seq;
> > =C2=A0=09int status;
> > =C2=A0=09int state;
> > =C2=A0
> > @@ -513,12 +512,14 @@ int autofs_expire_wait(const struct path
> > *path,
> > int rcu_walk)
> > =C2=A0=09=09goto retry;
> > =C2=A0=09}
> > =C2=A0=09if (state & AUTOFS_INF_EXPIRING) {
> > +=09=09expire_seq =3D ino->expire_seq;
> > =C2=A0=09=09spin_unlock(&sbi->fs_lock);
> > =C2=A0
> > =C2=A0=09=09pr_debug("waiting for expire %p name=3D%pd\n",
> > dentry,
> > dentry);
> > =C2=A0
> > =C2=A0=09=09status =3D autofs_wait(sbi, path, NFY_NONE);
> > -=09=09wait_for_completion(&ino->expire_complete);
> > +=09=09wait_event(ino->expire_wait,
> > +=09=09=09=C2=A0=C2=A0 READ_ONCE(ino->expire_seq) !=3D
> > expire_seq);
> > =C2=A0
> > =C2=A0=09=09pr_debug("expire done status=3D%d\n", status);
> > =C2=A0
> > @@ -564,7 +565,8 @@ int autofs_expire_run(struct super_block *sb,
> > =C2=A0=09/* avoid rapid-fire expire attempts if expiry fails */
> > =C2=A0=09ino->last_used =3D jiffies;
> > =C2=A0=09ino->flags &=3D
> > ~(AUTOFS_INF_EXPIRING|AUTOFS_INF_WANT_EXPIRE);
> > -=09complete_all(&ino->expire_complete);
> > +=09ino->expire_seq++;
> > +=09wake_up_all(&ino->expire_wait);
> > =C2=A0=09spin_unlock(&sbi->fs_lock);
> > =C2=A0
> > =C2=A0=09dput(dentry);
> > @@ -596,7 +598,8 @@ int autofs_do_expire_multi(struct super_block
> > *sb, struct vfsmount *mnt,
> > =C2=A0=09=09/* avoid rapid-fire expire attempts if expiry
> > fails
> > */
> > =C2=A0=09=09ino->last_used =3D jiffies;
> > =C2=A0=09=09ino->flags &=3D
> > ~(AUTOFS_INF_EXPIRING|AUTOFS_INF_WANT_EXPIRE);
> > -=09=09complete_all(&ino->expire_complete);
> > +=09=09ino->expire_seq++;
> > +=09=09wake_up_all(&ino->expire_wait);
> > =C2=A0=09=09spin_unlock(&sbi->fs_lock);
> > =C2=A0=09=09dput(dentry);
> > =C2=A0=09}
> > diff --git a/fs/autofs/inode.c b/fs/autofs/inode.c
> > index 066c16f2ea56..c7b574153aaf 100644
> > --- a/fs/autofs/inode.c
> > +++ b/fs/autofs/inode.c
> > @@ -17,6 +17,7 @@ struct autofs_info *autofs_new_ino(struct
> > autofs_sb_info *sbi)
> > =C2=A0=09if (ino) {
> > =C2=A0=09=09INIT_LIST_HEAD(&ino->active);
> > =C2=A0=09=09INIT_LIST_HEAD(&ino->expiring);
> > +=09=09init_waitqueue_head(&ino->expire_wait);
> > =C2=A0=09=09ino->last_used =3D jiffies;
> > =C2=A0=09=09ino->sbi =3D sbi;
> > =C2=A0=09=09ino->exp_timeout =3D -1;
