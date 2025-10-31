import { Transaction } from "@mysten/sui/transactions";

export const delist = (
  packageId: string,
  listHeroId: string,
  adminCapId: string
) => {
  const tx = new Transaction();

  // Add moveCall to delist a hero (Admin only)
  // This function returns the NFT back to the original seller.
  tx.moveCall({
    target: `${packageId}::marketplace::delist`,
    arguments: [
      // The AdminCap object proves the caller has permission
      tx.object(adminCapId), 
      // The ListHero object to be removed from the marketplace
      tx.object(listHeroId) 
    ]
  });

  return tx;
};
