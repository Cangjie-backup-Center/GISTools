package gistools.geometry


import std.unittest.*
import std.unittest.testmacro.*

@Test
public class PolygonTest {

    @TestCase
    public func test(): Unit{

    let coor1 = Coordinate(116.1211, 38.4564)
    let coor2 = Coordinate(116.1211, 38.4664)
    let coor3 = Coordinate(116.1311, 38.4664)
    let coors = ArrayList<Coordinate>([coor1, coor2, coor3])
    let polygon = Polygon(coors, SpatialReference.wgs84())
    println(polygon)
    println(polygon.toJson())

    match (polygon.toGCJ02()) {
            case Some(v) => println("to GCJ02 : ${v}")
            case None => println("Error to GCJ02!")
    }

    let jsonStr2 = ###"{"geometry":{"type":"Polygon","coordinates":[[116.121188,38.456488],[116.121188,38.466488],[116.131188,38.466488],[116.121188,38.456488]],"spatialReference":4326}}"###
    let polygon2 = Polygon.deserialize(Polygon.fromJson(JsonValue.fromStr(jsonStr2)))
    println(polygon2)

    let p1 = Point(10.0, 10.0) 
    let p2 = Point(0.0, 0.0)
    println(p1.distance(p2))


        // let coor1 = Coordinate(108.9423179626465, 34.271545240616625);
        // let coor2 = Coordinate(108.95819664001465, 34.271474311989216);
        // let coor3 = Coordinate(108.9582395553589, 34.26594169471089);
        // let coor4 = Coordinate(108.94257545471193, 34.265906228041345);

        let c1 = LatLng(34.271545240616625, 108.9423179626465)
        let c2 = LatLng(34.271474311989216, 108.95819664001465)
        let c3 = LatLng(34.26594169471089, 108.9582395553589)
        let c4 = LatLng(34.265906228041345, 108.94257545471193)

        let polygonFromLatLng = Polygon(ArrayList<Coordinate>([c1, c2, c3, c4]), SpatialReference.wgs84())

        println("Polygon : ${polygonFromLatLng}")
        println("Polygon Projected : ${polygonFromLatLng.projectToMercator()}")
        println("WKID : ${polygonFromLatLng.projectToMercator().getOrThrow().spatialReference.wkid}")
        println("Polygon Projected with BD09 : ${polygonFromLatLng.toBD09().getOrThrow().projectToMercator()}")
        println("Area : ${GeometryEngine.Area(polygonFromLatLng)}")

        println("SphericalArea : ${GeometryEngine.SphericalArea(polygonFromLatLng)}")

        println("PlanarArea : ${GeometryEngine.PlanarArea(polygonFromLatLng)}")

    }
}