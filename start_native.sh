#export LMCACHE_CONFIG_FILE=/harbor_data/wgd/wings-accel/LMCache_patch/examples/lmcache-qat-smoke.yaml
export CUDA_VISIBLE_DEVICES=1
export PYTHONHASHSEED=0
#export LD_LIBRARY_PATH=/usr/local/lib/python3.12/dist-packages/torch/lib:/opt/wings-qat/lib:/usr/local/lib:${LD_LIBRARY_PATH}

vllm serve /home/wgd/Llama-3-8B-Instruct-Gradient-1048k/ \
  --served-model-name Llama-3-8B \
  --dtype auto \
  --trust-remote-code \
  --host 0.0.0.0 \
  --port 18080 \
  --gpu_memory_utilization=0.90 \
  --max_model_len 143360 \
  --load-format runai_streamer \
  --tensor-parallel-size 1 \
  --kv-offloading-size 10 \
  --kv-offloading-backend native \
  --disable-hybrid-kv-cache-manager


#  --kv-transfer-config '{"kv_connector":"OffloadingConnector","kv_role":"kv_both"}'  > /tmp/vllm_native.log 2>&1 &

