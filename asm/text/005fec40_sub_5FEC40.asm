.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5FEC40
public loc_5fec50
.text segment byte public use32 'CODE'
_sub_5FEC40:
mov eax, ecx
xor ecx, ecx
xor edx, edx
jmp short loc_5fec50
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_5fec50:
mov dword ptr [eax + edx*4], 0C8h
mov dword ptr [eax + edx*4 + 018h], ecx
inc edx
cmp edx, 6
jl short loc_5fec50
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
