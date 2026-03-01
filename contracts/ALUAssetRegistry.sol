// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";

contract ALUAssetRegistry is ERC721 {

    uint256 private _tokenIds;

    struct AssetMetadata {
        string assetName;
        string fileType;
        bytes32 contentHash;
        address registeredBy;
        uint256 timestamp;
    }

    // tokenId => metadata
    mapping(uint256 => AssetMetadata) private assets;

    // contentHash => exists
    mapping(bytes32 => bool) private hashExists;

    event AssetRegistered(
        uint256 tokenId,
        string assetName,
        bytes32 contentHash,
        address registeredBy
    );

    constructor() ERC721("ALU Asset Registry", "ALUAR") {}

    function registerAsset(
        string memory assetName,
        string memory fileType,
        bytes32 contentHash
    ) public returns (uint256) {

        require(!hashExists[contentHash], "Asset already registered.");

        _tokenIds += 1;
        uint256 newTokenId = _tokenIds;

        _safeMint(msg.sender, newTokenId);

        assets[newTokenId] = AssetMetadata({
            assetName: assetName,
            fileType: fileType,
            contentHash: contentHash,
            registeredBy: msg.sender,
            timestamp: block.timestamp
        });

        hashExists[contentHash] = true;

        emit AssetRegistered(newTokenId, assetName, contentHash, msg.sender);

        return newTokenId;
    }

    function verifyLogoIntegrity(
        uint256 tokenId,
        bytes32 suppliedHash
    ) public view returns (bool, string memory) {

        require(_ownerOf(tokenId) != address(0), "Token does not exist.");

        bytes32 storedHash = assets[tokenId].contentHash;

        if (storedHash == suppliedHash) {
            return (true, "Logo is authentic.");
        } else {
            return (false, "Warning: logo does not match.");
        }
    }

    function getAsset(uint256 tokenId)
        public
        view
        returns (AssetMetadata memory)
    {
        require(_ownerOf(tokenId) != address(0), "Token does not exist.");
        return assets[tokenId];
    }
}
