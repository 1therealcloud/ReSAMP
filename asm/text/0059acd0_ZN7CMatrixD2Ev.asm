.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RwMatrixDestroyP11RwMatrixTag:near
public _ZN7CMatrixD2Ev
public loc_59ace5
.text segment byte public use32 'CODE'
_ZN7CMatrixD2Ev:
mov eax, dword ptr [ecx + 044h]
test eax, eax
je short loc_59ace5
mov eax, dword ptr [ecx + 040h]
test eax, eax
je short loc_59ace5
push eax
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
pop ecx
loc_59ace5:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
