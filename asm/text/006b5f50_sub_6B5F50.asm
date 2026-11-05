.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4d6a70:near
extern sub_4d6ad0:near
public _sub_6B5F50
public loc_6b5f74
public loc_6b5f8a
.text segment byte public use32 'CODE'
_sub_6B5F50:
mov eax, dword ptr [esp + 4]
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 3
jne short loc_6b5f8a
mov edx, dword ptr [eax + 018h]
push 01000h
push edx
call near ptr sub_4d6a70
add esp, 8
test eax, eax
je short loc_6b5f8a
loc_6b5f74:
or byte ptr [eax + 02Eh], 4
push 01000h
push eax
call near ptr sub_4d6ad0
add esp, 8
test eax, eax
jne short loc_6b5f74
loc_6b5f8a:
ret 4
db 090h,090h,090h
.text ends
end
