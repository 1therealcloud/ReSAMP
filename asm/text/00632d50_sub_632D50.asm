.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_632D50
public loc_632d6b
public loc_632d78
public loc_632d86
.text segment byte public use32 'CODE'
_sub_632D50:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
cmp edi, 8
mov esi, ecx
jge short loc_632d78
mov ecx, dword ptr [esi + edi*4 + 010h]
test ecx, ecx
je short loc_632d6b
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_632d6b:
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + edi*4 + 010h], ecx
pop edi
pop esi
ret 8
loc_632d78:
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
je short loc_632d86
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_632d86:
pop edi
pop esi
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
