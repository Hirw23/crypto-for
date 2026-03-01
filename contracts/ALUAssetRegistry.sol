// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Import OpenZeppelin ERC-721 implementation
import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract ALUAssetRegistry is ERC721, Ownable {
    uint256 private _tokenIdCounter;

    // Event emitted when a new asset is registered
    event AssetRegistered(uint256 indexed tokenId, string assetName, address indexed registrant);

    // Struct to hold asset metadata
    struct AssetMetadata {
        string assetName;
        string fileType;
        bytes32 contentHash;
        address registrant;
        uint256 timestamp;
    }

    // Mapping from token ID to metadata
    mapping(uint256 => AssetMetadata) private _assetMetadata;

    // Mapping to track if a content hash has already been registered
    mapping(bytes32 => bool) private _hashExists;

    constructor() ERC721("ALUAssetRegistry", "ALUAR") {}

    /**
     * @dev Register a new asset as an NFT
     */
    function registerAsset(
        string memory assetName,
        string memory fileType,
        bytes32 contentHash
    ) external returns (uint256) {
        require(!_hashExists[contentHash], "Asset with this hash already registered");

        _tokenIdCounter += 1;
        uint256 newTokenId = _tokenIdCounter;

        // Mint NFT to caller
        _safeMint(msg.sender, newTokenId);

        // Save asset metadata
        _assetMetadata[newTokenId] = AssetMetadata({
            assetName: assetName,
            fileType: fileType,
            contentHash: contentHash,
            registrant: msg.sender,
            timestamp: block.timestamp
        });

        // Mark hash as used
        _hashExists[contentHash] = true;

        // Emit registration event
        emit AssetRegistered(newTokenId, assetName, msg.sender);

        return newTokenId;
    }

    /**
     * @dev Verify logo integrity by comparing stored hash with supplied hash
     */
    function verifyLogoIntegrity(uint256 tokenId, bytes32 contentHash) external view returns (bool, string memory) {
        require(_exists(tokenId), "Token does not exist");

        if (_assetMetadata[tokenId].contentHash == contentHash) {
            return (true, "Logo is authentic.");
        } else {
            return (false, "Warning: logo does not match.");
        }
    }

    /**
     * @dev Get the full asset metadata
     */
    function getAsset(uint256 tokenId) external view returns (AssetMetadata memory) {
        require(_exists(tokenId), "Token does not exist");
        return _assetMetadata[tokenId];
    }
}
