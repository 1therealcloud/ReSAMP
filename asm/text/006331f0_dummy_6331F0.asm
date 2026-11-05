.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
public dummy_6331F0
.text segment byte public use32 'CODE'
dummy_6331F0:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
lea eax, [esi + 010h]
push eax
mov dword ptr [eax], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov al, byte ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov byte ptr [esi + 014h], al
mov dword ptr [esi + 018h], ecx
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
