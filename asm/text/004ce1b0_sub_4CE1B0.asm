.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4ce040:near
public _sub_4CE1B0
public loc_4ce1c5
.text segment byte public use32 'CODE'
_sub_4CE1B0:
mov eax, dword ptr [esp + 4]
push eax
call near ptr sub_4ce040
test eax, eax
je short loc_4ce1c5
movsx eax, word ptr [eax + 6]
ret 4
loc_4ce1c5:
or eax, 0FFFFFFFFh
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
