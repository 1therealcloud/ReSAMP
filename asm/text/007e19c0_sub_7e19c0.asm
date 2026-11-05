.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7ea290:near
public sub_7e19c0
public loc_7e19df
.text segment byte public use32 'CODE'
sub_7e19c0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7e19df
mov eax, dword ptr [eax + 01Ch]
test eax, eax
je short loc_7e19df
mov eax, dword ptr [eax + 014h]
test eax, eax
je short loc_7e19df
mov dword ptr [esp + 4], eax
jmp near ptr sub_7ea290
loc_7e19df:
mov eax, 0FFFFFFFEh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
