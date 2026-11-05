.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern LightsCache:byte
extern MaxNumLights:byte
extern _DisplayModes:byte
extern _NumDisplayModes:byte
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern _SystemStarted:byte
extern __RwD3DDevice:byte
extern __rwD3D9CPUSupportsSSE:byte
extern __rwD3D9Im2DRenderClose:near
extern __rwD3D9RasterClose:near
extern __rwD3D9VertexBufferManagerClose:near
extern sub_85742b:near
extern unk_c97c58:byte
extern unk_c97c5c:byte
extern unk_c97c60:byte
extern unk_c97c70:byte
extern unk_c98080:byte
public sub_7f7100
public loc_7f712e
public loc_7f7152
public loc_7f7156
public loc_7f717d
public loc_7f71c1
public loc_7f71c3
public loc_7f71ea
public loc_7f723c
public loc_7f7247
public loc_7f7259
public loc_7f7276
public loc_7f7283
public loc_7f72a4
.text segment byte public use32 'CODE'
sub_7f7100:
push ecx
mov eax, dword ptr ds:[_DisplayModes]
push ebx
xor ebx, ebx
cmp eax, ebx
mov dword ptr ds:[_SystemStarted], ebx
je short loc_7f712e
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr ds:[_DisplayModes], ebx
mov dword ptr ds:[_NumDisplayModes], ebx
loc_7f712e:
call near ptr sub_85742b
cmp dword ptr ds:[__rwD3D9CPUSupportsSSE], ebx
je short loc_7f7152
stmxcsr dword ptr [esp + 4]
mov eax, dword ptr [esp + 4]
and eax, 0FFFF7FFFh
mov dword ptr [esp + 4], eax
ldmxcsr dword ptr [esp + 4]
loc_7f7152:
push esi
push edi
xor esi, esi
loc_7f7156:
mov eax, dword ptr [esi + unk_c97c70]
cmp eax, ebx
je short loc_7f717d
mov ecx, dword ptr ds:[unk_c98080]
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
push ecx
call dword ptr [edx + 0148h]
add esp, 8
mov dword ptr [esi + unk_c97c70], ebx
loc_7f717d:
add esi, 4
cmp esi, 0410h
jb short loc_7f7156
mov eax, dword ptr ds:[unk_c98080]
push eax
call near ptr _RwFreeListDestroy
mov eax, dword ptr ds:[LightsCache]
add esp, 4
cmp eax, ebx
mov dword ptr ds:[unk_c98080], ebx
mov dword ptr ds:[MaxNumLights], ebx
je short loc_7f71c1
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
mov dword ptr ds:[LightsCache], ebx
loc_7f71c1:
xor esi, esi
loc_7f71c3:
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push esi
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 0104h]
inc esi
cmp esi, 8
jb short loc_7f71c3
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 01A0h]
xor esi, esi
loc_7f71ea:
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push ebx
push ebx
mov edx, dword ptr [eax]
push esi
push eax
call dword ptr [edx + 0190h]
inc esi
cmp esi, 4
jb short loc_7f71ea
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 01ACh]
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 015Ch]
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 0170h]
mov eax, dword ptr ds:[unk_c97c58]
xor edi, edi
cmp eax, ebx
jbe short loc_7f7283
xor esi, esi
loc_7f723c:
mov edx, dword ptr ds:[unk_c97c60]
cmp dword ptr [esi + edx*1], ebx
je short loc_7f7259
loc_7f7247:
mov eax, dword ptr ds:[unk_c97c60]
mov eax, dword ptr [esi + eax*1]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 8]
test eax, eax
ja short loc_7f7247
loc_7f7259:
mov edx, dword ptr ds:[unk_c97c60]
mov eax, dword ptr [esi + edx*1 + 8]
cmp eax, ebx
je short loc_7f7276
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
loc_7f7276:
mov eax, dword ptr ds:[unk_c97c58]
inc edi
add esi, 0Ch
cmp edi, eax
jb short loc_7f723c
loc_7f7283:
mov eax, dword ptr ds:[unk_c97c60]
pop edi
cmp eax, ebx
pop esi
je short loc_7f72a4
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
mov dword ptr ds:[unk_c97c60], ebx
loc_7f72a4:
mov dword ptr ds:[unk_c97c58], ebx
mov dword ptr ds:[unk_c97c5c], ebx
call near ptr __rwD3D9RasterClose
call near ptr __rwD3D9VertexBufferManagerClose
call near ptr __rwD3D9Im2DRenderClose
mov eax, dword ptr ds:[__RwD3DDevice]
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 8]
mov dword ptr ds:[__RwD3DDevice], ebx
mov eax, 1
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
