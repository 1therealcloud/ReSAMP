.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColModelD2Ev:near
extern _ZN9CColModeldlEPv:near
extern _ZTV13CPedModelInfo:byte
extern _ZTV14CBaseModelInfo:byte
extern _eh_handler_4c62f0:near
public _ZN13CPedModelInfoD2Ev
public loc_4c6333
.text segment byte public use32 'CODE'
_ZN13CPedModelInfoD2Ev:
push -1
push offset _eh_handler_4c62f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset _ZTV13CPedModelInfo
mov edi, dword ptr [esi + 034h]
test edi, edi
mov dword ptr [esp + 014h], 0
je short loc_4c6333
mov ecx, edi
call near ptr _ZN9CColModelD2Ev
push edi
call near ptr _ZN9CColModeldlEPv
add esp, 4
loc_4c6333:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi], offset _ZTV14CBaseModelInfo
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
