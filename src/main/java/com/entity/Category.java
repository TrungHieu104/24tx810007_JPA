package com.entity;

import java.util.List;
import jakarta.persistence.*;
import lombok.*;

@AllArgsConstructor
@NoArgsConstructor
@Data
@Entity
@Table(name="Category")
@NamedQuery(name="Category.findAll", query="SELECT c FROM Category c")
public class Category {
    @Id
    @Column(name="CategoryId")
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    
    @Column(columnDefinition = "NVARCHAR(255)")
    private String name;
    
    private int status;
    
    @Column(columnDefinition = "NVARCHAR(1000)")
    private String images;
    
    private String code;
    
    //bi-directional many-to-one association to Video
    @OneToMany(mappedBy="category")
    private List<Video> videos;
    
    public Video addVideo(Video video) {
        getVideos().add(video);
        video.setCategory(this);
        return video;
    }

    public Video removeVideo(Video video) {
        getVideos().remove(video);
        video.setCategory(null);
        return video;
    }
}
