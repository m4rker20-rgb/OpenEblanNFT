# Сборка OpenEblanNFT из исходников

Пайплайн полностью воспроизводим на Windows/Linux/macOS: нужен **Python 3.8+** и **JDK 8+**.

## Что понадобится

Финальный DEX собирается из smali (источник — `src/core-smali/`). Инструменты берутся с Maven Central:

| Артефакт | Версия | URL |
|---|---|---|
| baksmali | 2.5.2 | `https://repo1.maven.org/maven2/org/smali/baksmali/2.5.2/baksmali-2.5.2.jar` |
| smali | 2.5.2 | `https://repo1.maven.org/maven2/org/smali/smali/2.5.2/smali-2.5.2.jar` |
| dexlib2 | 2.5.2 | `https://repo1.maven.org/maven2/org/smali/dexlib2/2.5.2/dexlib2-2.5.2.jar` |
| util (smali) | 2.5.2 | `https://repo1.maven.org/maven2/org/smali/util/2.5.2/util-2.5.2.jar` |
| antlr-runtime | 3.5.2 | `https://repo1.maven.org/maven2/org/antlr/antlr-runtime/3.5.2/antlr-runtime-3.5.2.jar` |
| jcommander | 1.82 | `https://repo1.maven.org/maven2/com/beust/jcommander/1.82/jcommander-1.82.jar` |
| guava | 30.1.1-jre | `https://repo1.maven.org/maven2/com/google/guava/guava/30.1.1-jre/guava-30.1.1-jre.jar` |
| failureaccess | 1.0.1 | `https://repo1.maven.org/maven2/com/google/guava/failureaccess/1.0.1/failureaccess-1.0.1.jar` |
| jsr305 | 3.0.2 | `https://repo1.maven.org/maven2/com/google/code/findbugs/jsr305/3.0.2/jsr305-3.0.2.jar` |
| checker-qual | 3.8.0 | `https://repo1.maven.org/maven2/org/checkerframework/checker-qual/3.8.0/checker-qual-3.8.0.jar` |
| error_prone_annotations | 2.5.1 | `https://repo1.maven.org/maven2/com/google/errorprone/error_prone_annotations/2.5.1/error_prone_annotations-2.5.1.jar` |
| j2objc-annotations | 1.3 | `https://repo1.maven.org/maven2/com/google/j2objc/j2objc-annotations/1.3/j2objc-annotations-1.3.jar` |

Скачайте все jar в одну папку, например `tools/m2/`.

Для чтения/правки Java-кода пригодится [jadx](https://github.com/skylot/jadx) — в `src/core-java-reference/` уже лежит результат декомпиляции. Java-файлы — справочный материал: **собирается** DEX из smali, потому что для компиляции Java понадобились бы полные классы exteraGram в classpath.

## Шаги сборки

### 1. Собрать DEX-ядро из smali

```bash
java -cp "tools/m2/*" org.jf.smali.Main assemble src/core-smali -o build/classes_clean.dex
```

### 2. Проверить, что в DEX нет сетевых артефактов

```bash
# PowerShell / bash: в бинарнике не должно быть ни одного совпадения
grep -c "128.140.65.15" build/classes_clean.dex   # 0
grep -c "HttpURLConnection" build/classes_clean.dex # 0
grep -c "/api/v1/" build/classes_clean.dex          # 0
```

### 3. Собрать финальный .plugin

Скрипт упаковывает `src/eblannft_runtime/` в ZIP, кодирует в base64, вшивает его и DEX в загрузчик `src/OpenEblanNFT_loader.py` и обновляет `_PAYLOAD_SHA256` (загрузчик проверяет hash при распаковке).

Пути в `tools/assemble.py` задаются константами в начале файла (`RUNTIME_DIR`, `DEX`, `PLUGIN`) — поправьте под свою структуру, затем:

```bash
python tools/assemble.py
python -m py_compile build/OpenEblanNFT.plugin   # проверка синтаксиса
```

Скрипт печатает размеры и sha256 и делает самопроверку: декодирует блобы обратно из финального файла и сверяет хеши.

## Разбор чужой/своей сборки (.plugin → исходники)

```bash
python tools/extract.py
```

Скрипт читает `.plugin`, декодирует `_DEX_B64` и `_PAYLOAD_B64`, распаковывает runtime и сохраняет всё в `extracted/`. Дальше:

```bash
java -cp "tools/m2/*" org.jf.baksmali.Main disassemble extracted/classes.dex -o extracted/smali_out
jadx -d extracted/dex_src extracted/classes.dex   # читаемая Java (справочно)
```

## Проверка «чистоты»

После любых правок убедитесь, что в финальных артефактах нет:

- IP-адресов/доменов (например, скан бинарника DEX на подстроку `http`),
- `urllib` / `urlopen` в Python-части,
- модулей `sync_client.py` / `updater.py` в payload,
- констант `EBLANNFT_UPDATE_BASE`, ключа плагина, путей `/api/v1/`.

Только после этого можно говорить о локальной (offline) сборке.
