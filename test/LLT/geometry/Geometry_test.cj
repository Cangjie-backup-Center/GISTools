package gistools.geometry

import std.unittest.*
import std.unittest.testmacro.*


@Test
public class GeometryTest {

    @TestCase
    public func test(): Unit{

        // let jsonStr = ###"{"geometry":{"type":"Point","coordinates":[116.121100,38.456400]}} "###
        let jsonStr = ###"{"geometry":{"type":"Point","spatialReference" : 4326, "coordinates":[116.121100,38.456400]}} "###
        let pointfromJson = Point.deserialize(Point.fromJson(JsonValue.fromStr(jsonStr)))
        println(pointfromJson)

        let deserialized = Point.deserialize(pointfromJson.serialize()) 
        println(deserialized.toJson())
        println(deserialized)
        println(deserialized.isNull())
        println(deserialized.hasSpatialReference())

    }
}