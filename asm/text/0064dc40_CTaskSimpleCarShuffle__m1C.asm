.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_64B3E0:near
public CTaskSimpleCarShuffle__m1C
public loc_64dc4e
public loc_64dc53
public loc_64dc64
.text segment byte public use32 'CODE'
CTaskSimpleCarShuffle__m1C:
mov al, byte ptr [ecx + 8]
test al, al
jne short loc_64dc4e
mov eax, dword ptr [ecx + 010h]
test eax, eax
jne short loc_64dc53
loc_64dc4e:
mov al, 1
ret 4
loc_64dc53:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_64dc64
mov eax, dword ptr [esp + 4]
push eax
call near ptr dummy_64B3E0
loc_64dc64:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
