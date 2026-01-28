#![feature(test)]
extern crate test;

use count_whitespace::{
    count_whitespaces_avx2, count_whitespaces_bytes, count_whitespaces_chunk,
    count_whitespaces_loop, count_whitespaces_std,
};
use std::hint::black_box;
use test::Bencher;

/// 100x "Hello world!"
const BENCH_STR: &str = "Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world! Hello world!";

#[bench]
fn bench_std(b: &mut Bencher) {
    b.iter(|| {
        black_box(count_whitespaces_std(black_box(BENCH_STR)));
    });
}

#[bench]
fn bench_bytes(b: &mut Bencher) {
    b.iter(|| {
        black_box(count_whitespaces_bytes(black_box(BENCH_STR)));
    });
}

#[bench]
fn bench_loop(b: &mut Bencher) {
    b.iter(|| {
        black_box(count_whitespaces_loop(black_box(BENCH_STR)));
    });
}

#[bench]
fn bench_chunk(b: &mut Bencher) {
    b.iter(|| {
        black_box(count_whitespaces_chunk(black_box(BENCH_STR)));
    });
}

#[bench]
fn bench_avx2(b: &mut Bencher) {
    if is_x86_feature_detected!("avx2") {
        b.iter(|| {
            black_box(unsafe { count_whitespaces_avx2(black_box(BENCH_STR)) });
        });
    }
}
