.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5D2430
.text segment byte public use32 'CODE'
_sub_5D2430:
mov edx, dword ptr [esp + 4]
mov eax, ecx
mov ecx, dword ptr [edx]
mov ecx, dword ptr [ecx]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx]
mov cl, byte ptr [ecx + 02Ch]
push esi
push edi
mov byte ptr [eax + 4], cl
mov esi, dword ptr [edx + 4]
lea edi, [eax + 8]
mov ecx, 01Eh
rep movsd
mov dl, byte ptr [edx + 020h]
pop edi
mov byte ptr [eax + 080h], dl
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
