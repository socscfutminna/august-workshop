module grid_on_chain::grid_on_chain;

use sui::package::Publisher;
use sui::display;
use std::string::String;

public struct GRID_ON_CHAIN has drop {}

public struct GridOnChain has key, store{
    id: UID,
    name: String,
    img: String 
}

fun init(otw: GRID_ON_CHAIN, ctx: &mut TxContext){
    let publisher: Publisher = sui::package::claim(otw, ctx);
    let mut display = display::new<GridOnChain>(&publisher, ctx);

    display.add(
        b"name".to_string(),
        b"GRID ON CHAIN SOCSC".to_string()
    );

    display.add(
        b"description".to_string(),
        b"GRIDY GRID FROM SOCSC FUTMINNA".to_string()
    );

    display.add(
        b"image_url".to_string(),
        b"{img}".to_string()
    );

    display.add(
        b"creator".to_string(),
        b"SOCSC FUTMINNA".to_string()
    );

    display.update_version();
    transfer::public_transfer(publisher, ctx.sender());
    transfer::public_transfer(display, ctx.sender());
}

#[allow(lint(self_transfer))]
public fun mint(name: String, img: String, addr: address, ctx: &mut TxContext){
    let nft = GridOnChain{
        id: object::new(ctx),
        name,
        img
    };

    transfer::public_transfer(nft, addr);
}