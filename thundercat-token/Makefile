-include .env

cl:; forge compile
cln:; forge clean
t:; forge test
cvg:; forge coverage

etn-deploy:
	forge script script/DeployThunderCatToken.s.sol:DeployThunderCatToken --rpc-url $(ELECTRONEUM_RPC_URL) --private-key $(PRIVATE_KEY) --chain 5201420 --broadcast -vvv

t-deploy:
	forge script script/DeployThunderCatToken.s.sol:DeployThunderCatToken --rpc-url "http://127.0.0.1:8545" --private-key "0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80" --broadcast -vvv

## --verify --etherscan-api-key $(ETHERSCAN_API_KEY) -vvvv