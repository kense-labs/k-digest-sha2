import std;
import digest_sha2 from "..";

fn main() {
    var s = digest_sha2::sha256_init(); digest_sha2::sha256_update(s, "a"); digest_sha2::sha256_update(s, "bc"); let raw = digest_sha2::sha256_final(s); var hex: u8[>..] = []; digest_sha2::hex_encode(raw[..], hex); assert(hex == "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad");
    assert(digest_sha2::sha256_hex("") == "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855");
    var m120 = str(""); for i in 120 { m120.push(97); }
    let h1 = digest_sha2::sha256_hex(m120);
    var s2 = digest_sha2::sha256_init(); digest_sha2::sha256_update(s2, m120[..30]); digest_sha2::sha256_update(s2, m120[30..]);
    let raw2 = digest_sha2::sha256_final(s2); var hex2: u8[>..] = []; digest_sha2::hex_encode(raw2[..], hex2);
    assert(h1[..] == hex2[..]);
    var s3 = digest_sha2::sha256_init(); var blk64: u8[64] = [0; 64]; digest_sha2::sha256_block(s3, blk64[..]); assert(s3.h[0] != 0x6a09e667);
    print("E2E OK");
}
