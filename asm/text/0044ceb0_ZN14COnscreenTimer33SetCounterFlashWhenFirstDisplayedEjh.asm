.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14COnscreenTimer33SetCounterFlashWhenFirstDisplayedEjh
public loc_44cec1
public loc_44cec8
.text segment byte public use32 'CODE'
_ZN14COnscreenTimer33SetCounterFlashWhenFirstDisplayedEjh:
mov dl, byte ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
lea eax, [ecx + 07Fh]
mov ecx, 4
loc_44cec1:
cmp dword ptr [eax - 03Fh], esi
jne short loc_44cec8
mov byte ptr [eax], dl
loc_44cec8:
add eax, 044h
dec ecx
jne short loc_44cec1
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
