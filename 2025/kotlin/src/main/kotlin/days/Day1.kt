package days

import AbstractDay
import kotlin.math.absoluteValue

class Day1: AbstractDay<Int>("01", 2025, "Secret Entrance") {
    override fun part1(input: List<String>) = RotaryLock(50).endsOnZero(input)

    override fun part2(input: List<String>) = RotaryLock(50) passByZeroWhenFollowing input
}


class RotaryLock(val initialPosition: Int, val ticks: Int = 100) {
    var positions: MutableList<Int> = mutableListOf(initialPosition)

    fun endsOnZero(input: List<String>): Int {
        input.map {
            it.split("").drop(2).joinToString("").toInt() * (if(it.get(0) == 'L') -1 else 1)
        }.forEach {
            val nextPosition = (positions.last() + it) % ticks
            if(nextPosition < 0) {
                positions.add(nextPosition + ticks)
            }
            positions.add(nextPosition)
        }
        return positions.filter { it == 0 }.size
    }

    infix fun passByZeroWhenFollowing(input: List<String>): Int {
        return input.map {
            it.split("").drop(2).joinToString("").toInt() * (if(it[0] == 'L') -1 else 1)
        }.fold(0) { accumulator, it ->
          val previousPosition = positions.last()
          val nextPosition = (previousPosition + it) % ticks
          if(nextPosition < 0) {
              positions.add(nextPosition + ticks)

          } else {
              positions.add(nextPosition)
          }
          accumulator + (it / ticks).absoluteValue + (if(nextPosition <= 0 && previousPosition != 0 || nextPosition < previousPosition ) 1 else 0)
        }

    }
}
