.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGarages8aGaragesE:byte
public CGarages__IsGarageOpen
public loc_447d1e
.text segment byte public use32 'CODE'
CGarages__IsGarageOpen:
movsx eax, word ptr [esp + 4]
imul eax, eax, 0D8h
add eax, offset _ZN8CGarages8aGaragesE
mov al, byte ptr [eax + 04Dh]
cmp al, 1
je short loc_447d1e
cmp al, 4
je short loc_447d1e
xor al, al
ret
loc_447d1e:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
