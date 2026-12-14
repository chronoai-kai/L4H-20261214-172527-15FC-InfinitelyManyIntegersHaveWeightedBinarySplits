# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős–Graham weighted binary splits for infinitely many positive integers

## Original statement

    For a positive integer $n$, let $P(n)$ mean that there exist an integer $t\ge 2$ and pairwise distinct positive integers $a_1,\ldots,a_t$ satisfying
    $$\frac{n}{2^n}=\sum_{k=1}^t \frac{a_k}{2^{a_k}}.$$
    Are there infinitely many positive integers $n$ for which $P(n)$ holds?

## Source or original work

    Erdős and Graham, Old and New Problems and Results in Combinatorial Number Theory, 1980, printed page 63.

## Definitions and assumptions

    Take $n,t,a_1,\ldots,a_t$ to be positive integers. The sum is an equality in $\mathbb{Q}$.

## Source attribution

Authors: Paul Erdős, Ronald L. Graham

Location: 1980 monograph, printed page 63, first question after the displayed finite sum.

In his 1988 article, Erdős reported a proof communicated by Cusick in June 1987. Borwein and Loring gave an explicit family in 1990. Linmiao Xu formalized the affirmative answer in Lean.

Previous manuscript commit: `b776005c927f36a19ec3c4c1b6764fff8cbe578c`

## 中文题名

Erdős–Graham 问题：无穷多个正整数的加权二进制拆分

## 中文题面

对正整数 $n$，设 $P(n)$ 表示存在整数 $t\ge 2$ 和两两不同的正整数 $a_1,\ldots,a_t$，使得
$$\frac{n}{2^n}=\sum_{k=1}^t \frac{a_k}{2^{a_k}}.$$
满足 $P(n)$ 的正整数 $n$ 是否有无穷多个？

## 中文假设

$n,t,a_1,\ldots,a_t$ 都是正整数。等式在有理数域 $\mathbb{Q}$ 中成立。

## 中文来源说明

Erdős 与 Graham，《组合数论中的新旧问题和结果》，1980 年，印刷第 63 页。

## Mathematical value

The target records infinitude with the original distinctness and minimum length conditions.

## 中文价值说明

目标保留项的互异性与最小项数，并精确表达满足条件的整数有无穷多个。
