.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CPPTriPlantBuffer5FlushEv:near
public _sub_5DB170
public loc_5db18d
.text segment byte public use32 'CODE'
_sub_5DB170:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0B84h]
push edi
mov edi, dword ptr [esp + 0Ch]
cmp eax, edi
je short loc_5db18d
call near ptr _ZN17CPPTriPlantBuffer5FlushEv
mov dword ptr [esi + 0B84h], edi
loc_5db18d:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
