.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_6D3B30
public loc_6d3b4b
.text segment byte public use32 'CODE'
dummy_6D3B30:
mov eax, ecx
mov cl, byte ptr [esp + 8]
test cl, cl
mov ecx, dword ptr [esp + 4]
mov dl, 1
je short loc_6d3b4b
shl dl, cl
or byte ptr [eax + 051Bh], dl
ret 8
loc_6d3b4b:
shl dl, cl
xor byte ptr [eax + 051Bh], dl
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
