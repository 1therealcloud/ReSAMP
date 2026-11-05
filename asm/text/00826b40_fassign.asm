.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_832c21:near
extern sub_832ca8:near
public __fassign
public loc_826b69
.text segment byte public use32 'CODE'
__fassign:
push ebp
mov ebp, esp
push ecx
push ecx
cmp dword ptr [ebp + 8], 0
push dword ptr [ebp + 010h]
je short loc_826b69
lea eax, [ebp - 8]
push eax
call near ptr sub_832c21
mov eax, dword ptr [ebp + 0Ch]
pop ecx
pop ecx
mov ecx, dword ptr [ebp - 8]
mov dword ptr [eax], ecx
mov ecx, dword ptr [ebp - 4]
mov dword ptr [eax + 4], ecx
leave
ret
loc_826b69:
lea eax, [ebp + 8]
push eax
call near ptr sub_832ca8
mov eax, dword ptr [ebp + 0Ch]
pop ecx
pop ecx
mov ecx, dword ptr [ebp + 8]
mov dword ptr [eax], ecx
leave
ret
.text ends
end
