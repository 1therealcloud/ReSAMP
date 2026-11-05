.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CGame8currAreaE:byte
public dummy_407000
public loc_407017
.text segment byte public use32 'CODE'
dummy_407000:
mov al, byte ptr [ecx + 02Fh]
mov edx, dword ptr ds:[_ZN5CGame8currAreaE]
movzx ecx, al
cmp ecx, edx
je short loc_407017
cmp al, 0Dh
je short loc_407017
xor al, al
ret
loc_407017:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
