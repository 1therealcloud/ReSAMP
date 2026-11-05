.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTxdStore6AddRefEi:near
public _ZN7CObject15SetRemapTextureEP9RwTexturePKc
public loc_59f371
.text segment byte public use32 'CODE'
_ZN7CObject15SetRemapTextureEP9RwTexturePKc:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 016Ch], eax
mov eax, dword ptr [esp + 8]
cmp eax, -1
mov word ptr [ecx + 016Ah], ax
je short loc_59f371
push eax
call near ptr _ZN9CTxdStore6AddRefEi
pop ecx
loc_59f371:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
