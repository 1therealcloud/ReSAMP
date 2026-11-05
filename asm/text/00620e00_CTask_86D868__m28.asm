.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86D868__m28
public loc_620e1a
.text segment byte public use32 'CODE'
CTask_86D868__m28:
push esi
mov esi, ecx
mov al, byte ptr [esi + 0Ch]
test al, al
je short loc_620e1a
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 024h]
pop esi
ret 4
loc_620e1a:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
mov eax, dword ptr [esi + 8]
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
