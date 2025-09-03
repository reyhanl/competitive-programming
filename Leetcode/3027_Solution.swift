class Solution {
    func numberOfPairs(_ points: [[Int]]) -> Int {
        guard points.count > 2 else{
            return handleCase2(points: points)
        }
        var numberOfWays: Int = 0
        for i in 0..<points.count{
            let alice = CGPoint(x: points[i][0], y: points[i][1])

            for j in 0..<points.count{
                guard i != j else{continue}
                let bob = CGPoint(x: points[j][0], y: points[j][1])
                var fail = points.count - 2
                if alice.x <= bob.x && alice.y >= bob.y{
                    innerLoop: for k in 0..<points.count{
                        let other = CGPoint(x: points[k][0], y: points[k][1])
                        guard k != i && k != j else{continue}
                            let rect = CGRect(origin: .init(x: alice.x, y: alice.y), size: .init(width: bob.x - alice.x, height: abs(alice.y - bob.y)))

                            let normalCondition = alice.x > other.x || bob.x < other.x && alice.y < other.y || bob.y > other.y
                            let xSame = (alice.x <= other.x || bob.x >= other.x) && alice.y < other.y || bob.y > other.y
                            let ySame = (alice.y <= other.y || bob.y >= other.y) && alice.x > other.x || bob.x < other.x
                            if (normalCondition || xSame || ySame){
                                fail -= 1
                            }else{
                                break innerLoop
                            }
                        // if !rect.contains(other){
                        //     numberOfWays += 1
                        //     print("valid")
                        // }
                    } //
                }
                if fail == 0{
                    numberOfWays += 1
                }
            }
        }
        return numberOfWays

        func handleCase2(points: [[Int]]) -> Int{
            let points = points.map({CGPoint(x: $0[0], y: $0[1])})
            var numberOfWays = 0
            for i in 0..<points.count{
                let alice = points[i]

                for j in 0..<points.count{
                    guard i != j else{continue}
                    let bob = points[j]
                    print("alice: \(i), bob: \(j)")
                    if alice.x < bob.x && alice.y < bob.y{
                        continue
                    }
                    if alice.x > bob.x{
                        continue
                    }
                    if alice.x <= bob.x && alice.y >= bob.y{
                        print("\(alice) \(bob)")
                        numberOfWays += 1
                    }
                }
                print("----")
            }
            return numberOfWays
        }
    }
}