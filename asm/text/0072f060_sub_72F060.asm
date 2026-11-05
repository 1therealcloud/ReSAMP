.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_72EB70:near
extern _sub_72EFE0:near
public _sub_72F060
public loc_72f07d
.text segment byte public use32 'CODE'
_sub_72F060:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _sub_72EB70
test eax, eax
je short loc_72f07d
add esi, -010h
push esi
push eax
call near ptr _sub_72EFE0
pop esi
ret 4
loc_72f07d:
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
