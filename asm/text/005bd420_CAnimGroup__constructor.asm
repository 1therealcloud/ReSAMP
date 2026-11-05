.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CAnimGroup__constructor
public loc_5bd451
public loc_5bd480
.text segment byte public use32 'CODE'
_CAnimGroup__constructor:
sub esp, 0Ch
mov eax, ecx
xor ecx, ecx
push esi
push edi
mov dword ptr [esp + 0Ch], ecx
mov edi, dword ptr [esp + 0Ch]
push ebx
mov byte ptr [eax], cl
mov byte ptr [eax + 1], cl
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [esp + 0Ch], ecx
mov dword ptr [esp + 014h], ecx
lea esi, [eax + 040h]
lea edx, [eax + 0Ch]
mov ecx, 5
push ebp
loc_5bd451:
mov ebp, dword ptr [esp + 010h]
mov ebx, esi
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 018h]
mov dword ptr [edx], 0
mov dword ptr [ebx + 4], edi
add edx, 4
add esi, 0Ch
dec ecx
mov dword ptr [ebx + 8], ebp
jne short loc_5bd451
pop ebp
lea edx, [eax + 030h]
mov ecx, 4
xor esi, esi
pop ebx
mov edi, edi
loc_5bd480:
mov dword ptr [edx - 010h], esi
mov dword ptr [edx], esi
add edx, 4
dec ecx
jne short loc_5bd480
pop edi
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
