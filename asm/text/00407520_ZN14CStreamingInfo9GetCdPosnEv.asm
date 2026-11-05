.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CStreamingInfo13ms_pArrayBaseE:byte
public _ZN14CStreamingInfo9GetCdPosnEv
public loc_40752c
.text segment byte public use32 'CODE'
_ZN14CStreamingInfo9GetCdPosnEv:
mov ax, word ptr [ecx]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_40752c
xor eax, eax
ret
loc_40752c:
mov ecx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
movsx eax, ax
lea eax, [eax + eax*4]
lea eax, [ecx + eax*4]
ret
db 090h,090h,090h,090h
.text ends
end
