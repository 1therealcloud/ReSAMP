.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _wmvcoreLoaded:byte
public _sub_502C10
public loc_502c1f
.text segment byte public use32 'CODE'
_sub_502C10:
mov eax, dword ptr ds:[_wmvcoreLoaded]
test eax, eax
jne short loc_502c1f
mov eax, 08000FFFFh
ret
loc_502c1f:
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push ecx
mov ecx, dword ptr [esp + 8]
push edx
push ecx
call eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
