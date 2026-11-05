.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4DC150
.text segment byte public use32 'CODE'
_sub_4DC150:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
xor eax, eax
mov ecx, 4
repe cmpsd
pop edi
sete al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
