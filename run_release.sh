#!/usr/bin/env zsh

# 确保在 flutter 项目根目录下运行
cd "$(dirname "$0")"

# 定义并寻找 h-flutter 执行文件路径，避免直接 source ~/.zshrc 导致脚本卡死或加载缓慢
H_FLUTTER_BIN="h-flutter"
IOS_FLUTTER_BIN="${IOS_FLUTTER_BIN:-flutter}"
DEVICE_SCAN_TIMEOUT="${DEVICE_SCAN_TIMEOUT:-5}"
OHOS_BUILD_PROFILE="ohos/build-profile.json5"
ORIGINAL_OHOS_SIGNING_CONFIG=""

# 补充常见 Flutter 路径
if ! command -v "$IOS_FLUTTER_BIN" &>/dev/null; then
    if [ -x "/opt/homebrew/bin/flutter" ]; then
        IOS_FLUTTER_BIN="/opt/homebrew/bin/flutter"
    elif [ -x "$HOME/flutter/bin/flutter" ]; then
        IOS_FLUTTER_BIN="$HOME/flutter/bin/flutter"
    fi
fi

if ! command -v h-flutter &>/dev/null; then
    # 1. 尝试常见默认路径
    if [ -x "$HOME/flutter_flutter/bin/flutter" ]; then
        H_FLUTTER_BIN="$HOME/flutter_flutter/bin/flutter"
    # 2. 从 ~/.zshrc 中安全提取 h-flutter 别名定义的实际路径，而不执行其脚本
    elif [ -f "$HOME/.zshrc" ]; then
        EXTRACTED_PATH=$(grep -E "^alias h-flutter=" "$HOME/.zshrc" | cut -d'=' -f2- | tr -d '"'\' | tr -d '[:space:]')
        # 替换 $HOME 或 ~
        EXTRACTED_PATH=${EXTRACTED_PATH//\$HOME/$HOME}
        EXTRACTED_PATH=${EXTRACTED_PATH//\~/$HOME}
        if [ -x "$EXTRACTED_PATH" ]; then
            H_FLUTTER_BIN="$EXTRACTED_PATH"
        fi
    fi
fi

# HarmonyOS SDK 环境变量配置
if [ -z "${HOS_SDK_HOME:-}" ] || [ ! -d "$HOS_SDK_HOME" ]; then
    if [ -d "$HOME/Library/Huawei/CommandLineTools/current/sdk" ]; then
        export HOS_SDK_HOME="$HOME/Library/Huawei/CommandLineTools/current/sdk"
    elif [ -d "/Applications/DevEco-Studio.app/Contents/sdk" ]; then
        export HOS_SDK_HOME="/Applications/DevEco-Studio.app/Contents/sdk"
    fi
fi
if [ -n "${HOS_SDK_HOME:-}" ]; then
    export DEVECO_SDK_HOME="$HOS_SDK_HOME"
    export OHOS_SDK_HOME="$HOS_SDK_HOME"
fi

# 确保 CommandLineTools 的 bin 和 toolchains (hdc, hvigorw, ohpm) 在 PATH 中
if [ -d "$HOME/Library/Huawei/CommandLineTools/current/bin" ]; then
    export PATH="$HOME/Library/Huawei/CommandLineTools/current/bin:$PATH"
fi
if [ -d "${HOS_SDK_HOME:-}/default/openharmony/toolchains" ]; then
    export PATH="${HOS_SDK_HOME}/default/openharmony/toolchains:$PATH"
fi

# 出错时立即退出
set -e

DEVICE_TYPE=""
DEVICE_ID=""
SHOW_SIMULATOR=false
DRY_RUN=false

print_usage() {
    echo "使用方法: ./run_release.sh [-s] [-d device-id] [--dry-run] [ios|ohos|harmony|android]"
}

list_ios_devices() {
    "$IOS_FLUTTER_BIN" devices --device-timeout="$DEVICE_SCAN_TIMEOUT" 2>/dev/null || true
}

list_ohos_devices() {
    if command -v "$H_FLUTTER_BIN" &> /dev/null || [ -x "$H_FLUTTER_BIN" ]; then
        "$H_FLUTTER_BIN" devices --device-timeout="$DEVICE_SCAN_TIMEOUT" 2>/dev/null || true
    fi
}

find_ios_device_id() {
    local devices_output="${1:-}"
    if [ -z "$devices_output" ]; then
        devices_output=$(list_ios_devices)
    fi

    echo "$devices_output" | awk -F '•' '
        NF >= 4 {
            id = $2
            platform = $3
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", id)
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", platform)
            if (platform == "ios" && id != "" && $0 !~ /[Ss]imulator|[Ee]mulator/) {
                print id
                exit
            }
        }
    '
}

find_ohos_device_id() {
    local devices_output="${1:-}"
    if [ -z "$devices_output" ]; then
        devices_output=$(list_ohos_devices)
    fi

    echo "$devices_output" | awk -F '•' '
        NF >= 4 {
            id = $2
            platform = $3
            os = $4
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", id)
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", platform)
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", os)
            if (id != "" && (tolower(platform) ~ /ohos/ || tolower(os) ~ /ohos|harmony/)) {
                print id
                exit
            }
        }
    '
}

build_ios_candidates() {
    local devices_output="$1"

    echo "$devices_output" | awk -F '•' -v show_sim="$SHOW_SIMULATOR" '
        NF >= 4 {
            name = $1
            id = $2
            platform = $3
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", name)
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", id)
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", platform)
            if (platform == "ios" && id != "") {
                if (show_sim == "true" || $0 !~ /[Ss]imulator|[Ee]mulator/) {
                    print "ios\t" id "\t" name
                }
            }
        }
    '
}

build_android_candidates() {
    local devices_output="$1"

    echo "$devices_output" | awk -F '•' -v show_sim="$SHOW_SIMULATOR" '
        NF >= 4 {
            name = $1
            id = $2
            platform = $3
            os = $4
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", name)
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", id)
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", platform)
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", os)
            if ((tolower(platform) ~ /android/ || tolower(os) ~ /android/) && id != "") {
                if (show_sim == "true" || $0 !~ /[Ee]mulator/) {
                    print "android\t" id "\t" name
                }
            }
        }
    '
}

build_ohos_candidates() {
    local devices_output="$1"

    echo "$devices_output" | awk -F '•' '
        NF >= 4 {
            name = $1
            id = $2
            platform = $3
            os = $4
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", name)
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", id)
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", platform)
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", os)
            if (id != "" && (tolower(platform) ~ /ohos/ || tolower(os) ~ /ohos|harmony/)) {
                print "ohos\t" id "\t" name
            }
        }
    '
}

candidate_count() {
    local candidates="$1"
    echo "$candidates" | awk 'NF { count++ } END { print count + 0 }'
}

find_candidate_by_id() {
    local candidates="$1"
    local device_id="$2"

    echo "$candidates" | awk -F '\t' -v target="$device_id" '$2 == target { print; exit }'
}

select_candidate() {
    local candidates="$1"
    local count
    count=$(candidate_count "$candidates")

    if [ "$count" -eq 0 ]; then
        return 1
    fi

    if [ "$count" -eq 1 ]; then
        echo "$candidates"
        return 0
    fi

    echo "检测到多个可用设备，请选择：" >&2
    local index=1
    local type id name
    while IFS=$'\t' read -r type id name; do
        [ -z "$type" ] && continue
        echo "[$index] $name ($type) - $id" >&2
        index=$((index + 1))
    done <<< "$candidates"

    local choice
    printf 'Please choose one (or "q" to quit): ' >&2
    read -r choice

    if [ "$choice" = "q" ] || [ "$choice" = "Q" ]; then
        return 130
    fi

    if ! echo "$choice" | grep -Eq '^[0-9]+$' || [ "$choice" -lt 1 ] || [ "$choice" -gt "$count" ]; then
        echo "❌ 无效的选择: $choice" >&2
        exit 1
    fi

    echo "$candidates" | awk -v selected="$choice" 'NF { row++ } row == selected { print; exit }'
}

apply_candidate() {
    local candidate="$1"
    local selected_name
    IFS=$'\t' read -r DEVICE_TYPE DEVICE_ID selected_name <<< "$candidate"
}

ios_device_is_simulator() {
    local device_id="$1"
    local devices_output="${IOS_DEVICES:-}"

    if echo "$device_id" | grep -Eq '^[[:xdigit:]]{8}-[[:xdigit:]]{4}-[[:xdigit:]]{4}-[[:xdigit:]]{4}-[[:xdigit:]]{12}$'; then
        return 0
    fi

    if [ -z "$devices_output" ]; then
        return 1
    fi

    echo "$devices_output" | awk -v target="$device_id" '
        index($0, target) > 0 && $0 ~ /[Ss]imulator|[Ee]mulator/ { found = 1 }
        END { exit found ? 0 : 1 }
    '
}

read_ohos_default_signing_config() {
    PROFILE_PATH="$OHOS_BUILD_PROFILE" node <<'NODE'
const fs = require('node:fs');

const source = fs.readFileSync(process.env.PROFILE_PATH, 'utf8');
const match = source.match(
  /(\"products\"\s*:\s*\[\s*\{\s*\"name\"\s*:\s*\"default\"[\s\S]*?\"signingConfig\"\s*:\s*\")([^\"]+)(\")/,
);

if (!match) {
  throw new Error('Unable to find the default HarmonyOS signing config.');
}

process.stdout.write(match[2]);
NODE
}

write_ohos_default_signing_config() {
    local signing_config="$1"
    PROFILE_PATH="$OHOS_BUILD_PROFILE" SIGNING_CONFIG="$signing_config" node <<'NODE'
const fs = require('node:fs');

const profilePath = process.env.PROFILE_PATH;
const signingConfig = process.env.SIGNING_CONFIG;
const source = fs.readFileSync(profilePath, 'utf8');
const profile = JSON.parse(source);
const signingConfigExists = (profile.app?.signingConfigs ?? [])
  .some((item) => item.name === signingConfig);

if (!signingConfigExists) {
  throw new Error(`HarmonyOS signing config does not exist: ${signingConfig}`);
}

const pattern = /(\"products\"\s*:\s*\[\s*\{\s*\"name\"\s*:\s*\"default\"[\s\S]*?\"signingConfig\"\s*:\s*\")([^\"]+)(\")/;
if (!pattern.test(source)) {
  throw new Error('Unable to find the default HarmonyOS signing config.');
}

const updated = source.replace(pattern, `$1${signingConfig}$3`);
const temporaryPath = `${profilePath}.run-release-${process.pid}.tmp`;
const mode = fs.statSync(profilePath).mode;
fs.writeFileSync(temporaryPath, updated, { mode });
fs.renameSync(temporaryPath, profilePath);
NODE
}

restore_ohos_signing_config() {
    if [ -n "$ORIGINAL_OHOS_SIGNING_CONFIG" ]; then
        write_ohos_default_signing_config "$ORIGINAL_OHOS_SIGNING_CONFIG"
        echo "🔐 已恢复 HarmonyOS 签名配置: $ORIGINAL_OHOS_SIGNING_CONFIG"
        ORIGINAL_OHOS_SIGNING_CONFIG=""
    fi
}

use_ohos_device_signing() {
    ORIGINAL_OHOS_SIGNING_CONFIG=$(read_ohos_default_signing_config)
    if [ "$ORIGINAL_OHOS_SIGNING_CONFIG" != "debug" ]; then
        write_ohos_default_signing_config "debug"
        echo "🔐 HarmonyOS 真机运行临时使用 debug 签名。"
    fi
}

# 解析脚本参数
while [[ "$#" -gt 0 ]]; do
    case $1 in
        -s|--simulator) SHOW_SIMULATOR=true; shift ;;
        -d|--device)
            if [ -z "${2:-}" ]; then
                echo "❌ 缺少 device-id"
                print_usage
                exit 1
            fi
            DEVICE_ID="$2"
            shift 2
            ;;
        --dry-run) DRY_RUN=true; shift ;;
        -h|--help) print_usage; exit 0 ;;
        ios|ohos|harmony|android) DEVICE_TYPE="$1"; shift ;;
        *) echo "❌ 未知的参数: $1"; print_usage; exit 1 ;;
    esac
