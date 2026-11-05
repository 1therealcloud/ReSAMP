.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public _ZN10CDirectoryD2Ev
public loc_5322e4
.text segment byte public use32 'CODE'
_ZN10CDirectoryD2Ev:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_5322e4
mov dl, byte ptr [ecx + 0Ch]
test dl, dl
je short loc_5322e4
push eax
call near ptr _ZdlPv
pop ecx
loc_5322e4:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
