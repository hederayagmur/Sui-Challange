module challenge::arena {

    use challenge::hero::{Self, Hero, hero_power};
    use sui::object::{Self, UID, ID};
    use sui::transfer;
    use sui::tx_context::{Self, TxContext};
    use sui::event;

    // ========= STRUCTS =========

    public struct Arena has key, store {
        id: UID,
        warrior: Hero,
        owner: address,
    }

    // ========= EVENTS =========

    public struct ArenaCreated has copy, drop {
        arena_id: ID,
        timestamp: u64,
    }

    public struct ArenaCompleted has copy, drop {
        winner_hero_id: ID,
        loser_hero_id: ID,
        timestamp: u64,
    }

    // ========= FUNCTIONS =========

    public entry fun create_arena(hero: Hero, ctx: &mut TxContext) {

        // TODO: Create an arena object
        let arena = Arena{
            id: object::new(ctx),
            warrior: hero,
            owner: tx_context::sender(ctx),
        };

        // TODO: Emit ArenaCreated event with arena ID and timestamp 
        event::emit(ArenaCreated{
            arena_id: object::id(&arena),
            timestamp: tx_context::epoch_timestamp_ms(ctx),
        });

        // TODO: Use transfer::share_object() to make it publicly tradeable
        transfer::share_object(arena);
    }

    #[allow(lint(self_transfer))]
    public entry fun battle(hero: Hero, arena: Arena, ctx: &mut TxContext) {
        
        // TODO: Implement battle logic
        let Arena {id, warrior, owner} = arena;

        // Move Semantiği için ID'leri objeler Move edilmeden önce alıyoruz
        let hero_id = object::id(&hero);
        let warrior_id = object::id(&warrior);

        let challenger_power = hero_power(&hero); 
        let warrior_power = hero_power(&warrior);
        
        let timestamp = tx_context::epoch_timestamp_ms(ctx);

        // TODO: Compare hero.hero_power() with warrior.hero_power()
        if (challenger_power > warrior_power){
            transfer::public_transfer(warrior, tx_context::sender(ctx));
            transfer::public_transfer(hero, tx_context::sender(ctx));

        // TODO: Emit BattlePlaceCompleted event with winner/loser IDs.
            event::emit(ArenaCompleted{
                winner_hero_id: hero_id, 
                loser_hero_id: warrior_id,
                timestamp,
            });
        }
        else{
            transfer::public_transfer(hero, owner);
            transfer::public_transfer(warrior, owner);
    
            event::emit(ArenaCompleted {
                winner_hero_id: warrior_id,
                loser_hero_id: hero_id,
                timestamp,
            });
        }; 

        // TODO: Delete the battle place ID 
        object::delete(id);
    }
}