import { Transaction } from "@mysten/sui/transactions";

export const battle = (packageId: string, heroId: string, arenaId: string) => {
    const tx = new Transaction();

    // Add moveCall to start a battle
    tx.moveCall({
        target: `${packageId}::arena::battle`,
        arguments: [
            // The hero object that challenges the arena warrior
            tx.object(heroId),
            // The shared arena object
            tx.object(arenaId)
        ]
    });

    return tx;
};
