.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CStreamingInfo13ms_pArrayBaseE:byte
public _ZN14CStreamingInfo14RemoveFromListEv
.text segment byte public use32 'CODE'
_ZN14CStreamingInfo14RemoveFromListEv:
movsx eax, word ptr [ecx]
mov dx, word ptr [ecx + 2]
push esi
mov esi, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
lea eax, [eax + eax*4]
mov word ptr [esi + eax*4 + 2], dx
movsx eax, word ptr [ecx + 2]
mov esi, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
mov dx, word ptr [ecx]
lea eax, [eax + eax*4]
mov word ptr [esi + eax*4], dx
mov word ptr [ecx], 0FFFFh
mov word ptr [ecx + 2], 0FFFFh
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
