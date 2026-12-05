package screenshot

import (
	"encoding/json"
	"fmt"
	"os/exec"
)

// Sway support: the compositor is detected already, but window capture and
// window snap targets were missing. Both are built from `swaymsg -t get_tree`.

type swayRect struct {
	X      int32 `json:"x"`
	Y      int32 `json:"y"`
	Width  int32 `json:"width"`
	Height int32 `json:"height"`
}

type swayNode struct {
	Type          string     `json:"type"`
	Name          string     `json:"name"`
	PID           *int       `json:"pid"`
	Visible       *bool      `json:"visible"`
	Focused       bool       `json:"focused"`
	Rect          swayRect   `json:"rect"`
	Nodes         []swayNode `json:"nodes"`
	FloatingNodes []swayNode `json:"floating_nodes"`
}

func swayTree() (*swayNode, error) {
	out, err := exec.Command("swaymsg", "--raw", "-t", "get_tree").Output()
	if err != nil {
		return nil, fmt.Errorf("swaymsg get_tree: %w", err)
	}
	var root swayNode
	if err := json.Unmarshal(out, &root); err != nil {
		return nil, fmt.Errorf("parse sway tree: %w", err)
	}
	return &root, nil
}

func walkSway(node *swayNode, fn func(*swayNode)) {
	fn(node)
	for i := range node.Nodes {
		walkSway(&node.Nodes[i], fn)
	}
	for i := range node.FloatingNodes {
		walkSway(&node.FloatingNodes[i], fn)
	}
}

func isSwayView(node *swayNode) bool {
	return node.PID != nil && node.Rect.Width > 0 && node.Rect.Height > 0
}

func getSwayActiveWindow() (*WindowGeometry, error) {
	root, err := swayTree()
	if err != nil {
		return nil, err
	}
	var found *swayNode
	walkSway(root, func(n *swayNode) {
		if found == nil && n.Focused && isSwayView(n) {
			found = n
		}
	})
	if found == nil {
		return nil, fmt.Errorf("no focused window")
	}
	return &WindowGeometry{
		X:      found.Rect.X,
		Y:      found.Rect.Y,
		Width:  found.Rect.Width,
		Height: found.Rect.Height,
		Scale:  1,
	}, nil
}

// GetSwayWindowSnapTargets lists the visible windows so the region HUD can
// snap to them: click a window, or drag a free region.
func GetSwayWindowSnapTargets() []SnapTarget {
	root, err := swayTree()
	if err != nil {
		return nil
	}

	seen := map[[4]int32]bool{}
	var targets []SnapTarget

	walkSway(root, func(n *swayNode) {
		if !isSwayView(n) {
			return
		}
		if n.Visible != nil && !*n.Visible {
			return
		}
		if n.Rect.Width < 8 || n.Rect.Height < 8 {
			return
		}
		key := [4]int32{n.Rect.X, n.Rect.Y, n.Rect.Width, n.Rect.Height}
		if seen[key] {
			return
		}
		seen[key] = true
		targets = append(targets, SnapTarget{
			Name:   n.Name,
			Type:   "window",
			X:      float64(n.Rect.X),
			Y:      float64(n.Rect.Y),
			Width:  float64(n.Rect.Width),
			Height: float64(n.Rect.Height),
		})
	})

	return targets
}
