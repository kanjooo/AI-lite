// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract VoteAnalyzer {
    // Example variables
    uint8[] private votes; // stores votes (0–255)
    address public owner;

    constructor() {
        owner = msg.sender;
        // sample data
        votes = [5, 7, 8, 9, 6, 8, 10, 7];
    }

    function getStats() external view returns (int256 mean, int256 volatility) {
        uint256 sum = 0;
        uint256 count = votes.length;

        for (uint256 i = 0; i < count; i++) {
            sum += votes[i];
        }

        // ✅ Fixed: convert count safely before casting to int256
        mean = count > 0 ? int256(sum / uint256(count)) : int256(0);

        // Compute volatility (mean absolute deviation)
        uint256 absDevSum = 0;
        for (uint256 i = 0; i < count; i++) {
            uint256 vote = votes[i];
            uint256 diff = vote > uint256(mean) ? vote - uint256(mean) : uint256(mean) - vote;
            absDevSum += diff;
        }

        // ✅ Fixed: convert count properly again
        volatility = count > 0 ? int256(absDevSum / uint256(count)) : int256(0);
    }

    // Helper: return all votes
    function getVotes() external view returns (uint8[] memory) {
        return votes;
    }
}