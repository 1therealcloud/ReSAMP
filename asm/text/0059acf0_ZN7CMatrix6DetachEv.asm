.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RwMatrixDestroyP11RwMatrixTag:near
public _ZN7CMatrix6DetachEv
public loc_59ad0a
.text segment byte public use32 'CODE'
_ZN7CMatrix6DetachEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 040h]
test eax, eax
je short loc_59ad0a
mov ecx, dword ptr [esi + 044h]
test ecx, ecx
je short loc_59ad0a
push eax
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
add esp, 4
loc_59ad0a:
mov dword ptr [esi + 040h], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
