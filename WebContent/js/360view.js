function start360View() {
    const container = document.getElementById('panoramaContainer');
    container.style.display = 'block';

    const image360 = 'products/<%= file_name %>'; // Adjust the path dynamically
    const panorama = new PANOLENS.ImagePanorama(image360);
    const viewer = new PANOLENS.Viewer({ container: container });

    viewer.add(panorama);

    panorama.addEventListener('enter-fade-start', () => {
        console.log("Panorama loaded successfully!");
    });

    panorama.addEventListener('error', (event) => {
        console.error("Error loading panorama:", event);
    });
}