//SPDX-License-Identifier:MIT
pragma solidity ^0.8.28;

import {Test} from "forge-std/Test.sol";
import {BasicNft} from "../src/BasicNft.sol";
import {DeployBasicNft} from "../script/DeployBasicNft.s.sol";

contract TestBasicNft is Test {
    DeployBasicNft deployer;
    BasicNft basicNft;
    address public USER = makeAddr("user");
    string public constant PUG = "ipfs.io.ipfs/QmaRuvG69gZhtDSGjiEeULgLhnG5zums2dB26sXSpFtYZZ";

    function setUp() public {
        deployer = new DeployBasicNft();
        basicNft = deployer.run();    
    }

    function testTokenNameIsCorrect() public view {
        string memory actualName = "Dogie" ;
        string memory expectedName = basicNft.name();
        assert( keccak256(abi.encodePacked(actualName)) == keccak256(abi.encodePacked(expectedName)) );
    }

    function testCanMintAndHaveBalance() public {
        vm.prank(USER);
        basicNft.mintNft(PUG);
        assert(basicNft.balanceOf(USER) == 1);
        assert(keccak256(abi.encodePacked(PUG)) == keccak256(abi.encodePacked(basicNft.tokenURI(0))));
    }
}