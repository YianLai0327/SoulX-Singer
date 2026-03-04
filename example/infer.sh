#!/bin/bash

script_dir=$(dirname "$(realpath "$0")")
root_dir=$(dirname "$script_dir")

cd $root_dir || exit
export PYTHONPATH=$root_dir:$PYTHONPATH

model_path=pretrained_models/SoulX-Singer/model.pt
config=soulxsinger/config/soulxsinger.yaml
phoneset_path=soulxsinger/utils/phoneme/phone_set.json
control=score  # melody or score

# language
language=Mandarin

# reference singer audio prompt
prompt_wav_path=example/audio/zh_prompt.mp3

# metadata of audio prompt (need to generate by preprocess.sh first) 
prompt_metadata_path=example/audio/zh_prompt.json

# target midi
target_midi_path=path/to/your.mid

# metadata of target midi
target_metadata_path=parh/to/target/metadata.json

# output path
save_dir=example/generated/music

python -m preprocess.tools.midi_parser \
      --midi2meta \
      --midi $target_midi_path \
      --meta $target_metadata_path  \
      --language $language

python -m cli.inference \
    --device cuda \
    --model_path $model_path \
    --config $config \
    --prompt_wav_path $prompt_wav_path \
    --prompt_metadata_path $prompt_metadata_path \
    --target_metadata_path $target_metadata_path \
    --phoneset_path $phoneset_path \
    --save_dir $save_dir \
    --auto_shift \
    --pitch_shift 0