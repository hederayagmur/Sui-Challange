import { Transaction } from "@mysten/sui/transactions";

export const createHero = (
  packageId: string,
  name: string,
  imageUrl: string,
  power: string,
) => {
  const tx = new Transaction();
    
    // Güç değerini BigInt'e dönüştürerek u64 olarak gönderme garantisi
    const powerU64 = BigInt(power);

  // TODO: Add moveCall to create a hero
  tx.moveCall({
    target: `${packageId}::hero::create_hero`,
    arguments: [
      tx.pure.string(name),
      tx.pure.string(imageUrl),
      tx.pure.u64(powerU64.toString()),
    ],
  });

  return tx;
};
