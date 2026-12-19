# Almost existence of contractible closed characteristics over every nonaspherical base

**Theorem.** Let \(M^n\) be closed, connected and smooth. If \(\pi_\ell M\ne0\) for some \(\ell\ge2\), then the fundamental-group-sensitive Hofer–Zehnder capacity of its unit disk cotangent bundle is finite for every Riemannian metric. In particular, given a compact connected regular level \(\Sigma=H^{-1}(c)\) of a smooth Hamiltonian on \((T^*M,d\lambda)\), almost every energy in a sufficiently small open interval about \(c\) carries a nonconstant periodic Hamiltonian orbit in the regular collar of \(\Sigma\), contractible in \(T^*M\).

## The criterion and the plan

Let \(B=\mathcal L_0M\) be the component of contractible free loops, \(e:B\to M\) evaluation at zero, \(i:M\to B\) the constant section, \(\iota:*\to M\) a point, and \(Y=\Omega_0M\) the based-loop fiber. Write \(G=\pi_1M\), \(A=\pi_2M\). Thus \(Y\simeq\Omega\widetilde M\) is a connected H-space with \(\pi_1Y=A\).

We use the following established Floer-theoretic input, [Barraud, Damian, Humilière and Oancea, Proposition 6.7, Corollary 4.17 and Theorem K](https://arxiv.org/html/2404.07953v3#S6.SS2). For a closed manifold \(M\) it suffices to exhibit a differential graded local system \(\mathcal F\) on \(B\), with homology bounded below, and a class
\[
 \alpha\in H_*(M;i^*\mathcal F),\qquad
 i_*\alpha=0,\qquad \iota_!\alpha\ne0 .
\]
Here \(i_*\) takes values in \(H_*(B;\mathcal F)\), and the shriek \(\iota_!\) takes values in the homology of the fiber with the orientation twist and degree lowered by \(n\). The conclusion of that criterion is finiteness of the capacity in the theorem. We give the construction for arbitrary fundamental group and keep the orientation twist throughout.

When \(A\ne0\), characters or extensions of local systems give the requisite class. When \(A=0\), we use homology of \(Y\) over a field. The first infinite-dimensional group can be exploited by translating finite cycles in \(Y\). If every group is finite-dimensional, we use the algebra structure of the homology of the double loop space. The cases of finitely and infinitely many algebra generators use different coefficient systems.

## Reduction

Use local systems of chain complexes over a field \(k\) in the derived sense, with \(C[a]_j=C_{j-a}\). Equivalently one can use modules over the chains on the based loop space. Evaluation at a point is conservative and preserves colimits, and the free left adjoint has fiber the chains on paths from the point tensored with the input. The resulting monad is tensoring with loop chains, and the monadicity theorem applies since evaluation preserves geometric realizations. This identifies the derived system category with the derived module category, so maps may be represented by diagrams of strict DG module maps with quasi-isomorphisms inverted. Left and right conventions interchange by loop reversal. Homology is homology of the homotopy colimit, equivalently the derived tensor product with the trivial module. Every system used in the Floer criterion has homology bounded below.

For clarity we explain the comparison needed with the enriched Morse model in [Barraud et al., *Morse homology with DG coefficients*](https://arxiv.org/html/2308.06104). On finite-dimensional manifold models their complexes are tensor products with semifree resolutions (Remark 3.3.8). A coefficient map acts on the coefficient factor and quasi-isomorphisms give isomorphisms in homology (§4.3). The direct and shriek constructions are natural for such maps. In the formulas of §§9–10 one acts on the coefficient by the chain of paths attached to each incidence term, which commutes with every module map. The same applies to the continuation identifications, hence also to morphisms represented using inverses of quasi-isomorphisms. With coefficients concentrated in degree zero the point shriek gives the ordinary twisted point shriek by the spectral sequence or the local orientation definition.

Here is the corresponding argument for \(B\). Use the sequence of finite-dimensional models in §13.3 and the loop algebra \(S=C_*(\Omega B;k)\). On each model take the enriched Morse complex with the regular right \(S\)-module restricted along the model map, retaining the commuting left \(S\)-action. These complexes \(Q_m\) are semifree on the critical points as left \(S\)-modules, with filtration by Morse index. For a right coefficient \(N\) the complex on model \(m\) is \(N\otimes_S Q_m\). Indeed the twisting chains act by right multiplication on \(S\), as in Remark 4.3.3. The same description holds for the transition chain maps, using the direct-map formulas with the paths implementing the model identifications. In particular each matrix entry acting on a coefficient by right multiplication becomes a left-module map on the regular coefficient, with the usual tensor signs. One may take consecutive transition maps only. The mapping telescope \(Q\) is homotopically flat over \(S\) since sums and mapping cones of homotopically flat complexes have this property. Its homology is that of a point by the fibration calculation of Proposition 13.2.3 applied to paths in \(B\) starting at a fixed point, whose fiber at that point gives the regular module. The left \(H_0(S)\)-action on this degree-zero group is trivial since prepending a loop induces the identity on degree-zero homology of the connected path space. Equivalently this follows from the augmentation on chains. As \(S\) is nonnegatively graded, truncation now identifies \(Q\) with the trivial left module in the derived category. Thus the direct-limit homology, naturally in \(N\), is the homology of \(N\otimes_S Q\), as required. Field coefficients are allowed by restriction from field-valued loop chains to integral loop chains, since each free Morse complex tensored with a field-linear coefficient gives the same complex under that restriction. In particular, throughout the proof it suffices to compare homology groups and maps of coefficients.

Write \(o\) for the orientation system over \(k\). It suffices to construct a system \(F\) on \(B\) and a map \(u:k\to F\) nonzero on fiber homology such that for \(0\le j\le n\)
\[
 H_*(Y;F^{\otimes j})\xrightarrow{1\otimes u}
 H_*(Y;F^{\otimes(j+1)})\quad\text{is zero}. \tag{1}
\]
Tensor powers are over the field, with zeroth power the trivial system. All fibers satisfy (1) by transport. Filter homology on \(B\) by inverse images of a finite CW filtration of \(M\) of dimension \(n\). The relative groups for consecutive skeleta are sums of copies of fiber homology shifted by cell dimension, by excision and fiber homotopy triviality over a disk. Thus each step, also with \(e^*o\) tensored throughout, decreases filtration by at least one. The composite of \(n+1\) steps is zero.

Take \(\mathcal F=e^*o\otimes F^{\otimes(n+1)}\), and let \(\alpha\) be the image of \([M]_o\) under the coefficient map to \(i^*\mathcal F\). Naturality of the direct map gives \(i_*\alpha=0\). The shriek to a point sends \([M]_o\) to a generator, thus \(\alpha\) to a nonzero tensor power by Künneth. These are precisely the two conditions required.

## A geometric calculation on the fiber

Fix \(r\ge1\). Suppose \(\beta\in H_b(Y;D)\) is represented on a finite complex \(a:K\to Y\) with coefficients \(a^*D\). Let \(f:Z\to Y\) be pointed with \(Z\) connected. Write \(m\) for multiplication on \(Y\) and \(w=m(f,a):Z\times K\to Y\). Assume

* \(w^*D\simeq\operatorname{pr}_2^*a^*D\), with the unit identification on \(\{*\}\times K\),
* \(\lambda\in H^r(Y;k)\) is primitive, \(a^*\lambda=0\), and \(z\in H_r(Z;k)\) satisfies \(\langle\lambda,f_*z\rangle=1\).

Then \(\beta\) lies in the image of
\[
 \lambda\frown - : H_{b+r}(Y;D)\longrightarrow H_b(Y;D).
\]
Here primitivity means \(m^*\lambda=\operatorname{pr}_1^*\lambda+\operatorname{pr}_2^*\lambda\). It can be checked by pairing with homology cross products, even for infinite-dimensional homology, by field Künneth in homology and universal coefficients. To check the claim use \(w_*(z\times\beta_K)\), with \(\beta_K\) the chosen representative. Since \(w^*\lambda=\operatorname{pr}_1^* f^*\lambda\), the cap gives \(\beta\) up to sign. For a triangle
\[
 k\longrightarrow E_\lambda\longrightarrow k[1-r]
   \xrightarrow{\lambda} k[1],
\]
the coefficient map \(D\to D\otimes E_\lambda\) therefore kills \(\beta\). This follows by exactness, as the connecting map is the cap product just computed. More explicitly, the morphism \(k\to k[r]\) representing \(\lambda\), tensored with \(D\) and applied to homotopy colimits, defines the cap action. For an exterior product with the coefficient on the second factor and the class pulled from the first, it acts on the first factor alone by the tensor formula for homotopy colimits. In degree \(r\) on that factor it is the ordinary pairing evaluated in \(H_0(Z;k)\).

## Nonzero second homotopy

The evaluation sequence splits by the section, so \(\pi_1B=A\rtimes G\).

### Characters

Suppose a character \(\chi:A\to\mathbf C^\times\) and finitely many \(a_1,\ldots,a_d\in A\) satisfy that for each \(g\in G\) some \(\chi(g^{-1}a_i)\ne1\). On \(F=\prod_{g\in G}\mathbf C\) let \(G\) act by the left regular permutation and \(a\in A\) by diagonal entries \(\chi(g^{-1}a)\). These formulas satisfy the semidirect product relation. The vector of ones is fixed by \(G\), so defines a coefficient map on the constant section. Partition the indices according to the first \(i\) with the indicated inequality. On each subproduct the action of \(a_i\) minus the identity is invertible. On homology of \(Y\) with those coefficients it is zero. Indeed, multiply every point of \(Y\) on the left by a loop representing \(a_i\), giving a homotopy from the identity to itself whose transport at the basepoint is \(a_i\). The homotopy axiom with coefficients gives the assertion. One may use Moore loops for a strict unit. The finite partition thus gives \(H_*(Y;F)=0\), without commuting an infinite product with homology. Filtering by the base gives \(H_*(B;e^*o\otimes F)=0\). The twisted fundamental class from the vector of ones has nonzero point shriek, as required.

If \(A\) has an element \(a\) of infinite order, embed the countable-dimensional rational vector space \(A\otimes\mathbf Q\) linearly in \(\mathbf R\), and compose with the real exponential. Countability follows from the countable CW type of the universal cover and Hurewicz in degree two. The single element \(a\) works. Otherwise choose a prime \(p\) with \(A[p]\ne0\). If \(A/pA\) is finite-dimensional and nonzero, use a nontrivial character of this quotient and lifts of a basis. If \(A[p]\) is finite-dimensional and nonzero, extend a nontrivial character of that subgroup to \(A\) by divisibility of \(\mathbf C^\times\), and use a basis of the subgroup. In both cases translates of a basis remain a basis.

### Infinite-dimensional first positive homology of the fiber

Let \(k=\mathbf F_p\). Assume \(V=H_r(Y;k)\) is infinite-dimensional and \(\widetilde H_j(Y;k)=0\) for \(j<r\), \(r\ge1\). Regard \(V\) and its algebraic dual \(V^*\) as systems on the base via monodromy. There exists
\[
 \sigma\in H^r(B,iM;e^*V)
\]
restricting to the identity in \(\operatorname{Hom}_k(H_r(Y;k),V)\). In the relative Serre sequence for the section the fiber is the pair \((Y,*)\), all rows below \(r\) vanish, and this identity is invariant in column zero. Since every possible outgoing differential lands below that row and no differential enters column zero, the edge map hits the identity. Pairing with \(e^*V^*\) gives a triangle
\[
 k\xrightarrow{u}F\longrightarrow e^*V^*[1-r]\longrightarrow k[1].
\]
The map \(u\) is nonzero at a point.

On \(Y\), for each finite-dimensional \(U\subset V^*\) let \(F_U\) be the pullback extension along \(U\hookrightarrow V^*\). The filtered colimit is \(F|_Y\). Any class at stage \(j\) of (1) is represented using \(D=F_U^{\otimes j}\) and a finite \(a:K\to Y\), since taking tensor powers over the field and homology with local coefficients commute with filtered colimits. One may use finite subcomplexes of a CW model for \(Y\).

Let \(Z\) be the homotopy fiber of \(Y\to K(U^*,r)\) representing evaluation \(V\to U^*\). Its image on \(H_r\) contains the kernel of evaluation. For \(r=1\), this is the connected cover for the kernel of the surjection on fundamental groups, and each vector in the indicated kernel is represented by a loop lifting to it. For \(r>1\), use the Serre sequence for \(K(U^*,r-1)\to Z\to Y\). The only possible differential from \((r,0)\) is the transgression to \((0,r-1)\). By comparison with the path fibration this is evaluation up to the canonical transgression isomorphism. Translation on the fiber induces trivial monodromy. Hence the image is infinite-dimensional.

Writing \(f:Z\to Y\) for the projection, choose \(x=f_*z\) in that image outside \(a_*H_r(K;k)\) and choose \(\lambda\in V^*\) killing this latter subspace with \(\lambda(x)=1\). Every class of degree \(r\) is primitive by Künneth and the lower-degree vanishing. Thus \(w^*F_U\simeq\operatorname{pr}_2^*a^*F_U\), since the extension classes agree. Normalize the identification on the basepoint slice by composing with the inverse of its restriction pulled back from \(K\). The geometric calculation applies and \(E_\lambda\to F|_Y\) preserving the unit is induced by \(1\mapsto\lambda\). This proves (1).

To finish the torsion cases, if \(A/pA\) is infinite-dimensional, take \(r=1\). In the remaining case \(A/pA=0\) and \(A[p]\) is infinite-dimensional. Then \(H_1(Y;k)=0\), while \(H_2(Y;k)\) surjects onto \(\operatorname{Tor}^{\mathbf Z}_1(A,k)=A[p]\) by universal coefficients. Take \(r=2\).

## Simply connected fiber with some infinite-dimensional Betti space

Suppose \(A=0\), and let \(r\) be the first degree of infinite-dimensional \(k\)-homology of \(Y\), with \(k=\mathbf Q\) or \(\mathbf F_p\). Then \(r\ge2\). Put \(q=r-1\) and \(R=C_*(\Omega Y;k)\). The vector spaces \(H_j(R)\) for \(j<q\) are finite-dimensional. Indeed, in the path-loop homology sequence of \(Y\), the column-zero term \(H_j(\Omega Y;k)\), for \(j>0\), must be exhausted by incoming differentials from bidegrees \((s,j-s+1)\), \(2\le s\le j+1\). The sources are finite-dimensional by induction when \(j<q\).

On \(B\), consider \(P=i_!k\), the homotopy left Kan extension of the trivial system on the constant section. Its fiber at a loop is chains on paths from the section to that loop, allowing the initial point to vary. On \(Y\) this is the free system from the basepoint with fiber \(R\). Indeed the square of the point, \(Y,M,B\) is homotopy cartesian: the homotopy pullback is the fiber of \(e\circ i=\mathrm{id}_M\) at the chosen point. Base change for homotopy colimits gives the assertion, or one can use the same description by paths. Define
\[
 F=(\tau_{\le q}P)^\vee,\qquad u:k\to F
\]
by pointwise homological truncation and field duality, dualizing the augmentation. The map is nonzero on \(H_0\), since \(Y\) is simply connected.

On \(Y\) this \(F\) is a filtered colimit of systems of finite total homology. For a finite-dimensional subspace \(U\subset H_q(R)^*\), take the cofiber of the composite
\[
 (\operatorname{ann}U)[q]\longrightarrow H_q(R)[q]
    \longrightarrow\tau_{\le q}P|_Y
\]
and dualize the cofiber to get \(F_U\). Here the top homology object is an ordinary constant system up to shift since \(Y\) is simply connected. The resulting colimit comparison is an isomorphism on each homology group, including degree \(-q\) by the union of the \(U\)'s.

Represent a class in (1) using \(D=F_U^{\otimes j}\) and a finite complex \(a:K\to Y\). The system \(m^*D\) on \(Y\times K\), where the second input of \(m\) is restricted along \(a\), is classified as a family on \(K\) by a based map
\[
 h:Y\to B\operatorname{Aut}(a^*D).
\]
Indeed a family of local systems is a functor from \(Y\) into the groupoid of systems on \(K\) and equivalences, and the component of \(a^*D\) is this classifying space. Lift \(h\) to the simply connected cover \(T\) and let \(f:Z\to Y\) be the homotopy fiber inclusion of the lift. Then \(Z\) is connected and the required identification on \(Z\times K\) holds by construction.

The positive homotopy groups of \(\Omega T\) are finite-dimensional vector spaces over \(k\), vanishing in all sufficiently high degrees. They are the positive homotopy groups of the endomorphism complex of \(a^*D\) on \(K\), since equivalences are a union of components of the mapping space. The complex of sections of the pointwise endomorphism system has finite total homology by the finite cell structure of \(K\). Hence each \(H_i(\Omega T;k)\) is finite-dimensional. For this last fact use the finite Postnikov tower, whose stages have Eilenberg–Mac Lane fibers with finite Betti numbers. For a finite elementary abelian group the degree-one classifying space has a simplicial model finite in each degree. For a finite-dimensional rational vector space the degree-one assertion follows by writing it as a filtered union of free abelian groups of fixed finite rank. In either case higher degrees follow by iterating the classifying space construction for abelian group models and the bar filtration. Monodromy in this Postnikov calculation is trivial since \(\Omega T\) is a connected H-space.

Now \(\operatorname{im}(f_*:H_r(Z;k)\to H_r(Y;k))\) has finite codimension. In the Serre sequence of \(\Omega T\to Z\to Y\), no differential enters \((r,0)\), and all possible targets are finite-dimensional by minimality of \(r\). The space of products in \(H_r(Y;k)\) of two positive-degree classes is likewise finite-dimensional. Choose \(x=f_*z\) outside its sum with \(a_*H_r(K;k)\), then choose \(\lambda\in H^r(Y;k)\) annihilating that sum with \(\lambda(x)=1\). The annihilation of products gives primitivity by Künneth.

Finally there exists a map \(E_\lambda\to F|_Y\) carrying the unit to \(u\). At the basepoint split the triangle defining \(E_\lambda\) and project to \(k\). By adjunction this extends to a map to the cofree system \(P^\vee|_Y\), since duality takes the free path system to the cofree one. On the unit this map is the dual augmentation, by the same adjunction. Both the map and its unit restriction factor compatibly through \(\tau_{\ge -q}(P^\vee|_Y)=F|_Y\) by the truncation adjunction. The geometric calculation kills the representative in \(H_*(Y;D\otimes E_\lambda)\). Applying \(D\otimes E_\lambda\to (F|_Y)^{\otimes(j+1)}\) now kills the original class after applying \(1\otimes u\). This proves (1) in the stated infinite-dimensional case.

## The finite-type case

Assume \(A=0\). Choose \(k=\mathbf Q\) or \(k=\mathbf F_p\) so that \(\widetilde H_*(\widetilde M;k)\ne0\). Indeed the first nonzero higher homotopy group gives a nonzero positive integral homology group of the universal cover by Hurewicz. A nontorsion element is detected rationally, and a nonzero \(p\)-torsion subgroup is detected by universal coefficients in the next degree. By the preceding case we may assume every \(H_b(Y;k)\) finite-dimensional. Set
\[
 R=C_*(\Omega Y;k),\qquad H=H_*R.
\]
The path-loop induction above gives finite-dimensionality of each \(H_b\). Moreover \(H_0=k\) and some \(H_b\), \(b>0\), is nonzero. Otherwise the path fibration of \(Y\) makes \(Y\) acyclic over \(k\), and the path fibration of \(\widetilde M\) then makes \(\widetilde M\) acyclic as well, a contradiction.

Let \(P=i_!k\) as above, using the homotopy left Kan extension, and let \(\mathcal R=i^*P\). In this notation the exclamation mark on a coefficient system denotes left Kan extension, whereas on homology classes it denotes the shriek. On \(M\) the system \(\mathcal R\) is chains on the family of pointed spheres \(\Omega_x^2 M\). Indeed a path in \(B\) starting at a varying constant loop and ending at the constant loop at \(x\) is a map from a cylinder with both ends collapsed separately, sending the terminal pole to \(x\). This gives a fiberwise identification in the mapping-path model. Pinching spheres gives a product, associative and commutative up to homotopy, natural over \(M\). Its fiber is the double-loop Pontryagin product. In particular \(H\) is a connected graded-commutative and graded-cocommutative Hopf algebra, with diagonal coproduct. These constructions also provide the natural fiberwise doubling map by the diagonal followed by multiplication.

### Finitely many algebra generators

For an ordinary local system \(E\) over \(M\), suppose there is a map
\[
 k[d]\longrightarrow \mathcal R\otimes E
 \tag{2}
\]
nonzero on fiber homology in degree \(d>0\). Use \(\mathcal F=P\otimes e^*(o\otimes E)\), and take \(\alpha\) to be the image of \([M]_o\) shifted by \(d\) via (2). Naturality gives nonzero point shriek. The projection formula for Kan extension and composition of homotopy colimits give
\[
 H_{n+d}(B;\mathcal F)=H_{n+d}(M;o\otimes E)=0.
\]
Explicitly, pulling the second factor inside the path model for \(P\) transports it back along each path and restricts it to \(i(M)\). Taking the homotopy colimit over endpoints leaves the initial point in \(M\) and contractible choices of paths from it. Thus (2) suffices.

We find (2) by the cohomological spectral sequence for sections over the finite-dimensional base,
\[
 E_2^{a,-b}=H^a(M;\mathcal H_b(\mathcal R)\otimes E),
 \qquad d_s:(a,-b)\mapsto(a+s,-b-s+1).
\]
Here \(\mathcal H_b\) denotes the fiber homology system. The sequence converges with a finite filtration to cohomology of derived sections in degree \(a-b\), equivalently maps out of \(k[b-a]\). A permanent nonzero element in column zero lifts to a map nonzero on fibers, because the edge map restricts sections to a point and no differential enters column zero. This spectral sequence can be constructed by filtering sections by the skeleta of a finite triangulation. The relative terms are cellular cochains with the indicated graded coefficients after taking internal homology. For the product, a section trivialized on the \((a-1)\)-skeleton paired externally with one trivialized on the \((b-1)\)-skeleton of another copy is trivialized on the union of the two corresponding coordinate subspaces. That union contains the \((a+b-1)\)-skeleton for the product CW structure. Pull back along a cellular approximation to the diagonal, using its homotopy to the diagonal to transport coefficients. This gives a pairing of filtered sections, with the Leibniz rule on each page by the tensor differential. On the second page it is the ordinary local-coefficient cup product followed by the fiber homology multiplication. Consequently associativity and graded commutativity on that page pass to the later pages by taking homology. This argument uses only a multiplication morphism of derived systems inducing the requisite multiplication on fiber homology.

If \(H\) is finite-dimensional in total, use the highest positive degree \(d\) and \(E=\mathcal H_d(\mathcal R)^*\). The identity tensor gives a nonzero invariant in column zero, with no possible nonzero target.

Over \(\mathbf Q\), the [connected cocommutative Hopf algebra theorem of Milnor and Moore](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Milnor-Moore.pdf) identifies \(H\) with the enveloping algebra of its primitives. Their graded Lie bracket vanishes by graded commutativity. Hence \(H\) is the free graded-commutative algebra on its primitive space, which is finite-dimensional when \(H\) is finitely generated. Take \(d\) to be the largest primitive degree, \(E\) the dual of the corresponding primitive system, and use its identity tensor included in \(\mathcal H_d(\mathcal R)\otimes E\). The doubling map acts on that tensor by 2 and on products of length \(l\) by \(2^l\), since each primitive has coproduct \(v\otimes1+1\otimes v\) and the doubling operation is multiplicative on homology. All targets of outgoing differentials have fiber degree greater than \(d\). In each such degree the primitive-length decomposition is natural under transport and all eigenvalues differ from 2. This remains true after base cohomology and passage to invariant subquotients. Naturality with respect to doubling proves permanence.

Over \(\mathbf F_p\), the [Borel structure theorem, Milnor and Moore, Theorem 7.11](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Milnor-Moore.pdf#page=46) for a connected graded-commutative Hopf algebra of finite type over a perfect field expresses \(H\), as an algebra, as a graded tensor product of monogenic factors, polynomial, truncated polynomial or exterior. Thus if \(H\) is finitely generated and infinite-dimensional there is a polynomial generator \(x\) of some degree \(t>0\), even when \(p\) is odd. Put \(V=\mathcal H_t(\mathcal R)^*\). Use the sections sequence for \(\mathcal R\otimes\operatorname{Sym} V\), grading the symmetric algebra by weight and placing it in chain degree zero. All computations may be made separately at finite weights, where the coefficient systems are finite in each degree. On the second page the identity tensor \(v\) in column zero and weight one has nonzero \(p^a\)-th power for every \(a\ge0\). In a basis of \(H_t\) containing \(x\), the coefficient of the pure power of its dual variable is \(x^{p^a}\ne0\).

On each page \(s\ge2\), if a power \(v^{p^a}\) has reached that page, its \(p\)-th power is a cycle by the derivation rule in characteristic \(p\). There is no sign obstruction since \(t\) is even for odd \(p\). No boundary enters column zero, so that next power survives to page \(s+1\), still nonzero. After finitely many steps \(s>n\) and no further differential can leave column zero. Taking a surviving power of weight \(w\), we obtain (2) with \(E=\operatorname{Sym}^w V\) and \(d=tw\).

### Infinitely many algebra generators

Use the same algebra decomposition in characteristic \(p\), or the primitive decomposition over \(\mathbf Q\). Write \(H=\bigotimes_{\nu\in I}T_\nu\) with infinitely many positive-degree generators, with only finitely many in any bounded range of degrees. This is an algebraic tensor product, the union over finite subsets. Let \(DH\) be the degreewise field dual with opposite grading and the dual regular right action. Then
\[
 \operatorname{Tor}^H_*(DH,k)=0
 \tag{3}
\]
in all internal degrees. To prove this, for \(S\subset I\) finite write \(H_S=\bigotimes_{\nu\in S}T_\nu\). Embed \(DH_S\) by dualizing the projection augmenting all factors outside \(S\). Every finite chain in the normalized two-sided bar complex belongs to such a finite-stage subcomplex, by degreewise finite type. A cycle at this stage maps to zero on bar homology after adjoining just one factor \(T_\nu\) outside \(S\). Indeed the Künneth identification for tensor products of augmented algebras sends the induced map to the exterior product with the degree-zero class of the augmentation functional \(\epsilon_\nu\) in \(\operatorname{Tor}^{T_\nu}_0(DT_\nu,k)\). This identification follows by tensoring free bar resolutions for the two factors, or by the bar shuffle map, which sends a tensor with a length-zero functional to the stated inclusion. If \(y\) generates \(T_\nu\) and \(\delta_y\) extracts its coefficient, then \(\delta_y(y a)=\epsilon_\nu(a)\) for every \(a\). Thus \(\epsilon_\nu\) is, up to sign, the bar boundary of \(\delta_y[y]\) and vanishes in coinvariants. In particular a cycle \(z\) from the original finite stage becomes the boundary of the shuffle of \(z\) with that length-one chain, up to sign. This proves (3).

Consider temporarily \(P^\vee\) without a lower bound. On \(Y\) it is the cofree system from a point. In the loop-module model it is the dual of the regular module, with reversal of loops switching the action convention. On homology this gives precisely the dual regular module up to the isomorphism induced by the antipode. We claim
\[
 H_*(Y;P^\vee|_Y)=0.
\]
Compute by the direct-sum two-sided DG bar complex with the dual regular coefficient, loop algebra \(R\) and trivial module. The bar construction computes the derived tensor product by its free resolution, with the usual extra degeneracy contracting the augmented resolution. At fixed bar length the internal homology is the bar term for \(DH,H,k\), by field duality and Künneth. The next differential is the algebraic bar differential. Although the coefficient is unbounded below, no convergence assumption is needed. A cycle is a finite sum with largest length \(l\). Its top component is internally closed and its internal class is a cycle for the bar differential, by the equation one length lower (at length zero the bar differential is automatically zero). By (3) choose a length-\(l+1\) internally closed representative whose bar differential agrees with that top component modulo an internal boundary. Subtract its total boundary and then the total boundary of a length-\(l\) correction. No length above \(l-1\) remains. Induction to length zero proves the claim.

Filtering over the finite base therefore gives \(H_*(B;e^*o\otimes P^\vee)=0\) in ordinary derived homology. Set \(F_a=(\tau_{\le a}P)^\vee\) for integers \(a\ge0\). The natural map \(\operatorname{colim}_a F_a\to P^\vee\) is an equivalence since in each homology degree the fiber comparison eventually is an isomorphism. Homotopy colimits over \(B\) and homology commute with this filtered colimit. For each \(a\), the dual augmentation gives a class \(\alpha_a\in H_n(M;i^*(e^*o\otimes F_a))\) from \([M]_o\), with nonzero point shriek. The images \(i_*\alpha_a\) are compatible by naturality in coefficients. Their colimit group is zero by the calculation above, so already at some finite \(a\) the image of \(i_*\alpha_0\), namely \(i_*\alpha_a\), vanishes. This last system is bounded below and supplies the criterion. The unbounded dual was used only in the algebraic colimit calculation.

## From finite capacity to the specified collar

The coefficient constructions exhaust all cases. The cited Floer criterion gives finite capacity for every disk cotangent bundle, as a change in radius can be realized by rescaling the metric. The base has dimension at least two. A compact connected regular hypersurface here separates and has one relatively compact side, as in [Barraud et al., Remark 1.3](https://arxiv.org/html/2404.07953v3#S1.SS2). Indeed a nonseparating hypersurface would meet a loop in one transverse point modulo two, impossible since \(H_{2n-1}(T^*M;\mathbf F_2)=0\). The two-sided collar gives at most two components and the complement of a sufficiently large disk bundle is connected.

Use the flow of a vector field with \(dH(V)=1\) near the compact level to choose a collar. Take \(s=\pm(H-c)\) with the sign chosen to increase toward the unbounded side. For \(|s|<2\delta\) the leaves are compact and regular, and the relatively compact domains \(U_s\) bounded by them increase with \(s\). Fix a closed disk bundle \(W\) containing \(\overline U_{\delta}\) in its interior.

Here are the details of the local capacity argument, following the convention of [Barraud et al., Definition 6.1](https://arxiv.org/html/2404.07953v3#S6.SS1). For \(|s|<\delta\) let \(C(s)\) be the supremum of \(-\min K\) over smooth autonomous Hamiltonians supported compactly in \(U_s\), constant at their minimum on a nonempty open set and without nonconstant orbits of period at most one contractible in \(W\). Thus \(C\) is nondecreasing and bounded by the finite capacity of \(W\). At almost every \(s\) there is \(D\ge0\) finite such that \(C(s+h)\le C(s)+Dh\) for all sufficiently small \(h>0\), by differentiability of monotone functions.

Fix such \(s\). For each small \(h\) choose \(K\) as above with \(-\min K>C(s)-h\). Let \(\rho:\mathbf R\to[0,1]\) be a smooth nondecreasing cutoff equal to zero for inputs at most \(1/4\) and one for inputs at least \(3/4\). On \(U_s\) subtract \((D+2)h\) from \(K\). On the layer with collar coordinate \(t\in[s,s+h]\) set the new function equal to
\[
 -(D+2)h\left(1-\rho\big((t-s)/h\big)\right)
\]
and extend by zero beyond the layer. This is smooth, compactly supported in \(U_{s+h}\), and still constant on an open minimum set. Its negative minimum exceeds \(C(s+h)\). There must therefore be a fast nonconstant orbit contractible in \(W\). Such an orbit can only be in the layer, since the inner vector field is unchanged and the separating constant neighborhoods consist of rest points. In the layer it lies on a single leaf and its vector field is a constant multiple of \(X_H\) there. Hence it provides an orbit of \(X_H\) on a leaf between \(s\) and \(s+h\) of period at most \((D+2)\sup|\rho'|\), with the same contractibility.

As \(h\) tends to zero, these periods are bounded away from zero by finitely many flow boxes for the nonvanishing \(X_H\) on a compact subcollar. Pass to a subsequence with converging initial points and periods. Smooth dependence of the flow gives a nonconstant periodic orbit on the leaf \(s\). Reparametrized on a common circle the loops converge uniformly, so the limit is freely homotopic in \(T^*M\) to all sufficiently late loops by short geodesic interpolation. It is contractible there. The affine change \(s=\pm(H-c)\) preserves null sets. We have obtained the assertion with \(\varepsilon=\delta\), independently of the behavior of \(H\) outside the collar. \(\square\)
