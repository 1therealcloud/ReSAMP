.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4AAB50
public loc_4aab5e
.text segment byte public use32 'CODE'
_sub_4AAB50:
push esi
mov esi, dword ptr [ecx + 074h]
test esi, esi
jne short loc_4aab5e
xor al, al
pop esi
ret 4
loc_4aab5e:
push edi
mov edi, dword ptr [esp + 0Ch]
mov ecx, 5
rep movsd
pop edi
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
