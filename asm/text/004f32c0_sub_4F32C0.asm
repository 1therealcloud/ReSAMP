.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _strrchr:near
extern a_lnk:byte
extern strcasecmp:near
public _sub_4F32C0
public loc_4f32ea
.text segment byte public use32 'CODE'
_sub_4F32C0:
mov eax, dword ptr [esp + 4]
push 02Eh
push eax
call near ptr _strrchr
add esp, 8
test eax, eax
je short loc_4f32ea
push offset a_lnk
push eax
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_4f32ea
mov al, 1
ret 4
loc_4f32ea:
xor al, al
ret 4
db 090h
.text ends
end
