/**
  This file is created by Yu Dong (2023).
  License  : Apache 2.0
  FileName : CoordinateEngine.cj
  Author   : Yu Dong
  Version  : 0.0.1
  Date     : 20230424
  Note     : First Commit
 */

/**
 * @file
 * CoordinateEngine
 */
package gistools.base

import std.math.*

/**
 * CoordinateEngine for compute distance, length, area and etc.
 * @author Yu Dong
 * @since 0.38.2
 */
public class CoordinateEngine {

    // =================== Angle and Bearing ====================

    /**
     * The Function is to compute angle of 3 Coordinates
     *
     * @param p1 of Coordinate
     * @param p2 of Coordinate
     * @param p3 of Coordinate
     *
     * @return Type of Float64
     * @since 0.38.2
     */
    public static func angle(p1 : Coordinate, p2 : Coordinate, p3 : Coordinate) : Float64 {

        let bearing21 = bearing(p2, p1)
        let bearing23 = bearing(p2, p3)
        var angle = bearing21 - bearing23
        if (angle < 0.0) {
            angle += 360.0
        }
        angle
    }

    /**
     * The Function is to compute bearing of 2 Coordinates
     *
     * @param pfrom of Coordinate
     * @param pto of Coordinate
     *
     * @return Type of Float64
     * @since 0.38.2
     */
    public static func bearing(pfrom : Coordinate , pto : Coordinate) : Float64 {
        let lat1 = pfrom.y * radiansPerDegree
        let lon1 = pfrom.x * radiansPerDegree
        let lat2 = pto.y * radiansPerDegree
        let lon2 = pto.x * radiansPerDegree
        var angle = -atan2(sin(lon1 - lon2) * cos(lat2),
                cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(lon1 - lon2))
        
        if (angle < 0.0) {
            angle += Float64.PI * 2.0
        }
        angle * degreesPerRadian
    }

    
    // =================== Distance and Length ====================

    /**
     * The Function is to compute the distance of 2 Coordinates
     *
     * @param c1 of Coordinate
     * @param c2 of Coordinate
     *
     * @return Type of Float64
     * @since 0.38.2
     */
    public static func distance(c1 : Coordinate, c2 : Coordinate) : Float64{
        sqrt((c1.x - c2.x) * (c1.x - c2.x) + (c1.y - c2.y) * (c1.y - c2.y))
    }

    /**
     * The Function is to compute the length of Coordinates
     *
     * @param coors of Array<Coordinate>
     *
     * @return Type of Float64
     * @since 0.38.2
     */
    public static func length(coors : Array<Coordinate>) : Float64 {
        var res = 0.0
        for (i in 0..(coors.size - 1)) {
            res += distance(coors[i], coors[i + 1])
        }
        res
    }

    // =================== Area ====================

    /**
     * The Function is to compute the area of Polygon coverd by Coordinates
     *
     * @param coors of Array<Coordinate>
     *
     * @return Type of Float64
     * @since 0.38.2
     */
    public static func area(coors : Array<Coordinate>) : Float64{

        if (coors.size < 3) {
            return 0.0
        }
        // planar area 
        var area = PlanarArea(coors)
        if (area > 1000000.0) {
            // spherical area
            area = SphericalArea(coors)
        }
        area
    }

    
    /**
     * The Function is to compute the spherical area of Polygon coverd by Coordinates
     *
     * @param coors of Array<Coordinate>
     *
     * @return Type of Float64
     * @since 0.38.2
     */
    public static func SphericalArea(coors : Array<Coordinate>) : Float64 {
        // 总角度
        var totalAngle = 0.0
        for (i in 0..coors.size) {
            let j = (i + 1) % coors.size
            let k = (i + 2) % coors.size
            totalAngle += CoordinateEngine.angle(coors[i], coors[j], coors[k])
        }
        // Total Planar Angle
        let planarTotalAngle = (Float64(coors.size) - 2.0) * 180.0

        var sphericalExcess = totalAngle - planarTotalAngle
        if (sphericalExcess > 420.0) {
            totalAngle = Float64(coors.size) * 360.0 - totalAngle
            sphericalExcess = totalAngle - planarTotalAngle
        } else if (sphericalExcess > 300.0 && sphericalExcess < 420.0) {
            sphericalExcess = abs(360.0 - sphericalExcess)
        }
        sphericalExcess * radiansPerDegree * earthRadiusMeters * earthRadiusMeters
    }


