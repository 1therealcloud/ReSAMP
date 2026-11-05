.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _FreeWrapper:near
extern _MallocWrapper:near
extern _RwEngineInstance:byte
extern _Z13_rwMemoryOpenPK17RwMemoryFunctions:near
extern _Z13_rwStringOpenv:near
extern _Z14_rwMemoryClosev:near
extern _Z17_rwFileSystemOpenv:near
extern _Z17_rwFreeListEnablei:near
extern _Z18_rwFileSystemClosev:near
extern _Z19_rwStreamModuleOpenPvii:near
extern _Z20_rwStreamModuleClosePvii:near
extern _Z21_rwPluginRegistryOpenv:near
extern _Z22_rwPluginRegistryClosev:near
extern _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE:near
extern __rwCameraClose:near
extern __rwCameraOpen:near
extern __rwChunkGroupClose:near
extern __rwChunkGroupOpen:near
extern __rwColorClose:near
extern __rwColorOpen:near
extern __rwDeviceRegisterPlugin:near
extern __rwErrorClose:near
extern __rwErrorOpen:near
extern __rwFrameClose:near
extern __rwFrameOpen:near
extern __rwFreeListAllocReal:near
extern __rwFreeListFreeReal:near
extern __rwIm3DClose:near
extern __rwIm3DOpen:near
extern __rwImageClose:near
extern __rwImageOpen:near
extern __rwMatrixClose:near
extern __rwMatrixOpen:near
extern __rwPipeAttach:near
extern __rwRasterClose:near
extern __rwRasterOpen:near
extern __rwRenderPipelineClose:near
extern __rwRenderPipelineOpen:near
extern __rwResourcesClose:near
extern __rwResourcesOpen:near
extern __rwStringClose:near
extern __rwTextureClose:near
extern __rwTextureOpen:near
extern __rwVectorClose:near
extern __rwVectorOpen:near
extern _engineTKList:byte
extern unk_c979c8:byte
extern unk_c97b0c:byte
extern unk_c97b10:byte
public _Z12RwEngineInitPK17RwMemoryFunctionsjj
public loc_7f319f
public loc_7f31b5
public loc_7f3449
public loc_7f344e
public loc_7f3453
public loc_7f3458
public loc_7f345d
public loc_7f3464
.text segment byte public use32 'CODE'
_Z12RwEngineInitPK17RwMemoryFunctionsjj:
mov al, byte ptr [esp + 8]
sub esp, 018h
mov dword ptr ds:[_RwEngineInstance], offset unk_c979c8
push esi
xor esi, esi
test al, 1
je short loc_7f319f
mov dword ptr ds:[unk_c97b0c], offset _MallocWrapper
mov dword ptr ds:[unk_c97b10], offset _FreeWrapper
push esi
jmp short loc_7f31b5
loc_7f319f:
mov dword ptr ds:[unk_c97b0c], offset __rwFreeListAllocReal
mov dword ptr ds:[unk_c97b10], offset __rwFreeListFreeReal
push 1
loc_7f31b5:
call near ptr _Z17_rwFreeListEnablei
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [esp + 02Ch]
add esp, 4
mov dword ptr [eax + 0154h], ecx
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [edx + 0150h]
test eax, eax
jne near ptr loc_7f345d
call near ptr _Z13_rwStringOpenv
mov esi, eax
test esi, esi
je near ptr loc_7f345d
mov eax, dword ptr [esp + 020h]
push eax
call near ptr _Z13_rwMemoryOpenPK17RwMemoryFunctions
mov esi, eax
add esp, 4
test esi, esi
je near ptr loc_7f3458
call near ptr _Z17_rwFileSystemOpenv
mov esi, eax
test esi, esi
je near ptr loc_7f3453
call near ptr _Z21_rwPluginRegistryOpenv
mov esi, eax
test esi, esi
je near ptr loc_7f344e
push ebx
push ebp
push edi
push 0
push offset __rwErrorClose
push offset __rwErrorOpen
push 040Fh
push 8
push offset _engineTKList
call near ptr _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE
push 0
push offset __rwVectorClose
push offset __rwVectorOpen
push 0401h
push 018h
push offset _engineTKList
mov edi, eax
call near ptr _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE
push 0
push offset __rwColorClose
push offset __rwColorOpen
push 040Dh
push 0
push offset _engineTKList
mov ebp, eax
call near ptr _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE
add esp, 048h
mov ebx, eax
push 0
push offset __rwMatrixClose
push offset __rwMatrixOpen
push 0402h
push 018h
push offset _engineTKList
call near ptr _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE
push 0
push offset __rwFrameClose
push offset __rwFrameOpen
push 0403h
push 4
push offset _engineTKList
mov dword ptr [esp + 054h], eax
call near ptr _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE
push 0
push offset _Z20_rwStreamModuleClosePvii
push offset _Z19_rwStreamModuleOpenPvii
push 0404h
push 4
push offset _engineTKList
mov dword ptr [esp + 068h], eax
call near ptr _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE
add esp, 048h
mov dword ptr [esp + 01Ch], eax
push 0
push offset __rwCameraClose
push offset __rwCameraOpen
push 0405h
push 4
push offset _engineTKList
call near ptr _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE
push 0
push offset __rwImageClose
push offset __rwImageOpen
push 0406h
push 0220h
push offset _engineTKList
mov dword ptr [esp + 048h], eax
call near ptr _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE
push 0
push offset __rwRasterClose
push offset __rwRasterOpen
push 0407h
push 064h
push offset _engineTKList
mov dword ptr [esp + 05Ch], eax
call near ptr _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE
add esp, 048h
mov dword ptr [esp + 010h], eax
push 0
push offset __rwTextureClose
push offset __rwTextureOpen
push 0408h
push 034h
push offset _engineTKList
call near ptr _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE
push 0
push offset __rwRenderPipelineClose
push offset __rwRenderPipelineOpen
push 0409h
push 060h
push offset _engineTKList
mov dword ptr [esp + 05Ch], eax
call near ptr _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE
push 0
push offset __rwChunkGroupClose
push offset __rwChunkGroupOpen
push 0412h
push 4
push offset _engineTKList
mov dword ptr [esp + 07Ch], eax
call near ptr _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE
add esp, 048h
mov dword ptr [esp + 030h], eax
call near ptr __rwPipeAttach
mov edx, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 02Ch]
mov esi, eax
mov eax, dword ptr [esp + 030h]
or esi, eax
mov eax, dword ptr [esp + 010h]
or esi, edx
mov edx, dword ptr [esp + 014h]
or esi, ecx
mov ecx, dword ptr [esp + 018h]
or esi, eax
mov eax, dword ptr [esp + 01Ch]
or esi, edx
mov edx, dword ptr [esp + 020h]
or esi, ecx
mov ecx, dword ptr [esp + 024h]
or esi, eax
push 0
or esi, edx
push offset __rwIm3DClose
or esi, ecx
push offset __rwIm3DOpen
or esi, ebx
push 040Ah
or esi, ebp
push 074h
push offset _engineTKList
or esi, edi
call near ptr _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE
push 0
push offset __rwResourcesClose
push offset __rwResourcesOpen
push 040Bh
push 028h
push offset _engineTKList
mov edi, eax
call near ptr _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE
add esp, 030h
or eax, edi
or eax, esi
pop edi
pop ebp
pop ebx
jge short loc_7f3464
xor esi, esi
loc_7f3449:
call near ptr _Z22_rwPluginRegistryClosev
loc_7f344e:
call near ptr _Z18_rwFileSystemClosev
loc_7f3453:
call near ptr _Z14_rwMemoryClosev
loc_7f3458:
call near ptr __rwStringClose
loc_7f345d:
mov eax, esi
pop esi
add esp, 018h
ret
loc_7f3464:
call near ptr __rwDeviceRegisterPlugin
mov esi, eax
test esi, esi
je short loc_7f3449
mov ecx, dword ptr ds:[_RwEngineInstance]
pop esi
mov dword ptr [ecx + 0150h], 1
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
