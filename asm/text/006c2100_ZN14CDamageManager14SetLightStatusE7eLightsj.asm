.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CDamageManager14SetLightStatusE7eLightsj
.text segment byte public use32 'CODE'
_ZN14CDamageManager14SetLightStatusE7eLightsj:
mov al, byte ptr [esp + 4]
shl al, 1
mov edx, ecx
movzx ecx, al
mov eax, 3
shl eax, cl
push esi
mov esi, dword ptr [edx + 010h]
not eax
and eax, esi
mov esi, dword ptr [esp + 0Ch]
shl esi, cl
or eax, esi
mov dword ptr [edx + 010h], eax
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
