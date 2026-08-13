# Artifact identities

| Artifact | Identity | Publication status |
| --- | --- | --- |
| Original local ZIP | SHA-256 `849194bba88e6f8f7090a2312957b7f3bd9a85961a13b8c33b842bb79db34d89` | Tracked; required by recovery tests |
| `main.dex` inside original ZIP | SHA-256 `a407674bba778267bac3d50bbdf528fa72fc219f46ef0463ad91bc58a56e82b9` | Inside the tracked ZIP |
| v24 source snapshot | Git tree `177f41ee70cd5c74fc19119a7145bd853e8986ba` | Tracked and verified by CI |
| Full v24 Git history bundle | SHA-256 `de554e36ed71fd0c76fbcf392c95d22e0d5df5ee8599bdecd54f4cc367ed0cbc` | Local-only; ignored because deleted history contains signing configuration |
| Deterministic recovered ZIP | SHA-256 `9cc8efaa4d07459c554d228a4645300881a04b915148d8df7166c4dd3aa31c3f` | Generated CI artifact |
| Official v29.0.1 Zygisk ZIP | SHA-256 `e9f58672b8d8846389d25f67e478a06c48e4ae6d78e185a35e0797ca713a3d57` | External comparison artifact |
