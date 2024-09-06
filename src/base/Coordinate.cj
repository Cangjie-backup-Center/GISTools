/**
  This file is created by Yu Dong (2023).
  License  : Apache 2.0
  FileName : Coordinate.cj
  Author   : Yu Dong
  Version  : 1.0.0
  Date     : 20230424
  Note     : First Commit
 */

/**
 * @file
 * Coordinate
 */
package gistools.base

/**
 * Coordinate with x and y
 * @author Yu Dong
 * @since 0.38.2
 */
public open class Coordinate <: OrderedPair & ToString{

    // coordinate x (or longitude)
    private var _x : Float64

    // coordinate y (or latitiude)
    private var _y : Float64
    
    /**
     * The Property is to get the x coordinate
     *
     * @since 0.38.2
     */
    public mut prop x : Float64 {
        get() {_x}
        set(v) {_x = v}
    }
    
    /**
     * The Property is to get the y coordinate
     *
     * @since 0.38.2
     */
    public mut prop y : Float64 {
        get() {_y}
        set(v) {_y = v}
    }

    /**
     * The Function is init constructor
     *
     * @since 0.38.2
     */
    public init(x : Float64, y : Float64) {
        this._x = x
        this._y = y
    }

    /**
     * The Function is create a Coordinate from array
     *
     * @param arr of Array<Float64>
     *
     * @return Type of Option<Coordinate>
     * @since 0.38.2
     */
    public static func fromArray(arr : Array<Float64>) : ?Coordinate {
        if (arr.size != 2) {
            None
        } else {
            Coordinate(arr[0], arr[1])
        }
    }

    /**
     * The Function is to String
     *
     * @return Type of String
     * @since 0.38.2
     */
    public func toString() : String {
        "(${_x}, ${_y})"
    }
}


/**
 * Coordinate with longitude and latitude
 * @author Yu Dong
 * @since 0.38.2
 */
public class LatLng <: Coordinate {


    /**
     * The Function is init constructor
     *
     * @since 0.38.2
     */
    public init(lat : Float64, lng : Float64) {
        super(lng, lat)
    }
}