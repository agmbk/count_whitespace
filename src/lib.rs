pub fn count_whitespaces_std(s: &str) -> usize {
    s.chars().filter(|&c|c == ' ').count()
}

#[cfg(test)]
mod tests {
    use crate::count_whitespaces_std;

    const TEST_STR: &str = "";
    const TEST_STR_3: &str = "I contains many whitespaces";

    #[test]
    fn test_std() {
        let count = count_whitespaces_std(TEST_STR);
        assert_eq!(count, 0);

        let count = count_whitespaces_std(TEST_STR_3);
        assert_eq!(count, 3);
    }
}