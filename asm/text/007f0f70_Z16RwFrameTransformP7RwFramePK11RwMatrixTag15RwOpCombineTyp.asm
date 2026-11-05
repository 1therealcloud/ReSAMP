.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType:near
public _Z16RwFrameTransformP7RwFramePK11RwMatrixTag15RwOpCombineType
public loc_7f0feb
.text segment byte public use32 'CODE'
_Z16RwFrameTransformP7RwFramePK11RwMatrixTag15RwOpCombineType:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push eax
push ecx
lea edx, [esi + 010h]
push edx
call near ptr _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
mov ecx, dword ptr [esi + 0A0h]
xor eax, eax
add esp, 0Ch
mov al, byte ptr [ecx + 3]
test al, 3
jne short loc_7f0feb
mov edx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [edx + 0BCh]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [esi + 0A0h]
add ecx, 0BCh
mov dword ptr [edx + 0Ch], ecx
mov edx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [esi + 0A0h]
mov edx, dword ptr [edx + 0BCh]
add ecx, 8
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esi + 0A0h]
mov edx, dword ptr ds:[_RwEngineInstance]
add ecx, 8
mov dword ptr [edx + 0BCh], ecx
loc_7f0feb:
mov ecx, dword ptr [esi + 0A0h]
or al, 3
mov byte ptr [ecx + 3], al
mov al, byte ptr [esi + 3]
or al, 0Ch
mov byte ptr [esi + 3], al
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
