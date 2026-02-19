package com.trailmate.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;

@Embeddable
public class TrailWaypoint {

    @Column(name = "sequence_num")
    private Integer sequenceNum;

    @Column(name = "latitude")
    private Double latitude;

    @Column(name = "longitude")
    private Double longitude;

    public TrailWaypoint() {}

    public TrailWaypoint(Integer sequenceNum, Double latitude, Double longitude) {
        this.sequenceNum = sequenceNum;
        this.latitude = latitude;
        this.longitude = longitude;
    }

    public Integer getSequenceNum() { return sequenceNum; }
    public void setSequenceNum(Integer sequenceNum) { this.sequenceNum = sequenceNum; }

    public Double getLatitude() { return latitude; }
    public void setLatitude(Double latitude) { this.latitude = latitude; }

    public Double getLongitude() { return longitude; }
    public void setLongitude(Double longitude) { this.longitude = longitude; }
}
