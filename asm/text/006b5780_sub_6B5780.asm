.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6B5780
public loc_6b5790
.text segment byte public use32 'CODE'
_sub_6B5780:
mov eax, dword ptr [esp + 4]
test byte ptr [eax + 2], 4
je short loc_6b5790
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx], eax
loc_6b5790:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
