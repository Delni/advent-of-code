import days.*

fun main() {
    listOf(
        Day1(),
    ).forEach(AbstractDay<out Any>::run)
}