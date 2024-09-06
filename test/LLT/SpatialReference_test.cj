package gistools

import std.unittest.*
import std.unittest.testmacro.*

main(): Int64 {
    let test: SpatialReferenceTest = SpatialReferenceTest()

    test.test()

    return 0
}

@Test
public class SpatialReferenceTest {

    @TestCase
    public func test(): Unit{
        println("DB09 : ${GeographicSpatialReference.DB09}")
        println("Unknown : ${GeographicSpatialReference.Unknown}")
        println("WGS 1984 : ${SpatialReference.wgs84()}")
        println("Web Mercator : ${SpatialReference.webMercator()}")
        println("Gauss-Kruger 3-degree Zone 30 : ${SpatialReference.gaussKruger3degreeZoneWithCGCS2000(30)}")
        println("Gauss-Kruger 3-degree Zone 1000 (OutOfRange) : ${SpatialReference.gaussKruger3degreeZoneWithCGCS2000(1000)}")
        println("Unknown : ${SpatialReference.unknown()}")
        println("fromWKID 4326 : ${SpatialReference.fromWKID(4326)}")
        println("isUnknown : ${SpatialReference.unknown().isUnknown()}")

    }
}