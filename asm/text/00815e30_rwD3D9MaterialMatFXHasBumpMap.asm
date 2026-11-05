.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab74:byte
public __rwD3D9MaterialMatFXHasBumpMap
public loc_815e4e
public loc_815e54
.text segment byte public use32 'CODE'
__rwD3D9MaterialMatFXHasBumpMap:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9ab74]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_815e54
mov eax, dword ptr [eax + 030h]
cmp eax, 1
je short loc_815e4e
cmp eax, 3
jne short loc_815e54
loc_815e4e:
mov eax, 1
ret
loc_815e54:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
