.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _anisotTextureOffset:byte
public _RpAnisotTextureSetMaxAnisotropy
public loc_748f46
.text segment byte public use32 'CODE'
_RpAnisotTextureSetMaxAnisotropy:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_748f46
mov edx, dword ptr ds:[_anisotTextureOffset]
mov cl, byte ptr [esp + 8]
mov byte ptr [edx + eax*1], cl
ret
loc_748f46:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