done

# 如果没有传入参数，尝试自动检测
if [ -z "$DEVICE_TYPE" ]; then
    echo "🔍 尝试自动检测连接的设备..."
    
    # 获取普通设备 (iOS / Android)
    FLUTTER_DEVICES=$(list_ios_devices)
    IOS_CANDIDATES=$(build_ios_candidates "$FLUTTER_DEVICES")
    ANDROID_CANDIDATES=$(build_android_candidates "$FLUTTER_DEVICES")
    
    # 如果有 h-flutter 执行文件，也获取其设备列表合并
    H_DEVICES=$(list_ohos_devices)
    OHOS_CANDIDATES=$(build_ohos_candidates "$H_DEVICES")
    DEVICE_CANDIDATES=$(printf "%s\n%s\n%s\n" "$IOS_CANDIDATES" "$ANDROID_CANDIDATES" "$OHOS_CANDIDATES" | awk 'NF')

    if [ -n "$DEVICE_ID" ]; then
        SELECTED_CANDIDATE=$(find_candidate_by_id "$DEVICE_CANDIDATES" "$DEVICE_ID")
        if [ -z "$SELECTED_CANDIDATE" ]; then
            if echo "$DEVICE_ID" | grep -q ':'; then
                DEVICE_TYPE="ohos"
            elif echo "$ANDROID_CANDIDATES" | grep -q "$DEVICE_ID"; then
                DEVICE_TYPE="android"
            else
                DEVICE_TYPE="ios"
            fi
            echo "📱 使用指定设备: $DEVICE_ID"
        else
            apply_candidate "$SELECTED_CANDIDATE"
            echo "📱 使用指定设备: $DEVICE_ID"
        fi
    else
        SELECTED_CANDIDATE=$(select_candidate "$DEVICE_CANDIDATES") || {
            local selection_status=$?
            [ "$selection_status" -eq 130 ] && exit 0
            echo "❌ 未能自动识别到受支持的真机设备 (iOS/Android/HarmonyOS)。"
            echo "请检查设备连接，或使用 -d 指定 device-id。"
            exit 1
        }
        apply_candidate "$SELECTED_CANDIDATE"
        echo "📱 已选择设备: $DEVICE_ID"
    fi
