.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6455B0
.text segment byte public use32 'CODE'
_sub_6455B0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [ecx + eax*4 + 020h]
push esi
mov esi, dword ptr [esp + 0Ch]
mov dword ptr [esi], edx
mov eax, dword ptr [ecx + eax*4 + 030h]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [ecx], eax
pop esi
ret 0Ch
db 090h,090h,090h
.text ends
end
