.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_711310:near
extern unk_c6a16c:byte
public _sub_711730
public loc_711740
public loc_71174b
public loc_71174c
.text segment byte public use32 'CODE'
_sub_711730:
mov ecx, dword ptr ds:[unk_c6a16c]
test ecx, ecx
je short loc_71174b
mov eax, dword ptr [esp + 4]
mov edi, edi
loc_711740:
cmp dword ptr [ecx], eax
je short loc_71174c
mov ecx, dword ptr [ecx + 014h]
test ecx, ecx
jne short loc_711740
loc_71174b:
ret
loc_71174c:
jmp near ptr sub_711310
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