    /**
     * The Function is to compute the planar area of Polygon coverd by Coordinates
     *
     * @param coors of Array<Coordinate>
     *
     * @return Type of Float64
     * @since 0.38.2
     */
    public static func PlanarArea(coors : Array<Coordinate> ) : Float64 {
        var a = 0.0
        for (i in 0..coors.size) {
            let j = (i + 1) % coors.size
            let xi = coors[i].x * metersPerDegree * cos(coors[i].y * radiansPerDegree)
            let yi = coors[i].y * metersPerDegree
            let xj = coors[j].x * metersPerDegree * cos(coors[j].y * radiansPerDegree)
            let yj = coors[j].y * metersPerDegree
            a += xi * yj - xj * yi
        }
        // to positive
        abs(a / 2.0)
    }


    // =================== Coordinate Transform ====================


    /**
     * The Function is to transform coordinate from GCJ02 to WGS84
     *
     * @param coordinate of Coordinate
     *
     * @return Type of Coordinate
     * @since 0.38.2
     */
    public static func GCJ02ToWGS84(coordinate : Coordinate): Coordinate {
        if (outOfChina(coordinate)) {
            return coordinate
        }
        let lon = coordinate.x
        let lat = coordinate.y
        var dLat = transformLat(lon - 105.0, lat - 35.0)
        var dLon = transformLon(lon - 105.0, lat - 35.0)
        let radLat: Float64 = lat / 180.0 * Float64.PI
        var magic = sin(radLat)
        magic = 1.0 - ee * magic * magic
        let sqrtMagic = sqrt(magic)
        dLat = dLat * 180.0 / (a * (1.0 - ee) / (magic * sqrtMagic) * Float64.PI) 
        dLon = dLon * 180.0 / (a / sqrtMagic * cos( radLat ) * Float64.PI)
        let mgLat = lat + dLat
        let mgLon = lon + dLon
        Coordinate(lon * 2.0 - mgLon, lat * 2.0 - mgLat)
    }

    /**
     * The Function is to transform coordinate from BD-09 to WGS 1984
     *
     * @param coordinate of Coordinate
     *
     * @return Type of Coordinate
     * @since 0.38.2
     */
    public static func BD09ToWGS84(coordinate : Coordinate): Coordinate {
        coordinate |> BD09ToGCJ02 |> GCJ02ToWGS84
    }

    /**
     * The Function is to transform coordinate from WGS 1984 to GCJ-02
     *
     * @param coordinate of Coordinate
     *
     * @return Type of Coordinate
     * @since 0.38.2
     */
    public static func WGS84ToGCJ02(coordinate : Coordinate): Coordinate {
        if (outOfChina(coordinate)) {
            return coordinate
        } 
        let lon = coordinate.x
        let lat = coordinate.y
        var dLat = transformLat(lon - 105.0, lat - 35.0)
        var dLon = transformLon(lon - 105.0, lat - 35.0)
        let redLat: Float64 = lat / 180.0 * Float64.PI
        var magic = sin(redLat)
        magic = 1.0 - ee * magic * magic
        let sqrtMagic = sqrt(magic)
        dLat = dLat * 180.0 / (a * (1.0 - ee) / (magic * sqrtMagic) * Float64.PI)
        dLon = dLon * 180.0 / (a / sqrtMagic * cos( redLat ) * Float64.PI)
        let mgLat = lat + dLat
        let mgLon = lon + dLon
        Coordinate(mgLon, mgLat)
    }


    /**
     * The Function is to transform coordinate from WGS 1984 to BD-09
     *
     * @param coordinate of Coordinate
     *
     * @return Type of Coordinate
     * @since 0.38.2
     */
    public static func WGS84ToBD09(coordinate : Coordinate): Coordinate {
        coordinate |> WGS84ToGCJ02 |> GCJ02ToBD09
    }

    /**
     * The Function is to transform coordinate from BD-09 to GCJ-02
     *
     * @param coordinate of Coordinate
     *
     * @return Type of Coordinate
     * @since 0.38.2
     */
    public static func BD09ToGCJ02(coordinate : Coordinate): Coordinate {
        let x = coordinate.x - 0.0065
        let y = coordinate.y - 0.006
        let z = sqrt(x * x + y * y) - 0.00002 * sin(y * x_PI)
        let theta = atan2(y, x) - 0.000003 * cos(x * x_PI)
        let gcj_lon = z * sin(theta)
        let gcj_lat = z * cos(theta)
        Coordinate(gcj_lon, gcj_lat)
    }

