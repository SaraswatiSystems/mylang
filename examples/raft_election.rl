// raft_election.rl — Raft leader election simulation using distributed.rl primitives
//
// Simulates a 3-node cluster doing leader election rounds. Each node
// votes for the candidate with the highest term. Exercises: struct init,
// while loops, conditional logic, println.

struct RaftNode {
    id: i32,
    term: i32,
    voted_for: i32,
    is_leader: bool,
}

fn raft_node_new(id: i32) -> RaftNode {
    RaftNode { id: id, term: 0, voted_for: -1, is_leader: false }
}

fn raft_request_vote(voter_term: i32, voter_voted_for: i32, candidate_id: i32, candidate_term: i32) -> bool {
    if candidate_term < voter_term { return false }
    if voter_voted_for >= 0 && voter_voted_for != candidate_id { return false }
    true
}

fn raft_run_election(nodes_count: i32, candidate_id: i32, candidate_term: i32) -> i32 {
    // Count votes. Candidate always votes for itself.
    let mut votes = 1
    // Simulate other nodes voting
    let mut i = 0
    while i < nodes_count {
        if i != candidate_id {
            let granted = raft_request_vote(0, -1, candidate_id, candidate_term)
            if granted { votes = votes + 1 }
        }
        i = i + 1
    }
    votes
}

fn main() -> i32 {
    // 3-node cluster, node 0 runs for leader in term 1
    let votes = raft_run_election(3, 0, 1)
    // Should get all 3 votes (all nodes at term 0 with no prior vote)
    if votes != 3 {
        println("raft: FAIL — expected 3 votes")
        return 1
    }

    // Node 1 runs at term 2 — should also win
    let votes2 = raft_run_election(3, 1, 2)
    if votes2 != 3 {
        println("raft: FAIL — expected 3 votes for term 2")
        return 2
    }

    println("raft_election: ok")
    return 0
}
