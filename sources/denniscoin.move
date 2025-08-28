module denniscoin::denniscoin;

use sui::url;
use sui::coin;

use sui::coin::TreasuryCap;

public struct DENNISCOIN has drop {
}

fun init (witness: DENNISCOIN, ctx: &mut TxContext){
    let icon_url = url::new_unsafe_from_bytes(b"https://www.dennispaul.xyz/assets/hero-DY2UNrWU.png");

    let multiplier = 1000000000;
    let decimal: u8 = 9;

    let (mut treasury, metadata) = coin::create_currency(
        witness,
        decimal,
        b"D",
        b"Dennis",
        b"Testing Only",
        option::some(icon_url),
        ctx
    );
    let initial_coins = coin::mint(&mut treasury, 1000 * multiplier, ctx);
    transfer::public_transfer(initial_coins, ctx.sender());

     transfer::public_freeze_object(metadata);
     transfer::public_transfer(treasury, ctx.sender())
}

#[allow(lint(public_entry))]
public entry fun mint(treasury_cap: &mut TreasuryCap<DENNISCOIN>, amount: u64, recipient: address, ctx: &mut TxContext){
 let multiplier = 1_000_000_000; 
    let coin = coin::mint(
        treasury_cap,
        amount * multiplier,
        ctx
    );

transfer::public_transfer(coin, recipient);
}