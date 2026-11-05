.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CPool_CVehicle__allocateByHandle
public loc_6d5e05
public loc_6d5e15
.text segment byte public use32 'CODE'
_CPool_CVehicle__allocateByHandle:
mov edx, dword ptr [ecx + 4]
push ebx
mov ebx, dword ptr [esp + 8]
mov eax, ebx
sar eax, 8
and byte ptr [edx + eax*1], 07Fh
add edx, eax
mov edx, dword ptr [ecx + 4]
push esi
lea esi, [edx + eax*1]
mov al, byte ptr [esi]
mov dl, byte ptr [esi]
xor al, bl
and al, 07Fh
xor dl, al
mov byte ptr [esi], dl
mov edx, dword ptr [ecx + 4]
mov dword ptr [ecx + 0Ch], 0
cmp byte ptr [edx], 0
js short loc_6d5e15
loc_6d5e05:
mov eax, dword ptr [ecx + 0Ch]
inc eax
mov dword ptr [ecx + 0Ch], eax
mov edx, dword ptr [ecx + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_6d5e05
loc_6d5e15:
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
