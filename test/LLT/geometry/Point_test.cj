package gistools.geometry


import std.unittest.*
import std.unittest.testmacro.*

@Test
public class PointTest {

    @TestCase
    public func test(): Unit{

        let wgs84Point = Point(116.1211, 38.4564, SpatialReference.wgs84())
        println("Point GeoJson : ${wgs84Point.toJson()}")
        println(wgs84Point.hasSpatialReference())

        let wgs84Point2 = Point.deserialize(wgs84Point.serialize())
        println("Point GeoJson : ${wgs84Point2.toJson()}")
        

        match (wgs84Point.toGCJ02()) {
                case Some(v) => println("to GCJ02 : ${v}")
                case None => println("Error to GCJ02!")
        }
        
        match (wgs84Point.toBD09()) {
                case Some(v) => println("to DB09 : ${v}")
                case None => println("Error to DB09!")
        }

        match (wgs84Point.toWGS1984()) {
                case Some(v) => println("to WGS1984 : ${v}")
                case None => println("Error to WGS1984!")
        }

        
        let db09Point = Point(116.1211, 38.4564, SpatialReference.bd09())
        println("Point GeoJson : ${wgs84Point.toJson()}")

        match (db09Point.toGCJ02()) {
                case Some(v) => println("to GCJ02 : ${v}")
                case None => println("Error to GCJ02!")
        }
        
        match (db09Point.toBD09()) {
                case Some(v) => println("to DB09 : ${v}")
                case None => println("Error to DB09!")
        }
        match (db09Point.toWGS1984()) {
                case Some(v) => println("to WGS1984 : ${v}")
                case None => println("Error to WGS1984!")
        }

    }
}