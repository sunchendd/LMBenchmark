export LMCACHE_CONFIG_FILE=/home/wgd/lmcache-cold-start.yaml
export CUDA_VISIBLE_DEVICES=0
#export CUDA_DEVICE_ORDER=PCI_BUS_ID
export PYTHONHASHSEED=0
#export LD_LIBRARY_PATH=/usr/local/lib/python3.12/dist-packages/torch/lib:/opt/wings-qat/lib:/usr/local/lib:${LD_LIBRARY_PATH}

vllm serve /home/wgd/Llama-3-8B-Instruct-Gradient-1048k/ \
  --served-model-name Llama-3-8B \
  --dtype auto \
  --trust-remote-code \
  --host 0.0.0.0 \
  --port 18081 \
  --gpu_memory_utilization=0.90 \
  --max_model_len 143360 \
  --load-format runai_streamer \
  --tensor-parallel-size 1 \
  --kv-transfer-config '{"kv_connector":"LMCacheConnectorV1", "kv_role":"kv_both"}' \
  --disable-hybrid-kv-cache-manager



#--kv-transfer-config '{"kv_connector":"LMCacheConnectorV1", "kv_role":"kv_both"}'  > /tmp/vllm_lmcache.log 2>&1 &

