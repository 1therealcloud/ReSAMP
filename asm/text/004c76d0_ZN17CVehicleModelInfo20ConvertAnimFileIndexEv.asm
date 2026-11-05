.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZdaPv:near
public _ZN17CVehicleModelInfo20ConvertAnimFileIndexEv
public loc_4c76fd
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo20ConvertAnimFileIndexEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0304h]
cmp eax, -1
je short loc_4c76fd
push edi
push eax
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
mov edi, eax
mov eax, dword ptr [esi + 0304h]
push eax
call near ptr _ZdaPv
add esp, 8
mov dword ptr [esi + 0304h], edi
pop edi
loc_4c76fd:
pop esi
ret
db 090h
.text ends
end