fi

if [ "$DEVICE_TYPE" = "ios" ]; then
    if [ -z "$DEVICE_ID" ]; then
        IOS_DEVICES=$(list_ios_devices)
        IOS_CANDIDATES=$(build_ios_candidates "$IOS_DEVICES")
        SELECTED_CANDIDATE=$(select_candidate "$IOS_CANDIDATES") || {
            local selection_status=$?
            [ "$selection_status" -eq 130 ] && exit 0
            echo "❌ iOS Release 模式需要真实设备，当前没有找到可用的 iPhone 真机。"
            echo "当前 Flutter 设备列表："
            "$IOS_FLUTTER_BIN" devices || true
            exit 1
        }
        apply_candidate "$SELECTED_CANDIDATE"
    fi

    if [ -z "$DEVICE_ID" ]; then
        echo "❌ iOS Release 模式需要真实设备，当前没有找到可用的 iPhone 真机。"
        echo "当前 Flutter 设备列表："
        "$IOS_FLUTTER_BIN" devices || true
        exit 1
    fi

    if ios_device_is_simulator "$DEVICE_ID"; then
        echo "❌ iOS Release 模式不支持 Simulator: $DEVICE_ID"
        echo "请连接并解锁 iPhone 真机，或使用 -d 指定真机 device-id。"
        exit 1
    fi

    if [ "$DRY_RUN" = "true" ]; then
        echo "🔍 [DRY RUN] 目标设备: $DEVICE_ID ($DEVICE_TYPE)"
        echo "🔍 [DRY RUN] 执行命令: $IOS_FLUTTER_BIN run --release -d $DEVICE_ID"
        exit 0
    fi

    echo "🚀 正在 iOS 真机上启动 (Release 模式): $DEVICE_ID"
    "$IOS_FLUTTER_BIN" run --release -d "$DEVICE_ID"
