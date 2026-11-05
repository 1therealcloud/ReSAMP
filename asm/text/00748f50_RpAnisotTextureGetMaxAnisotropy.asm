.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _anisotTextureOffset:byte
public RpAnisotTextureGetMaxAnisotropy
public loc_748f62
.text segment byte public use32 'CODE'
RpAnisotTextureGetMaxAnisotropy:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_748f62
mov ecx, dword ptr ds:[_anisotTextureOffset]
mov al, byte ptr [ecx + eax*1]
ret
loc_748f62:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
