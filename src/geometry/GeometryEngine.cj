/**
  This file is created by Yu Dong (2023).
  License  : Apache 2.0
  FileName : GeometryEngine.cj
  Author   : Yu Dong
  Version  : 0.0.1
  Date     : 20230424
  Note     : First Commit
 */

/**
 * @file
 * GeometryEngine
 */
package gistools.geometry

import gistools.base.*

/**
 * CoordinateEngine for compute area and etc.
 * @author Yu Dong
 * @since 0.38.2
 */
public class GeometryEngine {

    /**
     * The Function is to compute area of polygon (Mercator)
     * (the polygon must be geographic
     *
     * @param p of Polygon
     *
     * @return Type of Float64
     * @since 0.38.2
     */
    public static func Area(p : Polygon) : Float64{
        if (!p.spatialReference.isGeographic() || p.spatialReference.isUnknown()) {
            return 0.0
        }
        CoordinateEngine.area(p.coordinates.toArray())
    }
 
    /**
     * The Function is to compute spherical area of polygon (Mercator)
     * (the polygon must be geographic
     *
     * @param p of Polygon
     *
     * @return Type of Float64
     * @since 0.38.2
     */
    public static func SphericalArea(p : Polygon) : Float64{
        if (!p.spatialReference.isGeographic() || p.spatialReference.isUnknown()) {
            return 0.0
        }
        CoordinateEngine.SphericalArea(p.coordinates.toArray())
    }

    /**
     * The Function is to compute planar area of polygon (Mercator)
     * (the polygon must be geographic
     *
     * @param p of Polygon
     *
     * @return Type of Float64
     * @since 0.38.2
     */
    public static func PlanarArea(p : Polygon) : Float64{
        CoordinateEngine.PlanarArea(p.coordinates.toArray())
    }

}