elif [ "$DEVICE_TYPE" = "ohos" ] || [ "$DEVICE_TYPE" = "harmony" ]; then
    if [ -z "$DEVICE_ID" ]; then
        H_DEVICES=$(list_ohos_devices)
        OHOS_CANDIDATES=$(build_ohos_candidates "$H_DEVICES")
        SELECTED_CANDIDATE=$(select_candidate "$OHOS_CANDIDATES") || {
            local selection_status=$?
            [ "$selection_status" -eq 130 ] && exit 0
            echo "❌ 当前没有找到可用的 HarmonyOS 设备。"
            echo "请检查设备连接，或使用 -d 指定 device-id。"
            exit 1
        }
        apply_candidate "$SELECTED_CANDIDATE"
    fi

    if [ "$DRY_RUN" = "true" ]; then
        echo "🔍 [DRY RUN] 目标设备: $DEVICE_ID ($DEVICE_TYPE)"
        echo "🔍 [DRY RUN] 依赖同步: $H_FLUTTER_BIN pub get"
        echo "🔍 [DRY RUN] 执行命令: $H_FLUTTER_BIN run --release --no-pub -d $DEVICE_ID"
        exit 0
    fi

    echo "🚀 准备在 HarmonyOS 设备上启动 (Release 模式)..."

    trap restore_ohos_signing_config EXIT
    use_ohos_device_signing

    echo "🔄 解析 HarmonyOS 依赖..."
    "$H_FLUTTER_BIN" pub get
    if [ -f "l10n.yaml" ]; then
        echo "🔄 生成多语言代码..."
        "$IOS_FLUTTER_BIN" gen-l10n
    fi

    if [ -n "$DEVICE_ID" ]; then
        echo "🚀 执行 $H_FLUTTER_BIN run --release --no-pub -d $DEVICE_ID..."
        "$H_FLUTTER_BIN" run --release --no-pub -d "$DEVICE_ID"
    else
        echo "🚀 执行 $H_FLUTTER_BIN run --release --no-pub..."
        "$H_FLUTTER_BIN" run --release --no-pub
    fi
