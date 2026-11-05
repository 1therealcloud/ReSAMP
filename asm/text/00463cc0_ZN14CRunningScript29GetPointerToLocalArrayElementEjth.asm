.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts31LocalVariablesForCurrentMissionE:byte
public _ZN14CRunningScript29GetPointerToLocalArrayElementEjth
public loc_463ce5
.text segment byte public use32 'CODE'
_ZN14CRunningScript29GetPointerToLocalArrayElementEjth:
movzx edx, byte ptr [esp + 0Ch]
movzx eax, word ptr [esp + 8]
imul eax, edx
add eax, dword ptr [esp + 4]
mov dl, byte ptr [ecx + 0DCh]
test dl, dl
je short loc_463ce5
lea eax, [eax*4 + _ZN11CTheScripts31LocalVariablesForCurrentMissionE]
ret 0Ch
loc_463ce5:
lea eax, [ecx + eax*4 + 03Ch]
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
