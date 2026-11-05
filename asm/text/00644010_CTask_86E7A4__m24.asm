.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_63b500:near
extern sub_640be0:near
public CTask_86E7A4__m24
public loc_644020
public loc_644040
.text segment byte public use32 'CODE'
CTask_86E7A4__m24:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_644020
xor eax, eax
pop esi
ret 4
loc_644020:
mov ecx, esi
call near ptr sub_63b500
mov ecx, dword ptr [esp + 8]
push ecx
cmp eax, ecx
mov ecx, esi
jne short loc_644040
push 02C0h
call near ptr sub_640be0
pop esi
ret 4
loc_644040:
push 02C5h
call near ptr sub_640be0
pop esi
ret 4
db 090h,090h
.text ends
end
