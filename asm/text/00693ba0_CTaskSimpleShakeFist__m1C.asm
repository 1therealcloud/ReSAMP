.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_692DF0:near
public CTaskSimpleShakeFist__m1C
public loc_693bac
public loc_693bbd
.text segment byte public use32 'CODE'
CTaskSimpleShakeFist__m1C:
mov al, byte ptr [ecx + 8]
test al, al
je short loc_693bac
mov al, 1
ret 4
loc_693bac:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_693bbd
mov eax, dword ptr [esp + 4]
push eax
call near ptr dummy_692DF0
loc_693bbd:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
