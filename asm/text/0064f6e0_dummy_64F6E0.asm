.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4d6a70:near
extern sub_4d6ad0:near
public dummy_64F6E0
public loc_64f6f6
public loc_64f710
.text segment byte public use32 'CODE'
dummy_64F6E0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 018h]
push 010h
push ecx
call near ptr sub_4d6a70
add esp, 8
test eax, eax
je short loc_64f710
loc_64f6f6:
or byte ptr [eax + 02Eh], 4
push 010h
push eax
mov dword ptr [eax + 01Ch], 0C47A0000h
call near ptr sub_4d6ad0
add esp, 8
test eax, eax
jne short loc_64f6f6
loc_64f710:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
