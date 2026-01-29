use std::arch::x86_64::{__m256i, _mm256_cmpeq_epi8, _mm256_loadu_si256, _mm256_movemask_epi8};
use std::mem;

pub fn count_whitespaces_std(s: &str) -> usize {
    s.chars().filter(|&c| c == ' ').count()
}

pub fn count_whitespaces_bytes(s: &str) -> usize {
    // Bytes iterator skips the chars boundary check
    s.bytes().filter(|&b| b == b' ').count()
}

pub fn count_whitespaces_loop(s: &str) -> usize {
    let mut count = 0;

    // Explicit loop
    for b in s.bytes() {
        count += (b == b' ') as usize
    }

    count
}

pub fn count_whitespaces_chunk(s: &str) -> usize {
    const BYTES: usize = 32;

    let mut count = 0;
    let bytes = s.as_bytes();
    // 256 bits chunks processing. Hints the compiler to use vectorization.
    let (prefix, chunks, suffix) = unsafe { bytes.align_to::<[u8; BYTES]>() };

    for &b in prefix {
        count += (b == b' ') as usize;
    }

    for bytes in chunks {
        for &b in bytes {
            count += (b == b' ') as usize;
        }
    }

    for &b in suffix {
        count += (b == b' ') as usize;
    }

    count
}

/// # Safety
///
/// Caller must ensure the CPU supports AVX2 features
#[target_feature(enable = "avx2")]
pub fn count_whitespaces_avx2(s: &str) -> usize {
    const BYTES: usize = 32;
    const SPACES_MASK: __m256i = unsafe { mem::transmute([{ b' ' as i8 }; BYTES]) };

    let mut count = 0;
    let bytes = s.as_bytes();
    // 256 bits SIMD processing
    let (prefix, chunks, suffix) = unsafe { bytes.align_to::<[u8; BYTES]>() };

    for &b in prefix {
        count += (b == b' ') as usize;
    }

    if !chunks.is_empty() {
        for bytes in chunks {
            let x = unsafe { _mm256_loadu_si256(bytes.as_ptr() as *const _) };

            let r = _mm256_cmpeq_epi8(x, SPACES_MASK);
            let r = _mm256_movemask_epi8(r);

            count += r.count_ones() as usize;
        }
    }

    for &b in suffix {
        count += (b == b' ') as usize;
    }

    count
}

#[cfg(test)]
mod tests {
    use crate::{
        count_whitespaces_avx2, count_whitespaces_bytes, count_whitespaces_chunk,
        count_whitespaces_loop, count_whitespaces_std,
    };

    const TEST_STR: &str = "";
    const TEST_STR_0: &str = "\0";
    const TEST_STR_3: &str = "I contains many whitespaces";
    const TEST_STR_6: &str = "\0🦀\0 🦀\0 \0🦀\0 🦀\0 \0🦀\0 🦀\0 \0🦀";
    const TEST_STR_256: &str = unsafe { str::from_utf8_unchecked(&[{ b' ' }; 256]) };

    #[test]
    fn test_std() {
        let count = count_whitespaces_std(TEST_STR);
        assert_eq!(count, 0);

        let count = count_whitespaces_std(TEST_STR_0);
        assert_eq!(count, 0);

        let count = count_whitespaces_std(TEST_STR_3);
        assert_eq!(count, 3);

        let count = count_whitespaces_std(TEST_STR_6);
        assert_eq!(count, 6);

        let count = count_whitespaces_std(TEST_STR_256);
        assert_eq!(count, 256);
    }

    #[test]
    fn test_bytes() {
        let count = count_whitespaces_bytes(TEST_STR);
        assert_eq!(count, 0);

        let count = count_whitespaces_bytes(TEST_STR_0);
        assert_eq!(count, 0);

        let count = count_whitespaces_bytes(TEST_STR_3);
        assert_eq!(count, 3);

        let count = count_whitespaces_bytes(TEST_STR_6);
        assert_eq!(count, 6);

        let count = count_whitespaces_bytes(TEST_STR_256);
        assert_eq!(count, 256);
    }

    #[test]
    fn test_loop() {
        let count = count_whitespaces_loop(TEST_STR);
        assert_eq!(count, 0);

        let count = count_whitespaces_loop(TEST_STR_0);
        assert_eq!(count, 0);

        let count = count_whitespaces_loop(TEST_STR_3);
        assert_eq!(count, 3);

        let count = count_whitespaces_loop(TEST_STR_6);
        assert_eq!(count, 6);

        let count = count_whitespaces_loop(TEST_STR_256);
        assert_eq!(count, 256);
    }

    #[test]
    fn test_chunk() {
        let count = count_whitespaces_chunk(TEST_STR);
        assert_eq!(count, 0);

        let count = count_whitespaces_chunk(TEST_STR_0);
        assert_eq!(count, 0);

        let count = count_whitespaces_chunk(TEST_STR_3);
        assert_eq!(count, 3);

        let count = count_whitespaces_chunk(TEST_STR_6);
        assert_eq!(count, 6);

        let count = count_whitespaces_chunk(TEST_STR_256);
        assert_eq!(count, 256);
    }

    #[test]
    fn test_avx2() {
        if is_x86_feature_detected!("avx2") {
            let count = unsafe { count_whitespaces_avx2(TEST_STR) };
            assert_eq!(count, 0);

            let count = unsafe { count_whitespaces_avx2(TEST_STR_0) };
            assert_eq!(count, 0);

            let count = unsafe { count_whitespaces_avx2(TEST_STR_3) };
            assert_eq!(count, 3);

            let count = unsafe { count_whitespaces_avx2(TEST_STR_6) };
            assert_eq!(count, 6);

            let count = unsafe { count_whitespaces_avx2(TEST_STR_256) };
            assert_eq!(count, 256);
        }
    }
}
