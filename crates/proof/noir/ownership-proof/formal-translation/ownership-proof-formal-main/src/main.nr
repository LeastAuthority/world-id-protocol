//! FORMAL-VERIFICATION COPY of the WIP-103 ownership-proof circuit with two
//! verification conditions embedded in `main` (VC-M1, VC-M2 below).
//! NOT the production circuit. See README.md in this package: these VCs ask
//! whether properties already proven at component level (P3, P5) can also be
//! discharged inside the full ~30k-constraint circuit context — which is
//! where cvc5 hits its memory/time wall (documented in ../results/PROVEN.txt).

pub(crate) mod constants;
pub(crate) mod types;
pub(crate) mod commitment;
pub(crate) mod merkle_proof;

/// NAVe intercepts calls to this specially-named unconstrained function at the
/// ACIR level and turns them into SMT verification conditions.
unconstrained fn verify_assert(b: bool) {
    assert(b);
}

use commitment::{generate_commitment, generate_message};
use constants::{MAX_DEPTH, NUM_KEYS};
use eddsa_poseidon2::verify_eddsa_poseidon2;
use merkle_proof::{compute_merkle_root_poseidon2, merkle_leaf};
use std::field::bn254::assert_lt;
use types::{OwnershipProofInputs, OwnershipProofOutputs};

pub fn main(
    root: pub Field,
    depth: pub Field,
    nonce: pub Field,
    inputs: OwnershipProofInputs<MAX_DEPTH, NUM_KEYS>,
) -> pub OwnershipProofOutputs {
    // 1. Generate query commitment & signed message
    let commitment = generate_commitment(inputs.merkle_proof.mt_index, inputs.commitment_r); // the commitment is the output being proven
    let message = generate_message(commitment, nonce); // the message is the query which the authenticator signs

    // 2. Verify sk/pk by verifying a signature to a known message
    assert_lt(inputs.pk_index, NUM_KEYS as Field);
    let chosen_pk = inputs.user_pk[inputs.pk_index as u32];

    // NAVe VC-M1 (full-circuit context): pk_index is one of {0,...,6}.
    unsafe {
        verify_assert(
            inputs.pk_index
                * (inputs.pk_index - 1)
                * (inputs.pk_index - 2)
                * (inputs.pk_index - 3)
                * (inputs.pk_index - 4)
                * (inputs.pk_index - 5)
                * (inputs.pk_index - 6)
                == 0,
        );
    }

    let is_valid = verify_eddsa_poseidon2(
        chosen_pk.x,
        chosen_pk.y,
        inputs.query_s,
        inputs.query_r,
        message,
    );
    assert(is_valid, "Invalid signature");

    // 3. Compute and verify merkle proof
    let merkle_leaf = merkle_leaf(inputs.user_pk);
    let computed_root = compute_merkle_root_poseidon2(
        merkle_leaf,
        depth,
        inputs.merkle_proof.mt_index,
        inputs.merkle_proof.siblings,
    );
    assert(computed_root == root, "Merkle proof verification failed");

    // SAFETY: The multiplication is constrained below, this is just to emulate the signal hash coming from Circom/Semaphore
    let nonce_squared = unsafe { unconstrained_mul(nonce, nonce) };
    assert(nonce_squared == nonce * nonce, "Nonce dummy constraint failed");

    // NAVe VC-M2 (full-circuit context): the Brillig-computed nonce_squared is
    // pinned to nonce * nonce by the assert above (NAVe models Brillig outputs
    // as arbitrary values, so this checks the pin, not the Brillig code).
    unsafe {
        verify_assert(nonce_squared == nonce * nonce);
    }

    OwnershipProofOutputs { commitment: commitment }
}

unconstrained fn unconstrained_mul(a: Field, b: Field) -> Field {
    a * b
}
