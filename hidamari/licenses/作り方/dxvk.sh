set -e
cd /src/dxvk
mkdir -p include/vulkan/include include/spirv/include subprojects include/native
ln -sfn /usr/include/vulkan include/vulkan/include/vulkan; ln -sfn /usr/include/vk_video include/vulkan/include/vk_video; ln -sfn /usr/include/spirv include/spirv/include/spirv
rm -rf subprojects/libdisplay-info; ln -fns ../libdisplay-info subprojects/libdisplay-info; rm -rf include/native/directx; ln -fns ../../mingw-directx-headers include/native/directx

ninja -j3 -C build-64 install && ninja -j3 -C build-32 install