    /**
     * The Function is to transform coordinate from GCJ-02 to BD-09 
     *
     * @param coordinate of Coordinate
     *
     * @return Type of Coordinate
     * @since 0.38.2
     */
    public static func GCJ02ToBD09(coordinate : Coordinate): Coordinate {
        let lon = coordinate.x
        let lat = coordinate.y
        let z = sqrt(lon * lon + lat * lat) + 0.00002 * sin(lat * x_PI)
        let theta = atan2(lat, lon) + 0.000003 * cos(lon * x_PI)
        let bd_lon = z * sin(theta) + 0.006
        let bd_lat = z * cos(theta) + 0.0065
        Coordinate(bd_lon, bd_lat)
    }



    /**
     * The Function is to transform latitude by non-linear transformation
     *
     * @param lon of Float64
     * @param lat of Float64
     *
     * @return Type of Float64
     * @since 0.38.2
     */
    private static func transformLat(lon: Float64, lat: Float64): Float64 {
        var ret = -100.0 + 2.0 * lon + 3.0 * lat + 0.2 * lat * lat + 0.1 * lon * lat + 0.2 * sqrt(abs(lon))
        ret += (20.0 * sin(6.0 * lon * Float64.PI) + 20.0 * sin(2.0 * lon * Float64.PI)) * 2.0 / 3.0
        ret += (20.0 * sin(lat * Float64.PI) + 40.0 * sin(lat / 3.0 * Float64.PI)) * 2.0 / 3.0
        ret += (160.0 * sin(lat / 12.0 * Float64.PI) + 320.0 * sin(lat * Float64.PI / 30.0)) * 2.0 / 3.0
        return ret
    }


    /**
     * The Function is to transform longitude by non-linear transformation
     *
     * @param lon of Float64
     * @param lat of Float64
     *
     * @return Type of Float64
     * @since 0.38.2
     */
    private static func transformLon(lon: Float64, lat: Float64): Float64 {
        var ret = 300.0 + lon + 2.0 * lat + 0.1 * lon * lon + 0.1 * lon * lat + 0.1 * sqrt(abs(lon))
        ret += (20.0 * sin(6.0 * lon * Float64.PI) + 20.0 * sin(2.0 * lon * Float64.PI)) * 2.0 / 3.0
        ret += (20.0 * sin(lon * Float64.PI) + 40.0 * sin(lon / 3.0 * Float64.PI)) * 2.0 / 3.0
        ret += (150.0 * sin(lon / 12.0 * Float64.PI) + 300.0 * sin(lon / 30.0 * Float64.PI)) * 2.0 / 3.0
        return ret
    }



    /**
     * The Function is to determine whether the coordinate is in China
     *
     * @param coordinate of Coordinate
     *
     * @return Type of Bool
     * @since 0.38.2
     */
    private static func outOfChina(coordinate : Coordinate): Bool {
        coordinate.x < 72.004  ||  
        coordinate.x  > 137.8347 ||
        coordinate.y < 0.8293 ||
        coordinate.y > 55.8271
    }


    // ============= Project ===================


    /**
     * The Function is to project coordinate from mercator to geographic
     *
     * @param coordinate of Coordinate
     *
     * @return Type of Bool
     * @since 0.38.2
     */
    public static func MercatorToGeographic(coor : Coordinate) : Coordinate{

        let x = coor.x / halfRadius * 180.0
        var y = coor.y / halfRadius * 180.0
        y = 180.0 / Float64.PI * (2.0 * atan(exp(y * Float64.PI / 180.0)) - Float64.PI / 2.0)
        Coordinate(x, y)
    }
 

    /**
     * The Function is to project coordinate from geographic to mercator
     *
     * @param coordinate of Coordinate
     *
     * @return Type of Bool
     * @since 0.38.2
     */
    public static func GeographicToMercator(coor : Coordinate) : Coordinate{
    
        let x = coor.x * halfRadius / 180.0
        var y = log(tan((90.0 + coor.y) * Float64.PI / 360.0)) / (Float64.PI / 180.0)
        
        y = y * halfRadius / 180.0
        
        Coordinate(x, y)
    }
 

}
