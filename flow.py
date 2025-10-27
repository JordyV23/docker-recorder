# flow.py
import subprocess
from prefect import flow, task
from datetime import datetime

# Asume que test.robot está en el mismo directorio.
# El archivo test.robot necesita ser copiado al WORKDIR del contenedor (e.g., /opt/prefect)

@task(log_prints=True)
def run_robot_tests(video_name: str):
    """
    Ejecuta Robot Framework y asume que los scripts de grabación
    se llaman dentro de los Setup/Teardown de la suite.
    """
    # Define la ruta completa para el archivo de video que será creado
    video_path = f"/videos/{video_name}.mp4"
    
    print(f"Preparando para ejecutar Robot Framework. El video se guardará como: {video_path}")
    
    # Ejecuta Robot Framework. Asume que test.robot estará en el WORKDIR /opt/prefect
    # Nota: El start_recording.sh/stop_recording.sh deberían estar integrados
    # en el test.robot (como se sugirió en el análisis previo).
    command = ["robot", "test.robot"]
    
    # Ejecutar el comando
    result = subprocess.run(command, capture_output=True, text=True, check=False)
    
    # Imprimir logs de Robot
    print("Robot Framework STDOUT:")
    print(result.stdout)
    
    if result.returncode != 0:
        print("Robot Framework FAILED STDERR:")
        print(result.stderr)
        raise RuntimeError(f"Robot Framework execution failed with code {result.returncode}")

    # --- Manejo del video (Opcional, pero recomendado) ---
    # Verifica que el video se haya creado y lo sube como un artefacto de Prefect
    # (Requeriría librerías de Prefect y una función task adicional para subir el archivo
    # a un storage como S3/GCS o usar la función prefect.artifacts.create_artifact)
    print(f"Buscando el video en: {video_path}")
    # Nota: En un entorno real, aquí se subiría el archivo a un storage
    
    return result.returncode

@flow(name="Robot Framework Video Test Flow")
def video_test_flow():
    # Genera un nombre de archivo único para la grabación
    run_id = datetime.now().strftime("%Y%m%d_%H%M%S")
    video_filename = f"robot_test_{run_id}"
    
    run_robot_tests(video_filename)

if __name__ == "__main__":
    video_test_flow.serve(
        name="robot-video-deployment",
        cron="*/5 * * * *", # Ejemplo: se ejecuta cada 5 minutos
        tags=["robot", "video"],
        parameters={},
        # Esto hace que Prefect use el Dockerfile para crear y usar la imagen
        # Este paso es crítico para que se use el contenedor con Xvfb/ffmpeg.
        # Debe apuntar al pool de workers configurado en el contenedor.
        # work_pool_name="default-pool" 
    )