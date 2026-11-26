//! Console display modes used by this title when it sizes its own resources.
//! The cap is applied to the prepared image before Windows maps it.

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Cap {
    P540,
    P720,
    P1080,
}

impl Cap {
    pub fn parse(value: &str) -> Option<Self> {
        match value {
            "960x540" => Some(Self::P540),
            "1280x720" => Some(Self::P720),
            "1920x1080" => Some(Self::P1080),
            _ => None,
        }
    }

    pub fn dimensions(self) -> (u32, u32) {
        match self {
            Self::P540 => (960, 540),
            Self::P720 => (1280, 720),
            Self::P1080 => (1920, 1080),
        }
    }
}

// Signature for the five consecutive 60 Hz modes, as identified in the
// soldsawn fork (037ef58). Only the dimensions in those records are edited.
const MODES: [(u32, u32); 5] = [
    (1280, 720),
    (1664, 936),
    (1920, 1080),
    (2560, 1440),
    (3840, 2160),
];

fn signature() -> [u8; 80] {
    let mut pattern = [0; 80];
    for (record, (w, h)) in pattern.chunks_exact_mut(16).zip(MODES) {
        for (word, value) in record.chunks_exact_mut(4).zip([w, h, 60, 1]) {
            word.copy_from_slice(&value.to_le_bytes());
        }
    }
    pattern
}

pub fn cap_modes(read_only_data: &mut [u8], cap: Cap) -> Result<usize, &'static str> {
    let pattern = signature();
    let mut hits = memchr::memmem::find_iter(read_only_data, &pattern);
    let offset = hits.next().ok_or("console mode table missing")?;
    if hits.next().is_some() || offset % 4 != 0 {
        return Err("ambiguous or unaligned console mode table");
    }
    let (width, height) = cap.dimensions();
    let records = &mut read_only_data[offset..offset + pattern.len()];
    let mut changed = 0;
    for (record, (w, _)) in records.chunks_exact_mut(16).zip(MODES) {
        if w > width {
            record[..4].copy_from_slice(&width.to_le_bytes());
            record[4..8].copy_from_slice(&height.to_le_bytes());
            changed += 1;
        }
    }
    Ok(changed)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn caps_only_dimensions_above_the_requested_mode() {
        for (cap, count) in [(Cap::P540, 5), (Cap::P720, 4), (Cap::P1080, 2)] {
            let mut bytes = [vec![0xac; 8], signature().to_vec(), vec![0xac; 8]].concat();
            assert_eq!(cap_modes(&mut bytes, cap), Ok(count));
            let (max_w, max_h) = cap.dimensions();
            for (record, (w, h)) in bytes[8..88].chunks_exact(16).zip(MODES) {
                let expected = [w.min(max_w), h.min(max_h), 60, 1];
                assert!(
                    record
                        .chunks_exact(4)
                        .zip(expected)
                        .all(|(a, b)| a == b.to_le_bytes())
                );
            }
            assert_eq!(bytes[..8], [0xac; 8]);
            assert_eq!(bytes[88..], [0xac; 8]);
        }
    }

    #[test]
    fn refuses_an_unknown_layout_before_making_any_change() {
        for mut bytes in [
            signature()[..79].to_vec(),
            signature().repeat(2),
            [vec![0], signature().to_vec()].concat(),
        ] {
            let before = bytes.clone();
            assert!(cap_modes(&mut bytes, Cap::P720).is_err());
            assert_eq!(before, bytes);
        }
    }
}


/// Experimental output pool sizing for the observed 720p configuration.
/// Preserve the alternate allocation and all original bounds checks.
pub fn cap_output_pool(text: &mut [u8], cap: Cap) -> Result<bool, &'static str> {
    if cap != Cap::P720 {
        return Ok(false);
    }

    let pattern = [
        0xb8, 0x00, 0x00, 0x20, 0x05,
        0xb9, 0x00, 0x00, 0x00, 0x04,
        0x48, 0x8d, 0x15, 0x0a, 0x7d, 0x22, 0x03,
        0x49, 0x89, 0xf8,
        0x48, 0x0f, 0x45, 0xc8,
    ];

    let mut hits = memchr::memmem::find_iter(text, &pattern);
    let offset = hits.next().ok_or("output pool signature missing")?;

    if hits.next().is_some() {
        return Err("ambiguous output pool signature");
    }

    text[offset + 6..offset + 10]
        .copy_from_slice(&0x00800000u32.to_le_bytes());

    Ok(true)
}

#[cfg(test)]
mod output_pool_tests {
    use super::*;

    #[test]
    fn patches_only_verified_720p_pool() {
        let original = vec![
            0xb8, 0x00, 0x00, 0x20, 0x05,
            0xb9, 0x00, 0x00, 0x00, 0x04,
            0x48, 0x8d, 0x15, 0x0a, 0x7d, 0x22, 0x03,
            0x49, 0x89, 0xf8,
            0x48, 0x0f, 0x45, 0xc8,
        ];

        let mut bytes = original.clone();
        assert_eq!(cap_output_pool(&mut bytes, Cap::P720), Ok(true));

        let mut expected = original.clone();
        expected[6..10].copy_from_slice(&0x00800000u32.to_le_bytes());
        assert_eq!(bytes, expected);

        for cap in [Cap::P540, Cap::P1080] {
            let mut bytes = original.clone();
            assert_eq!(cap_output_pool(&mut bytes, cap), Ok(false));
            assert_eq!(bytes, original);
        }

        for mut bytes in [original[..23].to_vec(), original.repeat(2)] {
            let before = bytes.clone();
            assert!(cap_output_pool(&mut bytes, Cap::P720).is_err());
            assert_eq!(bytes, before);
        }
    }
}
