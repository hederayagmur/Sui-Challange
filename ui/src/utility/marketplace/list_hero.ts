import { Transaction } from "@mysten/sui/transactions";

export const listHero = (
  packageId: string,
  heroId: string,
  priceInSui: string,
) => {
  const tx = new Transaction();

  // TODO: Convert SUI to MIST (1 SUI = 1,000,000,000 MIST)
  // priceInSui (string) önce Number'a, sonra MIST'e (BigInt) çevrilir.
  const priceInMist = BigInt(Number(priceInSui) * 1_000_000_000);

  // TODO: Add moveCall to list a hero for sale
  tx.moveCall({
    target: `${packageId}::marketplace::list_hero`,
    arguments: [
      tx.object(heroId), // Hero objesi
      tx.pure.u64(priceInMist.toString()) // Fiyat (u64 olarak)
    ]
  });

  return tx;
};