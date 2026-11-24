package days

import org.junit.jupiter.api.Test
import kotlin.test.expect

internal class Day1Test {

  @Test
  fun `RotaryLock should loop over ticks`() = expect(10) {
    RotaryLock(50).passByZeroWhenFollowing(listOf("R1000"))
  }

  @Test
  fun `RotaryLock should loop over ticks, counter clockwise`() = expect(10) {
    RotaryLock(50).passByZeroWhenFollowing(listOf("L1000"))
  }

  @Test
  fun `RotaryLock should parse example input`() = expect(6) {
    RotaryLock(50) passByZeroWhenFollowing listOf(
      "L68",
      "L30",
      "R48",
      "L5",
      "R60",
      "L55",
      "L1",
      "L99",
      "R14",
      "L82",
    )
  }

}