elif [ "$DEVICE_TYPE" = "android" ]; then
    if [ ! -d "android" ]; then
        echo "❌ 当前工程未包含 Android 平台工程 (android/)"
        exit 1
    fi

    if [ -z "$DEVICE_ID" ]; then
        FLUTTER_DEVICES=$(list_ios_devices)
        ANDROID_CANDIDATES=$(build_android_candidates "$FLUTTER_DEVICES")
        SELECTED_CANDIDATE=$(select_candidate "$ANDROID_CANDIDATES") || {
            local exit_code=$?
            [ "$exit_code" -eq 130 ] && exit 0
            echo "❌ 当前没有找到可用的 Android 设备。"
            echo "当前 Flutter 设备列表："
            "$IOS_FLUTTER_BIN" devices || true
            exit 1
        }
        apply_candidate "$SELECTED_CANDIDATE"
    fi

    if [ "$DRY_RUN" = "true" ]; then
        echo "🔍 [DRY RUN] 目标设备: $DEVICE_ID ($DEVICE_TYPE)"
        echo "🔍 [DRY RUN] 执行命令: $IOS_FLUTTER_BIN run --release -d $DEVICE_ID"
        exit 0
    fi

    echo "🚀 正在 Android 设备上启动 (Release 模式): $DEVICE_ID"
    "$IOS_FLUTTER_BIN" run --release -d "$DEVICE_ID"
else
    echo "❌ 未知的设备类型: $DEVICE_TYPE"
    print_usage
    exit 1
fi
