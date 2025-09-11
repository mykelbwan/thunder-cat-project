-include .env

etn-deploy:
	forge script script/ThunderCatNft.sol:ThunderCatNftScript --rpc-url $(RPC_URL) --private-key $(PRIVATE_KEY) --broadcast
	
etn-verify:
	forge verify-contract --rpc-url $(RPC_URL) --verifier blockscout --verifier-url $(VERIFIER_URL) $(THUNDER_CAT_CONTRACT) ThunderCatNft.sol:ThunderCatNft