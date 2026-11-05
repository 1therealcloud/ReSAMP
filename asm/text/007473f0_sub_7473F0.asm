.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_7473F0
public loc_747400
.text segment byte public use32 'CODE'
_sub_7473F0:
push ebx
mov eax, ecx
push esi
lea edx, [eax + 5]
mov esi, 2
xor ebx, ebx
mov edi, edi
loc_747400:
mov dword ptr [edx - 5], ebx
mov byte ptr [edx - 1], bl
mov byte ptr [edx], bl
mov byte ptr [edx + 1], bl
add edx, 010h
dec esi
jne short loc_747400
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
