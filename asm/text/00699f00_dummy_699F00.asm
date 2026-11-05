.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_699F00
.text segment byte public use32 'CODE'
dummy_699F00:
push edi
mov dword ptr [ecx], 0
lea edi, [ecx + 0124h]
mov ecx, 6
xor eax, eax
rep stosd
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
