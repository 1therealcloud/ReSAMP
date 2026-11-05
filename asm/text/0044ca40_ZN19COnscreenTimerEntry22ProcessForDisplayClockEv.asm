.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern a02d02d:byte
extern sprintf:near
public _ZN19COnscreenTimerEntry22ProcessForDisplayClockEv
.text segment byte public use32 'CODE'
_ZN19COnscreenTimerEntry22ProcessForDisplayClockEv:
mov eax, dword ptr [ecx]
mov edx, dword ptr [eax + _ZN11CTheScripts11ScriptSpaceE]
mov eax, 010624DD3h
imul edx
sar edx, 6
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, edx
push esi
cdq
mov esi, 03Ch
idiv esi
mov esi, 064h
add ecx, 0Eh
push edx
cdq
idiv esi
push edx
push offset a02d02d
push ecx
call near ptr sprintf
add esp, 010h
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
