package com.spam.resolvex.entity;




import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(
    name = "complaint_follows",
    uniqueConstraints = {
        @UniqueConstraint(
            columnNames = {"user_id", "complaint_id"}
        )
    }
)
public class ComplaintFollow {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "follow_id")
    private Long followId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "complaint_id", nullable = false)
    private Complaint complaint;

    @Column(name = "followed_at",
            nullable = false, updatable = false)
    private LocalDateTime followedAt;

    public ComplaintFollow() {
    }

    @PrePersist
    protected void onCreate() {
        followedAt = LocalDateTime.now();
    }

	public Long getFollowId() {
		return followId;
	}

	public void setFollowId(Long followId) {
		this.followId = followId;
	}

	public User getUser() {
		return user;
	}

	public void setUser(User user) {
		this.user = user;
	}

	public Complaint getComplaint() {
		return complaint;
	}

	public void setComplaint(Complaint complaint) {
		this.complaint = complaint;
	}

	public LocalDateTime getFollowedAt() {
		return followedAt;
	}

	public void setFollowedAt(LocalDateTime followedAt) {
		this.followedAt = followedAt;
	}

    // Generate getters and setters.
}

