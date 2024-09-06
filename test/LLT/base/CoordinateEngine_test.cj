package gistools.base

import std.unittest.*
import std.unittest.testmacro.*


@Test
public class CoordinateEngineTest {

    @TestCase
    public func test(): Unit{

        let mctor2wgs84 = CoordinateEngine.MercatorToGeographic(Coordinate(12607101.238338, 2648567.8723786)) // (113.251517, 23.136777)

        println(mctor2wgs84)
        
        let wgs842mctor = CoordinateEngine.GeographicToMercator(Coordinate(113.25151732418, 23.136776742416)) // (12607101.238338, 2648567.872379)

        println(wgs842mctor)
    }
}