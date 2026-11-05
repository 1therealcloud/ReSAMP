.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4704b0
public loc_4704c4
public loc_4704d7
public loc_4704df
public loc_470501
.text segment byte public use32 'CODE'
sub_4704b0:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
xor edx, edx
or esi, 0FFFFFFFFh
lea eax, [ecx + 8]
loc_4704c4:
cmp dword ptr [eax - 8], ebx
jne short loc_4704d7
movzx ebp, word ptr [eax]
cmp ebp, dword ptr [esp + 018h]
jne short loc_4704d7
cmp dword ptr [eax - 4], edi
je short loc_470501
loc_4704d7:
cmp word ptr [eax], 0
jne short loc_4704df
mov esi, edx
loc_4704df:
inc edx
add eax, 0Ch
cmp edx, 04Bh
jl short loc_4704c4
cmp esi, -1
je short loc_470501
lea eax, [esi + esi*2]
lea eax, [ecx + eax*4]
mov cx, word ptr [esp + 018h]
mov dword ptr [eax], ebx
mov word ptr [eax + 8], cx
mov dword ptr [eax + 4], edi
loc_470501:
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
