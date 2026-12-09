//! A bounded executable cross-check for Guard.lean, not a proof.
fn guard(limit: usize, addr: usize) -> Option<usize> {
    (addr < limit).then_some(addr)
}

fn main() {
    for addr in [0, 3, 4] {
        match guard(4, addr) {
            Some(i) => println!("{addr}: accepted index {i}"),
            None => println!("{addr}: rejected"),
        }
    }
}

#[cfg(test)]
mod tests {
    use super::guard;

    #[test]
    fn finite_cross_check() {
        for limit in 0..=32 {
            let legal: Vec<_> = (0..limit).collect();
            for addr in 0..=65 {
                match guard(limit, addr) {
                    Some(found) => {
                        assert_eq!(found, addr);
                        assert!(found < limit);
                        assert!(legal.contains(&addr));
                    }
                    None => assert!(!legal.contains(&addr)),
                }
            }
        }
    }

    #[test]
    fn zero_length_and_machine_boundary() {
        assert_eq!(guard(0, 0), None);
        assert_eq!(guard(usize::MAX, usize::MAX - 1), Some(usize::MAX - 1));
        assert_eq!(guard(usize::MAX, usize::MAX), None);
    }
}
