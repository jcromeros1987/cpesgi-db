import subprocess
import sys


DOCKER_IMAGE = "siia-migraciones"
DB_CONTAINER = "siia-db"


MIGRACIONES = [
    ["migraciones/personas_masivo.py"],
    ["migraciones/nombramientos_masivo.py"],
    ["migraciones/estimulos14_masivo.py", "EstimulosEquivalencia"],
    ["migraciones/estimulos14_masivo.py", "EstimulosPride"],
    ["migraciones/estimulos14_masivo.py", "EstimulosPun"],
    ["migraciones/estimulos14_masivo.py", "EstimulosRdunja"],
    ["migraciones/estimulos14_masivo.py", "EstimulosReccat"],
    #["migraciones/estimulos14_masivo.py", "EstimulosSni"],
    ["migraciones/estimulos15_masivo.py", "EstimulosCatedra"],
    #["migraciones/estimulos15_masivo.py", "EstimulosEspeciales"],
    ["migraciones/estimulos15_pepasig_masivo.py", "EstimulosHonorisCausa"],
    ["migraciones/estimulos15_pepasig_masivo.py", "EstimulosPepasig"],
    ["migraciones/estimulos15_pepasig_masivo.py", "EstimulosSnca"],
    ["migraciones/estimulos15_pepasig_masivo.py", "EstimulosPaspa"],
    ["migraciones/proyectos.py"],
    ["migraciones/proyectos_personas.py"],
]


def run_command(command: list[str]) -> None:
    print(f"\n>> Ejecutando: {' '.join(command)}")
    subprocess.run(command, check=True)


def main() -> int:
    try:
        run_command(["docker", "build", "-f", "Dockerfile.python-runner", "-t", DOCKER_IMAGE, "."])

        for migracion in MIGRACIONES:
            command = [
                "docker",
                "run",
                "--rm",
                "--env-file",
                ".env",
                "-e",
                "D_host=127.0.0.1",
                "-e",
                "D_port=5432",
                "--network",
                f"container:{DB_CONTAINER}",
                DOCKER_IMAGE,
                "python",
                *migracion,
            ]
            run_command(command)

        print("\nMigraciones completadas correctamente.")
        return 0
    except subprocess.CalledProcessError as exc:
        print(f"\nError ejecutando comando (codigo {exc.returncode}).")
        return exc.returncode
    except FileNotFoundError:
        print("\nNo se encontro 'docker' en el PATH.")
        return 127


if __name__ == "__main__":
    sys.exit(main())
