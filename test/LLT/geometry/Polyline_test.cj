package gistools.geometry


import std.unittest.*
import std.unittest.testmacro.*

@Test
public class PolylineTest {

    @TestCase
    public func test(): Unit{

        let c5 = LatLng(0.0, 0.0)
        let c6 = LatLng(10.0, 0.0)
        let c7 = LatLng(10.0, 30.0)
        let polyline = Polyline(ArrayList<Coordinate>([c5, c6, c7]), SpatialReference.wgs84())

        println("polyline : ${polyline}")
        println("length of polyline : ${polyline.length()}")

    }
}