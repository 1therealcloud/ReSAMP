.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility20ConvertFromMSToBytesEjjt:near
public _ZN15CAEAudioChannel20ConvertFromMsToBytesEj
.text segment byte public use32 'CODE'
_ZN15CAEAudioChannel20ConvertFromMsToBytesEj:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov ax, word ptr [ecx + 049h]
mov ecx, dword ptr [ecx + 04Bh]
push eax
push ecx
push edx
call near ptr _ZN15CAEAudioUtility20ConvertFromMSToBytesEjjt
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
