.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_72EE60:near
extern sub_72ec80:near
extern sub_72ed80:near
public _sub_72EEF0
public loc_72ef0b
public loc_72ef1f
public loc_72ef4d
public loc_72efa6
public loc_72efd6
.text segment byte public use32 'CODE'
_sub_72EEF0:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
test ebp, ebp
mov ebx, ecx
jne short loc_72ef0b
mov eax, dword ptr [esp + 010h]
push eax
call near ptr sub_72ed80
pop ebp
pop ebx
ret 8
loc_72ef0b:
mov ecx, dword ptr [esp + 010h]
test cl, 0Fh
push esi
push edi
lea esi, [ebp - 010h]
je short loc_72ef1f
and ecx, 0FFFFFFF0h
add ecx, 010h
loc_72ef1f:
mov edx, dword ptr [esi]
cmp ecx, edx
ja short loc_72ef4d
mov edi, dword ptr [ebx + 040h]
mov eax, 0FFFFFFF0h
sub eax, edx
push ecx
add edi, eax
mov dword ptr [ebx + 040h], edi
mov ecx, dword ptr [esi]
lea edx, [ecx + esi*1 + 010h]
push edx
push esi
mov ecx, ebx
call near ptr sub_72ec80
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
ret 8
loc_72ef4d:
cmp byte ptr [edx + esi*1 + 014h], 0
lea eax, [edx + esi*1 + 010h]
jne short loc_72efa6
mov edi, dword ptr [eax]
lea edi, [edi + eax*1 + 010h]
mov dword ptr [esp + 018h], edi
mov edi, dword ptr [eax]
lea edx, [edi + edx*1 + 010h]
cmp edx, ecx
jb short loc_72efa6
mov edx, dword ptr [eax + 010h]
mov edi, dword ptr [eax + 014h]
mov dword ptr [edx + 014h], edi
mov edx, dword ptr [eax + 014h]
mov eax, dword ptr [eax + 010h]
mov dword ptr [edx + 010h], eax
mov eax, dword ptr [esi]
mov edi, dword ptr [ebx + 040h]
mov edx, 0FFFFFFF0h
sub edx, eax
mov eax, dword ptr [esp + 018h]
push ecx
push eax
add edi, edx
push esi
mov ecx, ebx
mov dword ptr [ebx + 040h], edi
call near ptr sub_72ec80
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
ret 8
loc_72efa6:
push ecx
mov ecx, ebx
call near ptr sub_72ed80
test eax, eax
mov dword ptr [esp + 018h], eax
je short loc_72efd6
mov ecx, dword ptr [esi]
mov edx, ecx
shr ecx, 2
mov edi, eax
mov esi, ebp
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
push ebp
mov ecx, ebx
call near ptr _sub_72EE60
mov eax, dword ptr [esp + 018h]
loc_72efd6:
pop edi
pop esi
pop ebp
pop ebx
ret 8
db 090h,090h,090h
.text ends
end
