import Control.Concurrent (threadDelay)
import GHC.Clock (getMonotonicTimeNSec)

f :: Int -> Int
f n = n * 10

main :: IO ()
main = do
  -- 純粋な関数：名前を付けて使い回しても、2回呼んでも同じ
  let x = f 3
  print (x + x)
  print (f 3 + f 3)

  -- IO の処理：時計を2回読むと、違う値が返る
  t1 <- getMonotonicTimeNSec
  threadDelay 1000 -- 1000 マイクロ秒（1ミリ秒）待つ
  t2 <- getMonotonicTimeNSec
  print (t1 == t2)
