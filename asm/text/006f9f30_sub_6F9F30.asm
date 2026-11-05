.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6F9F30
public loc_6f9f54
.text segment byte public use32 'CODE'
_sub_6F9F30:
mov eax, ecx
mov ecx, dword ptr [eax]
cmp ecx, 4
jge short loc_6f9f54
push esi
mov esi, dword ptr [esp + 8]
lea ecx, [ecx + ecx*8]
push edi
lea edi, [eax + ecx*4 + 4]
mov ecx, 9
rep movsd
mov ecx, dword ptr [eax]
inc ecx
pop edi
mov dword ptr [eax], ecx
pop esi
loc_6f9f54:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
