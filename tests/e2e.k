import std;
import digest_sha2 from "..";

fn main() {
    var s = digest_sha2::sha256_init(); digest_sha2::sha256_update(s, "a"); digest_sha2::sha256_update(s, "bc"); let raw = digest_sha2::sha256_final(s); var hex: u8[>..] = []; digest_sha2::hex_encode(raw[..], hex); assert(hex == "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad");
    assert(digest_sha2::sha256_hex("") == "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855");
    print("E2E OK");
}
