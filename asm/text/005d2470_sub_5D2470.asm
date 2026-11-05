.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5D2470
.text segment byte public use32 'CODE'
_sub_5D2470:
mov edx, dword ptr [esp + 4]
mov eax, ecx
mov ecx, dword ptr [edx]
push esi
mov esi, dword ptr [eax]
mov dword ptr [ecx], esi
movzx ecx, byte ptr [eax + 4]
mov esi, dword ptr [edx]
mov dword ptr [esi + 02Ch], ecx
push edi
mov edi, dword ptr [edx + 4]
lea esi, [eax + 8]
mov ecx, 01Eh
rep movsd
mov al, byte ptr [eax + 080h]
pop edi
mov byte ptr [edx + 020h], al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
